"""Abstract Reordered: copies the build's game settings into this player's save/config.ini.

Runs just before the game starts (called by ar_discord_presence.py). The source is
updater/seed/config.ini, which every publish refreshes from the publisher's own config.

  - The first start after the published settings changed: all game settings are copied.
  - Every start: the [Common] section is checked, because a missing state file there desyncs matches.
  - Never touched: keys, pads, sound, resolution/window, language, netplay port and saved IPs.
  - The publisher's PC (updater/publish_config.json exists) is skipped.
"""
import hashlib
import os
import re

WHOLE = {"options", "common", "arcade"}          # sections copied completely
SOME = {
    "config": {"motif", "system", "players", "afterimagemax", "explodmax", "helpermax", "projectilemax",
               "palettemax", "textmax", "zoomactive", "escopensmenu", "vsscreenloading", "turnsloading",
               "bootloadingmode", "legacytime"},
    "debug": {"forcestagezoomout", "forcestagezoomin", "forcestageautozoom"},
    "video": {"fightaspectwidth", "fightaspectheight"},
    "netplay": {"rollbacknetcode", "rollback.framedelay", "rollback.disconnectnotifystart",
                "rollback.disconnecttimeout", "rollback.logsenabled", "rollback.savestagedata",
                "rollback.desynctest", "rollback.desynctestframes", "rollback.desynctestai"},
    "input": {"buttonassist", "socdresolution", "uirepeatdelay", "uirepeatrate", "pauseexitdelay"},
}
SECTION = re.compile(r"^\s*\[([^\]]+)\]")
KEY = re.compile(r"^(\s*)([A-Za-z_][\w.\-]*)(\s*=[ \t]*)(.*)$")


def wanted(section, key, common_only):
    if common_only:
        return section == "common"
    return section in WHOLE or key in SOME.get(section, ())


def merge(mine, seed, common_only=False):
    """(new text, [changed 'Section.Key']) - `mine` with the game settings of `seed`."""
    nl = "\r\n" if "\r\n" in mine else "\n"
    src, sec = {}, ""
    for line in seed.replace("\r\n", "\n").split("\n"):
        m = SECTION.match(line)
        if m:
            sec = m.group(1).strip().lower()
            continue
        k = KEY.match(line)
        if k and wanted(sec, k.group(2).lower(), common_only):
            src.setdefault(sec, {})[k.group(2).lower()] = (line.strip(), k.group(2), k.group(4).strip())

    out, changed, left = [], [], {s: dict(v) for s, v in src.items()}
    sec = ""

    def add_missing():
        rest = left.pop(sec, None)
        if rest:
            at = len(out)
            while at and not out[at - 1].strip():
                at -= 1
            out[at:at] = [v[0] for v in rest.values()]
            changed.extend(f"{sec}.{v[1]}" for v in rest.values())

    for line in mine.replace("\r\n", "\n").split("\n"):
        m = SECTION.match(line)
        if m:
            add_missing()
            sec = m.group(1).strip().lower()
            out.append(line)
            continue
        k = KEY.match(line)
        if k and sec in src:
            name = k.group(2).lower()
            if name in src[sec]:
                left.get(sec, {}).pop(name, None)
                if k.group(4).strip() != src[sec][name][2]:
                    line = k.group(1) + k.group(2) + k.group(3) + src[sec][name][2]
                    changed.append(f"{sec}.{k.group(2)}")
            elif sec == "common":        # an extra States2 = ... would load files nobody else loads
                changed.append(f"{sec}.{k.group(2)} (removed)")
                continue
        out.append(line)
    add_missing()
    for s in list(left):                 # a whole section is missing
        rest = left.pop(s)
        if rest:
            out += ["", f"[{s.capitalize()}]"] + [v[0] for v in rest.values()]
            changed.extend(f"{s}.{v[1]}" for v in rest.values())
    return nl.join(out), changed


def sync(root, log=lambda m: None):
    if os.path.exists(os.path.join(root, "updater", "publish_config.json")):
        return []
    seed_file = os.path.join(root, "updater", "seed", "config.ini")
    cfg_file = os.path.join(root, "save", "config.ini")
    mark_file = os.path.join(root, "save", "ar_config_sync.txt")
    if not os.path.exists(seed_file) or not os.path.exists(cfg_file):
        return []
    with open(seed_file, "rb") as f:
        seed = f.read()
    with open(cfg_file, "rb") as f:
        mine = f.read()
    if b"[Common]" not in seed or b"data/tag.zss" not in seed:
        log("settings: the published config looks incomplete, not used")
        return []
    now, before = hashlib.sha1(seed).hexdigest(), ""
    try:
        with open(mark_file, encoding="utf-8") as f:
            before = f.read().strip()
    except OSError:
        pass
    # surrogateescape: bytes that are not UTF-8 come back out exactly as they were
    text, changed = merge(mine.decode("utf-8", "surrogateescape"), seed.decode("utf-8", "surrogateescape"),
                          common_only=now == before)
    if changed:
        with open(cfg_file + ".bak", "wb") as f:
            f.write(mine)
        with open(cfg_file + ".tmp", "wb") as f:
            f.write(text.encode("utf-8", "surrogateescape"))
        os.replace(cfg_file + ".tmp", cfg_file)
        log("settings updated from the build: " + ", ".join(changed))
    if now != before:
        with open(mark_file, "w", encoding="utf-8") as f:
            f.write(now)
    return changed
