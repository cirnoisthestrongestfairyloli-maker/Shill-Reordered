bl_info = {
    "name": "Image to Skeleton",
    "author": "Abstract Reordered",
    "version": (1, 0, 0),
    "blender": (3, 6, 0),
    "location": "3D View > Sidebar (N) > Image Skeleton",
    "description": "Reads a picture of a character, finds the body joints, builds a humanoid armature fitted to the "
                   "selected mesh and parents the mesh with automatic weights",
    "category": "Rigging",
}

import json
import subprocess
import sys

import bpy
from bpy.props import BoolProperty, FloatProperty, PointerProperty, StringProperty
from bpy.types import Operator, Panel, PropertyGroup
from mathutils import Vector

JOINT_COLLECTION = "ImageSkeleton_Joints"

# MediaPipe pose landmark numbers we use. "L" is the character's left, which is the image's right when the
# character faces the viewer, i.e. +X in Blender's front view.
LM = {
    "nose": 0, "shoulder.L": 11, "shoulder.R": 12, "elbow.L": 13, "elbow.R": 14, "wrist.L": 15, "wrist.R": 16,
    "hip.L": 23, "hip.R": 24, "knee.L": 25, "knee.R": 26, "ankle.L": 27, "ankle.R": 28,
    "toe.L": 31, "toe.R": 32,
}


# ------------------------------------------------------------------ helpers
def _log(op, level, msg):
    op.report({level}, msg)


def _ensure_collection(name):
    col = bpy.data.collections.get(name)
    if col is None:
        col = bpy.data.collections.new(name)
        bpy.context.scene.collection.children.link(col)
    return col


def _mesh_bounds(obj):
    pts = [obj.matrix_world @ Vector(c) for c in obj.bound_box]
    lo = Vector((min(p.x for p in pts), min(p.y for p in pts), min(p.z for p in pts)))
    hi = Vector((max(p.x for p in pts), max(p.y for p in pts), max(p.z for p in pts)))
    return lo, hi


def _slice_center_y(obj, x, z, lo, hi):
    """middle of the mesh at this x / height, found by shooting rays along Y from both sides"""
    inv = obj.matrix_world.inverted()
    start_front = inv @ Vector((x, lo.y - 1.0, z))
    start_back = inv @ Vector((x, hi.y + 1.0, z))
    direction_f = (inv.to_3x3() @ Vector((0, 1, 0))).normalized()
    direction_b = (inv.to_3x3() @ Vector((0, -1, 0))).normalized()
    hit_f = obj.ray_cast(start_front, direction_f)
    hit_b = obj.ray_cast(start_back, direction_b)
    ys = []
    for hit in (hit_f, hit_b):
        if hit[0]:
            ys.append((obj.matrix_world @ hit[1]).y)
    if len(ys) == 2:
        return (ys[0] + ys[1]) / 2.0
    return (lo.y + hi.y) / 2.0


def _load_rgb(path):
    """returns (width, height, rows) with rows top-down, each pixel (r, g, b) 0-255, as a numpy array"""
    import numpy as np
    img = bpy.data.images.load(path, check_existing=False)
    try:
        w, h = img.size
        px = np.array(img.pixels[:], dtype=np.float32).reshape(h, w, img.channels)
        if img.channels == 4:
            a = px[:, :, 3:4]
            rgb = px[:, :, :3] * a + (1.0 - a)          # transparent parts become white
        else:
            rgb = px[:, :, :3]
        rgb = (np.clip(rgb, 0, 1) * 255).astype("uint8")[::-1].copy()   # Blender stores bottom-up
    finally:
        bpy.data.images.remove(img)
    return w, h, rgb


def detect_landmarks(path):
    """image joints as {name: (x, y)} in 0-1 image space, y down; None if nothing was found"""
    import mediapipe as mp
    w, h, rgb = _load_rgb(path)
    with mp.solutions.pose.Pose(static_image_mode=True, model_complexity=2, min_detection_confidence=0.3) as pose:
        res = pose.process(rgb)
    if not res.pose_landmarks:
        return None, w, h
    lm = res.pose_landmarks.landmark
    return {name: (lm[i].x, lm[i].y) for name, i in LM.items()}, w, h


def template_landmarks():
    """a standard standing humanoid in 0-1 image space (used when no joints can be detected)"""
    s = 0.065
    return {
        "nose": (0.5, 0.075),
        "shoulder.L": (0.5 + s * 1.2, 0.2), "shoulder.R": (0.5 - s * 1.2, 0.2),
        "elbow.L": (0.5 + s * 2.2, 0.33), "elbow.R": (0.5 - s * 2.2, 0.33),
        "wrist.L": (0.5 + s * 2.8, 0.46), "wrist.R": (0.5 - s * 2.8, 0.46),
        "hip.L": (0.5 + s * 0.6, 0.52), "hip.R": (0.5 - s * 0.6, 0.52),
        "knee.L": (0.5 + s * 0.65, 0.73), "knee.R": (0.5 - s * 0.65, 0.73),
        "ankle.L": (0.5 + s * 0.7, 0.93), "ankle.R": (0.5 - s * 0.7, 0.93),
        "toe.L": (0.5 + s * 0.8, 0.98), "toe.R": (0.5 - s * 0.8, 0.98),
    }


def image_to_world(mark, obj, symmetric):
    """place the image joints inside the mesh: the standing figure fills the mesh height, depth is the middle of the
    mesh at that spot. Returns {name: Vector}"""
    lo, hi = _mesh_bounds(obj)
    nose = Vector(mark["nose"])
    shoulder_mid = (Vector(mark["shoulder.L"]) + Vector(mark["shoulder.R"])) / 2
    head_top_y = nose.y - (shoulder_mid.y - nose.y) * 1.0
    foot_y = max(mark["toe.L"][1], mark["toe.R"][1], mark["ankle.L"][1], mark["ankle.R"][1])
    top_y, bottom_y = head_top_y, foot_y
    span = max(bottom_y - top_y, 1e-4)
    height = hi.z - lo.z
    hip_mid = (Vector(mark["hip.L"]) + Vector(mark["hip.R"])) / 2
    cx = (lo.x + hi.x) / 2.0
    # square pixels: horizontal scale equals vertical scale (image aspect handled by the caller via 'aspect')
    aspect = mark.get("_aspect", 1.0)       # width / height of the picture
    scale = height / span
    out = {}
    for name, (x, y) in ((k, v) for k, v in mark.items() if not k.startswith("_")):
        wx = cx + (x - hip_mid.x) * aspect * scale
        wz = hi.z - (y - top_y) * scale
        out[name] = Vector((wx, 0.0, wz))
    if symmetric:
        for base in ("shoulder", "elbow", "wrist", "hip", "knee", "ankle", "toe"):
            l, r = out[base + ".L"], out[base + ".R"]
            half = (abs(l.x - cx) + abs(r.x - cx)) / 2.0
            z = (l.z + r.z) / 2.0
            out[base + ".L"] = Vector((cx + half, 0.0, z))
            out[base + ".R"] = Vector((cx - half, 0.0, z))
        out["nose"].x = cx
    for name, v in out.items():
        v.y = _slice_center_y(obj, v.x, v.z, lo, hi)
    out["_top"] = Vector((cx, out["nose"].y, hi.z))
    out["_map"] = (cx, hip_mid.x, top_y, hi.z, scale, aspect, lo.y)
    return out


def _empty(name, location, col, size):
    ob = bpy.data.objects.get(name)
    if ob is None:
        ob = bpy.data.objects.new(name, None)
        col.objects.link(ob)
    ob.empty_display_type = "SPHERE"
    ob.empty_display_size = size
    ob.location = location
    ob.show_in_front = True
    return ob


def _reference(path, mapping, col, mesh):
    """lays the picture in front of the mesh at exactly the scale the joints were placed with, so you can see
    whether the spheres sit on the picture's joints"""
    old = bpy.data.objects.get("J_Reference")
    if old:
        bpy.data.objects.remove(old)
    if not path:
        return
    cx, hipx, top_y, top_z, scale, aspect, front_y = mapping
    try:
        img = bpy.data.images.load(path, check_existing=True)
    except Exception:
        return
    ob = bpy.data.objects.new("J_Reference", None)
    ob.empty_display_type = "IMAGE"
    ob.data = img
    ob.empty_image_depth = "FRONT"
    ob.use_empty_image_alpha = True
    ob.color = (1, 1, 1, 0.45)
    ob.empty_display_size = scale * max(aspect, 1.0)
    ob.rotation_euler = (1.5707963, 0, 0)
    # image centre (0.5, 0.5) in world
    ob.location = (cx + (0.5 - hipx) * aspect * scale, front_y - 0.05, top_z - (0.5 - top_y) * scale)
    ob.empty_image_offset = (-0.5, -0.5)
    col.objects.link(ob)


def read_joint_empties():
    col = bpy.data.collections.get(JOINT_COLLECTION)
    if not col:
        return None
    out = {}
    for ob in col.objects:
        if ob.name.startswith("J_") and ob.type == "EMPTY" and ob.empty_display_type != "IMAGE":
            out[ob.name[2:]] = ob.matrix_world.translation.copy()
    return out or None


def build_armature(joints, mesh, name, flat_hands):
    J = joints
    centre = lambda a, b: (J[a] + J[b]) / 2.0
    pelvis = centre("hip.L", "hip.R")
    neck_base = centre("shoulder.L", "shoulder.R")
    chest = pelvis.lerp(neck_base, 0.55)
    spine = pelvis.lerp(neck_base, 0.25)
    head_base = neck_base.lerp(J["_top"], 0.38)
    top = J["_top"]

    arm_data = bpy.data.armatures.new(name)
    arm_obj = bpy.data.objects.new(name, arm_data)
    bpy.context.scene.collection.objects.link(arm_obj)
    bpy.context.view_layer.objects.active = arm_obj
    arm_obj.select_set(True)
    bpy.ops.object.mode_set(mode="EDIT")
    eb = arm_data.edit_bones

    def bone(bname, head, tail, parent=None, connect=False):
        b = eb.new(bname)
        b.head, b.tail = head, tail
        if (b.tail - b.head).length < 1e-4:
            b.tail = b.head + Vector((0, 0, 0.01))
        if parent:
            b.parent = eb[parent]
            b.use_connect = connect
        return b

    bone("Hips", pelvis, spine)
    bone("Spine", spine, chest, "Hips", True)
    bone("Chest", chest, neck_base, "Spine", True)
    bone("Neck", neck_base, head_base, "Chest", True)
    bone("Head", head_base, top, "Neck", True)
    for s in ("L", "R"):
        sh, el, wr = J["shoulder." + s], J["elbow." + s], J["wrist." + s]
        bone("Shoulder." + s, neck_base.lerp(sh, 0.25), sh, "Chest")
        bone("UpperArm." + s, sh, el, "Shoulder." + s, True)
        bone("LowerArm." + s, el, wr, "UpperArm." + s, True)
        hand_dir = (wr - el).normalized() * (wr - el).length * 0.35
        if flat_hands:
            hand_dir = Vector((hand_dir.x, 0.0, 0.0)) if abs(hand_dir.x) > abs(hand_dir.z) else hand_dir
        bone("Hand." + s, wr, wr + hand_dir, "LowerArm." + s, True)
        hp, kn, an, to = J["hip." + s], J["knee." + s], J["ankle." + s], J["toe." + s]
        bone("UpperLeg." + s, hp, kn, "Hips")
        bone("LowerLeg." + s, kn, an, "UpperLeg." + s, True)
        toe = Vector((to.x, to.y, to.z))
        bone("Foot." + s, an, toe, "LowerLeg." + s, True)
    bpy.ops.object.mode_set(mode="OBJECT")
    # parent the mesh with automatic weights
    bpy.ops.object.select_all(action="DESELECT")
    mesh.select_set(True)
    arm_obj.select_set(True)
    bpy.context.view_layer.objects.active = arm_obj
    bpy.ops.object.parent_set(type="ARMATURE_AUTO")
    return arm_obj


# ------------------------------------------------------------------ settings, operators, panel
class ImageSkeletonSettings(PropertyGroup):
    image_path: StringProperty(name="Image", subtype="FILE_PATH",
                               description="A front view picture of the whole character")
    symmetric: BoolProperty(name="Make left and right match", default=True)
    use_template: BoolProperty(name="Use a standard human layout if nothing is found", default=True)
    flat_hands: BoolProperty(name="Keep hands level", default=False)
    armature_name: StringProperty(name="Armature name", default="Skeleton")


class IMGSKEL_OT_install(Operator):
    bl_idname = "imgskel.install_pose_library"
    bl_label = "Install pose detection (once)"
    bl_description = "Installs the MediaPipe pose library into Blender's Python. Needs an internet connection"

    def execute(self, context):
        try:
            import ensurepip
            ensurepip.bootstrap()
        except Exception:
            pass
        try:
            subprocess.check_call([sys.executable, "-m", "pip", "install", "--user", "--upgrade", "mediapipe"])
        except Exception as e:  # noqa
            self.report({"ERROR"}, "Install failed: %s. Try running Blender as administrator." % e)
            return {"CANCELLED"}
        self.report({"INFO"}, "Pose detection installed. Restart Blender once, then use Find joints.")
        return {"FINISHED"}


class IMGSKEL_OT_detect(Operator):
    bl_idname = "imgskel.find_joints"
    bl_label = "Find joints"
    bl_description = "Reads the picture and puts a sphere on every joint, inside the selected mesh. Move them if needed"

    def execute(self, context):
        s = context.scene.imgskel
        mesh = context.active_object
        if mesh is None or mesh.type != "MESH":
            self.report({"ERROR"}, "Select the character's mesh first.")
            return {"CANCELLED"}
        path = bpy.path.abspath(s.image_path)
        mark, w, h = None, 1, 1
        detected = False
        if path:
            try:
                mark, w, h = detect_landmarks(path)
            except ImportError:
                self.report({"WARNING"}, "Pose detection is not installed (use 'Install pose detection').")
            except Exception as e:  # noqa
                self.report({"WARNING"}, "Could not read the picture: %s" % e)
        detected = mark is not None
        if mark is None:
            if not s.use_template:
                self.report({"ERROR"}, "No joints found in the picture.")
                return {"CANCELLED"}
            self.report({"WARNING"}, "No joints found - using the standard human layout.")
            mark = template_landmarks()
            w = h = 1
        mark["_aspect"] = w / float(h)
        mark["_real"] = 1.0 if detected else 0.0
        world = image_to_world(mark, mesh, s.symmetric)
        col = _ensure_collection(JOINT_COLLECTION)
        for ob in list(col.objects):
            bpy.data.objects.remove(ob)
        lo, hi = _mesh_bounds(mesh)
        size = max((hi.z - lo.z) * 0.015, 1e-3)
        for k, v in world.items():
            if k == "_map":
                continue
            _empty("J_" + k, v, col, size)
        _reference(path if mark.get("_real") else "", world["_map"], col, mesh)
        self.report({"INFO"}, "Joints placed. Move any that are off, then press Build skeleton.")
        return {"FINISHED"}


class IMGSKEL_OT_build(Operator):
    bl_idname = "imgskel.build_skeleton"
    bl_label = "Build skeleton"
    bl_description = "Creates the armature from the joint spheres and parents the mesh to it with automatic weights"

    def execute(self, context):
        s = context.scene.imgskel
        mesh = context.active_object
        if mesh is None or mesh.type != "MESH":
            self.report({"ERROR"}, "Select the character's mesh first.")
            return {"CANCELLED"}
        joints = read_joint_empties()
        needed = ["hip.L", "hip.R", "knee.L", "knee.R", "ankle.L", "ankle.R", "toe.L", "toe.R", "shoulder.L",
                  "shoulder.R", "elbow.L", "elbow.R", "wrist.L", "wrist.R", "nose", "_top"]
        if not joints or any(n not in joints for n in needed):
            self.report({"ERROR"}, "Press Find joints first.")
            return {"CANCELLED"}
        bpy.ops.object.mode_set(mode="OBJECT")
        try:
            arm = build_armature(joints, mesh, s.armature_name or "Skeleton", s.flat_hands)
        except RuntimeError as e:
            self.report({"ERROR"}, "Weighting failed: %s" % e)
            return {"CANCELLED"}
        col = bpy.data.collections.get(JOINT_COLLECTION)
        if col:
            col.hide_viewport = True
        self.report({"INFO"}, "Skeleton '%s' built and weighted." % arm.name)
        return {"FINISHED"}


class IMGSKEL_PT_panel(Panel):
    bl_label = "Image Skeleton"
    bl_idname = "IMGSKEL_PT_panel"
    bl_space_type = "VIEW_3D"
    bl_region_type = "UI"
    bl_category = "Image Skeleton"

    def draw(self, context):
        s = context.scene.imgskel
        col = self.layout.column()
        col.label(text="1. Select the character mesh")
        col.prop(s, "image_path")
        col.prop(s, "symmetric")
        col.prop(s, "use_template")
        col.prop(s, "flat_hands")
        col.prop(s, "armature_name")
        col.separator()
        col.operator("imgskel.install_pose_library", icon="IMPORT")
        col.label(text="2. Find joints, adjust the spheres")
        col.operator("imgskel.find_joints", icon="OUTLINER_OB_EMPTY")
        col.label(text="3. Build and weight")
        col.operator("imgskel.build_skeleton", icon="ARMATURE_DATA")


classes = (ImageSkeletonSettings, IMGSKEL_OT_install, IMGSKEL_OT_detect, IMGSKEL_OT_build, IMGSKEL_PT_panel)


def register():
    for c in classes:
        bpy.utils.register_class(c)
    bpy.types.Scene.imgskel = PointerProperty(type=ImageSkeletonSettings)


def unregister():
    del bpy.types.Scene.imgskel
    for c in reversed(classes):
        bpy.utils.unregister_class(c)


if __name__ == "__main__":
    register()
