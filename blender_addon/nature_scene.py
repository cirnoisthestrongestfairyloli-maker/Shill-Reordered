"""Builds a small low-poly nature scene (hills, lake, pine trees, rocks) in Blender. Run with:
blender.exe --python nature_scene.py"""
import math
import random

import bpy
from mathutils import Vector

random.seed(7)
bpy.ops.wm.read_factory_settings(use_empty=True)
scene = bpy.context.scene
scene.render.engine = "BLENDER_EEVEE_NEXT" if hasattr(bpy.types, "SceneEEVEE") and "BLENDER_EEVEE_NEXT" in \
    [e.identifier for e in bpy.types.RenderSettings.bl_rna.properties["engine"].enum_items] else "BLENDER_EEVEE"


def material(name, color, rough=0.9):
    m = bpy.data.materials.new(name)
    m.use_nodes = True
    b = m.node_tree.nodes["Principled BSDF"]
    b.inputs["Base Color"].default_value = (*color, 1)
    b.inputs["Roughness"].default_value = rough
    return m


grass = material("Grass", (0.18, 0.42, 0.12))
trunk = material("Trunk", (0.25, 0.14, 0.07))
pine = material("Pine", (0.05, 0.28, 0.12))
pine2 = material("Pine2", (0.08, 0.35, 0.15))
stone = material("Stone", (0.4, 0.4, 0.42), 0.8)
water = material("Water", (0.08, 0.3, 0.55), 0.05)
water.node_tree.nodes["Principled BSDF"].inputs["Alpha"].default_value = 0.8
water.blend_method = "BLEND" if hasattr(water, "blend_method") else None

# ---- terrain: a big grid pushed into hills, flattened toward a lake basin
bpy.ops.mesh.primitive_grid_add(x_subdivisions=120, y_subdivisions=120, size=60)
ground = bpy.context.active_object
ground.name = "Terrain"
ground.data.materials.append(grass)
LAKE = Vector((6, -4))


def height(x, y):
    h = 2.2 * math.sin(x * 0.11) * math.cos(y * 0.09) + 1.2 * math.sin(x * 0.27 + 1) * math.sin(y * 0.23)
    h += 0.5 * math.sin(x * 0.7) * math.cos(y * 0.6)
    d = (Vector((x, y)) - LAKE).length
    h -= 4.0 * max(0.0, 1.0 - d / 11.0)          # basin for the lake
    edge = max(abs(x), abs(y)) / 30.0
    h += 3.0 * edge ** 3                         # hills rise toward the border
    return h


for v in ground.data.vertices:
    v.co.z = height(v.co.x, v.co.y)
bpy.ops.object.shade_smooth()

# ---- lake
bpy.ops.mesh.primitive_circle_add(vertices=48, radius=10, fill_type="NGON", location=(LAKE.x, LAKE.y, -1.4))
lake = bpy.context.active_object
lake.name = "Lake"
lake.data.materials.append(water)


# ---- trees and rocks
def pine_tree(x, y, s):
    z = height(x, y)
    bpy.ops.mesh.primitive_cylinder_add(vertices=8, radius=0.18 * s, depth=1.4 * s, location=(x, y, z + 0.7 * s))
    bpy.context.active_object.data.materials.append(trunk)
    for i, (r, d, off) in enumerate(((1.1, 1.6, 1.5), (0.85, 1.4, 2.4), (0.55, 1.2, 3.2))):
        bpy.ops.mesh.primitive_cone_add(vertices=9, radius1=r * s, depth=d * s, location=(x, y, z + off * s))
        bpy.context.active_object.data.materials.append(pine if i % 2 == 0 else pine2)
        bpy.ops.object.shade_flat()


placed = 0
tries = 0
while placed < 70 and tries < 600:
    tries += 1
    x, y = random.uniform(-27, 27), random.uniform(-27, 27)
    if (Vector((x, y)) - LAKE).length < 12 or abs(x) + abs(y) < 5:
        continue
    pine_tree(x, y, random.uniform(0.8, 1.8))
    placed += 1

for _ in range(22):
    x, y = random.uniform(-26, 26), random.uniform(-26, 26)
    if (Vector((x, y)) - LAKE).length < 9.5:
        continue
    s = random.uniform(0.3, 1.1)
    bpy.ops.mesh.primitive_ico_sphere_add(subdivisions=2, radius=s, location=(x, y, height(x, y) + s * 0.3))
    rock = bpy.context.active_object
    rock.scale = (random.uniform(0.8, 1.3), random.uniform(0.8, 1.3), random.uniform(0.5, 0.9))
    rock.rotation_euler = (random.random(), random.random(), random.random())
    for v in rock.data.vertices:
        v.co += Vector((random.uniform(-0.12, 0.12), random.uniform(-0.12, 0.12), random.uniform(-0.12, 0.12))) * s
    rock.data.materials.append(stone)
    bpy.ops.object.shade_flat()

# ---- sun, sky, camera
bpy.ops.object.light_add(type="SUN", location=(20, -20, 30))
sun = bpy.context.active_object
sun.rotation_euler = (math.radians(50), math.radians(10), math.radians(35))
sun.data.energy = 4.0
world = bpy.data.worlds.new("Sky")
scene.world = world
world.use_nodes = True
bg = world.node_tree.nodes["Background"]
bg.inputs["Color"].default_value = (0.45, 0.68, 0.95, 1)
bg.inputs["Strength"].default_value = 1.1
bpy.ops.object.camera_add(location=(-22, -24, 11), rotation=(math.radians(68), 0, math.radians(-42)))
scene.camera = bpy.context.active_object

# show it in solid mode with colours so it looks nice straight away
for area in bpy.context.window.screen.areas if bpy.context.window else []:
    if area.type == "VIEW_3D":
        for sp in area.spaces:
            if sp.type == "VIEW_3D":
                sp.shading.type = "MATERIAL"
                sp.region_3d.view_perspective = "CAMERA"
