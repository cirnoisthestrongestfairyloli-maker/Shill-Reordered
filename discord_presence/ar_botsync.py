"""Abstract Reordered: talks to the ranked Discord bot (the bot owns the Elo and the leaderboard).

Runs inside the lobby helper (ar_lobby.py). Everything here is optional and fail-safe:
- no server address configured -> does nothing, the game keeps its local rating (save/ar_ranked.txt)
- server unreachable -> the match still played, the local rating stays, the report is retried later (save/ar_botqueue.txt)

Files (all in save/):
  ar_botkey.txt     the bot-issued account: line 1 = player id, line 2 = secret key (never sent to other players)
  ar_botqueue.txt   reports not delivered yet (JSON lines, dropped after 24 h)
  ar_botstatus.txt  for the game: state, rating, wins, losses, linked, code, last  (key=value)
Server address: save/ar_ranked_server.txt, or discord_presence/ar_ranked_server.txt (first line, e.g. https://ar-ranked.fly.dev).
The game never tells the bot a rating; a report only says who won. The player id is public (other players need it to
report the same match), the key is the secret.
"""
import hashlib
import json
import os
import re
import threading
import time
import urllib.error
import urllib.parse
import urllib.request

SYNC_EVERY = 180.0
QUEUE_TTL = 24 * 3600
PID_RE = re.compile(r"^[0-9a-f]{12}$")


class BotSync(threading.Thread):
    def __init__(self, root, name, log):
        super().__init__(daemon=True)
        self.root, self.name, self.log = root, name, log
        self.save = os.path.join(root, "save")
        self.cred_file = os.path.join(self.save, "ar_botkey.txt")
        self.queue_file = os.path.join(self.save, "ar_botqueue.txt")
        self.status_file = os.path.join(self.save, "ar_botstatus.txt")
        self.ranked_file = os.path.join(self.save, "ar_ranked.txt")
        self.url = self.load_url()
        self.pid, self.key = self.load_creds()
        self.lock = threading.Lock()
        self.wake = threading.Event()
        self.stop_flag = False
        self.last_match = None        # {"opp": bot id, "seed": n, "ts": t} of the ranked match being set up
        self.sync_at = []             # extra syncs scheduled after a report (wall-clock times)
        self.status = {"state": "off" if not self.url else "offline", "last": ""}
        self.write_status()

    # ------------------------------------------------------------ config / files
    def load_url(self):
        for path in (os.path.join(self.save, "ar_ranked_server.txt"),
                     os.path.join(self.root, "discord_presence", "ar_ranked_server.txt")):
            try:
                with open(path, encoding="utf-8") as f:
                    line = f.readline().strip().rstrip("/")
            except OSError:
                continue
            if re.match(r"^https?://[^\s]+$", line):
                return line
        return ""

    def load_creds(self):
        try:
            with open(self.cred_file, encoding="utf-8") as f:
                lines = [x.strip() for x in f.read().splitlines()]
            if len(lines) >= 2 and PID_RE.match(lines[0]) and lines[1]:
                return lines[0], lines[1]
        except OSError:
            pass
        return "", ""

    def write_file(self, path, text):
        tmp = path + ".tmp"
        try:
            with open(tmp, "w", encoding="utf-8", newline="\n") as f:
                f.write(text)
            os.replace(tmp, path)
        except OSError:
            pass

    def write_status(self):
        s = dict(self.status)
        self.write_file(self.status_file, "".join(f"{k}={re.sub(r'[\r\n]', ' ', str(v))}\n" for k, v in s.items()))

    def set_status(self, **kw):
        self.status.update(kw)
        self.write_status()

    # ------------------------------------------------------------ http
    def http(self, method, path, data=None, auth=True):
        req = urllib.request.Request(self.url + path, method=method,
                                     data=json.dumps(data).encode() if data is not None else None)
        req.add_header("Content-Type", "application/json")
        req.add_header("User-Agent", "AbstractReordered/1")
        if auth and self.pid:
            req.add_header("X-AR-Pid", self.pid)
            req.add_header("X-AR-Key", self.key)
            req.add_header("X-AR-Name", urllib.parse.quote(self.name))
        try:
            with urllib.request.urlopen(req, timeout=6) as r:
                return r.status, json.loads(r.read().decode("utf-8", "ignore") or "{}")
        except urllib.error.HTTPError as e:
            try:
                return e.code, json.loads(e.read().decode("utf-8", "ignore") or "{}")
            except ValueError:
                return e.code, {}
        # network errors (URLError, timeout, bad json) propagate: the caller treats them as "offline"

    def ensure_account(self):
        if self.pid:
            return True
        status, d = self.http("POST", "/api/register", {"name": self.name}, auth=False)
        if status == 200 and d.get("ok") and PID_RE.match(str(d.get("pid", ""))):
            self.pid, self.key = d["pid"], str(d["key"])
            self.write_file(self.cred_file, self.pid + "\n" + self.key + "\n")
            self.log(f"ranked server: account created ({self.pid})")
            return True
        self.log(f"ranked server: register failed ({status})")
        return False

    # ------------------------------------------------------------ commands from the lobby helper
    def note_match(self, opp_bid, seed):
        """A 1v1 ranked match was set up with this opponent (their bot id comes in their hello)."""
        if PID_RE.match(str(opp_bid or "")) and self.pid:
            self.last_match = {"opp": opp_bid, "seed": int(seed or 0), "ts": time.time()}
        else:
            self.last_match = None

    def report(self, arg):
        """Lua `rreport won|grade` after the KO: queue the report for the bot (delivered by our thread)."""
        if not self.url:
            return
        m, self.last_match = self.last_match, None
        if m is None or not self.pid or time.time() - m["ts"] > 3600:
            self.log("ranked server: no report (opponent has no ranked server account or no match noted)")
            self.set_status(last="not reported (opponent not on the ranked server)")
            return
        won, _, grade = arg.partition("|")
        try:
            grade = max(1, min(6, int(grade)))
        except ValueError:
            grade = 1
        # the same id on both PCs: both bot ids (sorted) + the random seed the host picked for this match
        mid = hashlib.sha1(("|".join(sorted([self.pid, m["opp"]])) + "|" + str(m["seed"])).encode()).hexdigest()[:24]
        w, l = (self.pid, m["opp"]) if won == "1" else (m["opp"], self.pid)
        entry = {"match": mid, "winner": w, "loser": l, "grade": grade, "ts": time.time()}
        with self.lock:
            try:
                with open(self.queue_file, "a", encoding="utf-8") as f:
                    f.write(json.dumps(entry) + "\n")
            except OSError:
                pass
        self.set_status(last="sending result...")
        self.wake.set()

    # ------------------------------------------------------------ queue
    def read_queue(self):
        out = []
        try:
            with open(self.queue_file, encoding="utf-8") as f:
                for line in f:
                    try:
                        e = json.loads(line)
                        if time.time() - e["ts"] < QUEUE_TTL:
                            out.append(e)
                    except (ValueError, KeyError, TypeError):
                        pass
        except OSError:
            pass
        return out

    def write_queue(self, entries):
        self.write_file(self.queue_file, "".join(json.dumps(e) + "\n" for e in entries))

    def flush(self):
        """Deliver queued reports. Returns True if the queue is empty afterwards."""
        with self.lock:
            entries = self.read_queue()
        if not entries:
            return True
        left = []
        for i, e in enumerate(entries):
            try:
                status, d = self.http("POST", "/api/report", {k: e[k] for k in ("match", "winner", "loser", "grade")})
            except (OSError, ValueError) as ex:      # offline: keep this and the rest for later
                left = entries[i:]
                self.set_status(state="offline", last="server offline - the result is kept and sent later")
                self.log(f"ranked server: report not delivered ({ex!r}), will retry")
                break
            if status == 200 and d.get("ok"):
                st = d.get("status")
                text = {"counted": "counted by the server", "duplicate": "counted by the server",
                        "pending": "waiting for your opponent's report", "disputed": "reports disagreed - not counted",
                        "limit": "daily limit vs this player - not counted"}.get(st, str(st))
                if d.get("waiting_for_link"):
                    text = "waiting for both players to link Discord (/link)"
                self.set_status(state="online", last=text)
                self.log(f"ranked server: report {e['match']} -> {st}")
                self.sync_at = [time.time() + s for s in (4, 12, 30, 75)]
            elif status in (401, 403):
                self.set_status(last="server rejected our key")
                self.log("ranked server: key rejected (401); report dropped")
            else:
                self.set_status(last=f"server refused the result ({d.get('error', status)})")
                self.log(f"ranked server: report refused: {status} {d}")
        self.write_queue(left)
        return not left

    # ------------------------------------------------------------ rating sync
    def local_record(self):
        try:
            with open(self.ranked_file, encoding="utf-8", errors="ignore") as f:
                return {k: int(v) for k, v in re.findall(r"^(\w+)=(-?\d+)", f.read(), re.M)}
        except OSError:
            return {}

    def apply_rating(self, me):
        """The bot's numbers replace the local rating once it has counted a match (until then the local one stays)."""
        local = self.local_record()
        if (me.get("wins", 0) + me.get("losses", 0)) == 0 and (local.get("wins", 0) + local.get("losses", 0)) > 0:
            return        # fresh bot account: don't wipe the rating earned before the bot existed
        backup = os.path.join(self.save, "ar_ranked_before_bot.txt")
        if os.path.exists(self.ranked_file) and not os.path.exists(backup):
            try:
                with open(self.ranked_file, "rb") as f, open(backup, "wb") as g:
                    g.write(f.read())
            except OSError:
                pass
        text = "".join(f"{k}={max(0, int(me.get(k, 0)))}\n" for k in ("rating", "wins", "losses", "peak"))
        if local != {k: int(me.get(k, 0)) for k in ("rating", "wins", "losses", "peak")}:
            self.write_file(self.ranked_file, text)

    def sync(self):
        if not self.ensure_account():
            self.set_status(state="offline")
            return
        status, d = self.http("GET", "/api/me")
        if status == 200 and d.get("ok"):
            self.set_status(state="online", rating=d["rating"], wins=d["wins"], losses=d["losses"], peak=d["peak"],
                            linked=1 if d.get("linked") else 0, code=d.get("code", ""), pending=d.get("pending", 0),
                            tier=d.get("tier", ""))
            if not self.read_queue():        # a result still queued means the bot's numbers are older than ours
                self.apply_rating(d)
        elif status in (401, 403):
            # the bot forgot us (database reset): forget the key; the next sync registers a new account
            self.log("ranked server: our key is no longer valid, registering again")
            self.pid = self.key = ""
            try:
                os.remove(self.cred_file)
            except OSError:
                pass
            self.set_status(state="offline", last="account reset, registering again")
        else:
            self.set_status(state="offline")

    # ------------------------------------------------------------ thread
    def run(self):
        if not self.url:
            self.log("ranked server: no address configured (ar_ranked_server.txt), using the local rating only")
            return
        self.log(f"ranked server: {self.url}")
        nxt = time.time() + 3
        while not self.stop_flag:
            self.wake.wait(1.0)
            woke = self.wake.is_set()
            self.wake.clear()
            now = time.time()
            try:
                if woke and self.pid:
                    self.flush()
                due = [t for t in self.sync_at if t <= now]
                if now >= nxt or due:
                    self.sync_at = [t for t in self.sync_at if t > now]
                    nxt = now + SYNC_EVERY
                    if self.flush():
                        self.sync()
                    else:
                        self.set_status(state="offline")
            except (OSError, ValueError) as e:
                self.set_status(state="offline")
                self.log(f"ranked server: {e!r}")
            except Exception as e:           # never let this thread kill the lobby
                self.log(f"ranked server: unexpected {e!r}")
