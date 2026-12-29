"""Replace the five imported character clips with project-authored motion.

The released character GLBs shipped from the MakeHuman/char-kit line with seven
animation clips. ``Clean`` and ``Celebrate`` were always synthesized by this
project (see ``build_characters.py``). The other five (``Idle``, ``Jump``,
``Talk``, ``Turn_L``, ``Walk``) came from the upstream kit, whose README says
the motion was third-party motion capture without naming a licence. They are
replaced here with deterministic, project-authored keyframes so the shipped
character assets contain no unlicensed motion.

The script edits the already-shipped, self-contained GLBs: it keeps the meshes,
textures, materials, skin and the project-authored ``Clean``/``Celebrate``
clips exactly as they are, removes the five imported clips, authors five new
clips with the same names and durations on the shared 22-bone rig, and
re-exports the GLB. Run it in Blender 4.0.2 (the exporter version that produced
the current assets):

    Blender -b --factory-startup --python godot/blender/rebuild_character_motion.py -- \
        --only char_art.glb --output-dir /tmp/motion-test

Without ``--only`` it rebuilds every ``godot/assets/models/char_*.glb`` in
place. After running it, regenerate the provenance ledger and rebuild the
release artifacts.
"""

from __future__ import annotations

import argparse
import glob
import math
import os
import sys

import bpy
from mathutils import Quaternion, Vector

SCRIPT_DIR = os.path.dirname(os.path.abspath(__file__))
GODOT_DIR = os.path.dirname(SCRIPT_DIR)
MODELS_DIR = os.path.join(GODOT_DIR, "assets", "models")

FPS = 24

# Clip durations in frames at 24 fps, matching the clips being replaced.
CLIP_FRAMES = {
    "Idle": 200,
    "Jump": 52,
    "Talk": 47,
    "Turn_L": 22,
    "Walk": 26,
}

PROJECT_CLIPS = ("Clean", "Celebrate")

# MakeHuman / UE-style 22-bone rig used by all fifteen character GLBs.
PELVIS_HEIGHT = 0.868
THIGH_LENGTH = 0.404
CALF_LENGTH = 0.409

E = math.radians


def euler_quat(x_deg: float, y_deg: float, z_deg: float) -> Quaternion:
    """Compose local X then Y then Z rotations, matching build_characters.py."""
    return (
        Quaternion((1.0, 0.0, 0.0), E(x_deg))
        @ Quaternion((0.0, 1.0, 0.0), E(y_deg))
        @ Quaternion((0.0, 0.0, 1.0), E(z_deg))
    )


def smoothstep(t: float) -> float:
    t = max(0.0, min(1.0, t))
    return t * t * (3.0 - 2.0 * t)


def sample(keys: list[tuple[float, float]], frame: float) -> float:
    """Evaluate a keyed scalar with smoothstep easing between authored keys."""
    if frame <= keys[0][0]:
        return keys[0][1]
    for (f0, v0), (f1, v1) in zip(keys, keys[1:]):
        if frame <= f1:
            t = smoothstep((frame - f0) / max(1e-6, f1 - f0))
            return v0 + (v1 - v0) * t
    return keys[-1][1]


def base_pose() -> dict[str, tuple[float, float, float]]:
    """Relaxed arms-down stance shared by all five clips."""
    return {
        "spine_01": (0.8, 0.0, 0.0),
        "spine_03": (0.2, 0.0, 0.0),
        "neck_01": (-0.2, 0.0, 0.0),
        "clavicle_l": (0.0, 0.0, 2.6),
        "clavicle_r": (0.0, 0.0, -2.6),
        "upperarm_l": (-1.0, 0.0, 5.2),
        "upperarm_r": (-1.0, 0.0, -5.2),
        "lowerarm_l": (-7.0, 0.0, 0.0),
        "lowerarm_r": (-7.0, 0.0, 0.0),
        "hand_l": (-2.0, 0.0, 2.0),
        "hand_r": (-2.0, 0.0, -2.0),
        "thigh_l": (0.3, 0.0, 0.8),
        "thigh_r": (0.3, 0.0, -0.8),
        "calf_l": (1.4, 0.0, 0.0),
        "calf_r": (1.4, 0.0, 0.0),
        "foot_l": (-1.4, 0.0, 0.0),
        "foot_r": (-1.4, 0.0, 0.0),
    }


def idle_pose(frame: float):
    p = 2.0 * math.pi * frame / CLIP_FRAMES["Idle"]
    slow = math.sin(p)
    breath = math.sin(2.0 * p)
    pose = base_pose()
    pose.update(
        {
            "pelvis": (0.3 + 0.25 * breath, 1.1 * slow, 0.35 * slow),
            "spine_01": (0.9 + 0.75 * breath, -0.6 * slow, 0.45 * slow),
            "spine_03": (0.2 - 0.45 * breath, 0.4 * slow, 0.0),
            "neck_01": (-0.5 * breath, -0.8 * slow, 0.0),
            "head": (0.3 * breath + 0.5 * math.sin(p + 0.4), 2.4 * math.sin(p + 0.2), -0.4 * slow),
            "clavicle_l": (0.0, 0.0, 2.6 + 0.7 * breath),
            "clavicle_r": (0.0, 0.0, -2.6 - 0.7 * breath),
            "upperarm_l": (-1.0 - 0.7 * slow + 0.5 * breath, 0.0, 5.2 + 0.6 * breath),
            "upperarm_r": (-1.0 + 0.7 * slow + 0.5 * breath, 0.0, -5.2 - 0.6 * breath),
            "lowerarm_l": (-7.0 - 1.3 * breath + 0.7 * slow, 0.0, 0.0),
            "lowerarm_r": (-7.0 - 1.3 * breath - 0.7 * slow, 0.0, 0.0),
            "hand_l": (-2.0 + 1.0 * breath, 0.0, 2.0),
            "hand_r": (-2.0 + 1.0 * breath, 0.0, -2.0),
            "thigh_l": (0.3 - 0.4 * slow, 0.0, 0.8),
            "thigh_r": (0.3 + 0.4 * slow, 0.0, -0.8),
            "calf_l": (1.4 + 0.4 * slow, 0.0, 0.0),
            "calf_r": (1.4 - 0.4 * slow, 0.0, 0.0),
        }
    )
    return pose, (0.0, 0.0, 0.0)


def walk_pose(frame: float):
    n = CLIP_FRAMES["Walk"]
    p = 2.0 * math.pi * frame / n
    s = math.sin(p)
    knee_l = 6.0 + 34.0 * max(0.0, math.cos(p)) ** 1.5
    knee_r = 6.0 + 34.0 * max(0.0, -math.cos(p)) ** 1.5
    thigh_l = -23.0 * s
    thigh_r = 23.0 * s
    pose = base_pose()
    pose.update(
        {
            "pelvis": (1.4, -4.0 * s, 1.0 * s),
            "spine_01": (2.4, 3.0 * s, -0.8 * s),
            "spine_03": (0.8, 3.4 * s, 0.0),
            "neck_01": (-0.4, -3.0 * s, 0.0),
            "head": (-0.3, -3.0 * s, 0.0),
            "clavicle_l": (0.0, 0.0, 3.0),
            "clavicle_r": (0.0, 0.0, -3.0),
            "upperarm_l": (18.0 * s + 1.0, 0.0, 5.5),
            "upperarm_r": (-18.0 * s + 1.0, 0.0, -5.5),
            "lowerarm_l": (-12.0 - 10.0 * max(0.0, -s), 0.0, 0.0),
            "lowerarm_r": (-12.0 - 10.0 * max(0.0, s), 0.0, 0.0),
            "hand_l": (-2.0, 0.0, 2.5),
            "hand_r": (-2.0, 0.0, -2.5),
            "thigh_l": (thigh_l, 0.0, 0.8),
            "thigh_r": (thigh_r, 0.0, -0.8),
            "calf_l": (knee_l, 0.0, 0.0),
            "calf_r": (knee_r, 0.0, 0.0),
            "foot_l": (-(thigh_l + knee_l) * 0.55, 0.0, 0.0),
            "foot_r": (-(thigh_r + knee_r) * 0.55, 0.0, 0.0),
        }
    )
    bob = 0.011 * math.cos(2.0 * p)
    sway = -0.008 * s
    return pose, (sway, 0.0, bob)


def talk_pose(frame: float):
    p = 2.0 * math.pi * frame / CLIP_FRAMES["Talk"]
    s = math.sin(p)
    s2 = math.sin(2.0 * p)
    c2 = math.cos(2.0 * p)
    pose = base_pose()
    pose.update(
        {
            "pelvis": (0.6, 1.6 * s, 0.2 * s),
            "spine_01": (1.4 + 0.8 * s2, 2.0 * s + 0.4 * s2, 0.3 * s),
            "spine_03": (0.3 + 0.5 * math.sin(2.0 * p + 0.5), 3.0 * math.sin(p + 0.2), 0.0),
            "neck_01": (-0.4 + 0.8 * math.sin(2.0 * p + 0.8), -1.6 * math.sin(p + 0.1), 0.0),
            "head": (0.4 + 1.4 * math.sin(2.0 * p + 1.0), 4.2 * math.sin(p + 0.3) + 1.8 * s2, 0.0),
            "clavicle_l": (0.0, 0.0, 2.8 + 0.8 * s2),
            "clavicle_r": (0.0, 0.0, -3.6 - 1.2 * s2),
            "upperarm_l": (-5.0 + 5.0 * math.sin(p + math.pi), 0.0, 6.0 + 1.6 * s2),
            "upperarm_r": (-18.0 + 12.0 * s - 7.0 * c2, 0.0, -16.0 + 4.5 * math.sin(2.0 * p + 0.4)),
            "lowerarm_l": (-26.0 + 7.0 * math.sin(p + 0.9), 0.0, 0.0),
            "lowerarm_r": (-62.0 + 19.0 * math.sin(p + 0.6) - 7.0 * c2, 0.0, 0.0),
            "hand_l": (-4.0 + 3.5 * math.sin(2.0 * p + 0.3), 0.0, 2.0),
            "hand_r": (-8.0 + 9.0 * math.sin(p + 1.0), 0.0, -5.0 + 7.0 * s2),
            "thigh_l": (0.4 + 0.4 * s, 0.0, 0.8),
            "thigh_r": (0.4 - 0.4 * s, 0.0, -0.8),
            "calf_l": (1.8 + 0.4 * s, 0.0, 0.0),
            "calf_r": (1.8 - 0.4 * s, 0.0, 0.0),
        }
    )
    return pose, (0.0, 0.0, 0.003 * math.sin(2.0 * p))


JUMP_KEYS = {
    "z": [(0, 0.0), (6, -0.127), (11, 0.02), (19, 0.34), (27, 0.05), (31, -0.079), (36, -0.152), (44, -0.02), (52, 0.0)],
    "thigh": [(0, 0.3), (6, -38.0), (11, -5.0), (19, -22.0), (27, -8.0), (31, -30.0), (36, -42.0), (44, -5.0), (52, 0.3)],
    "calf": [(0, 1.4), (6, 64.0), (11, 6.0), (19, 38.0), (27, 10.0), (31, 50.0), (36, 70.0), (44, 6.0), (52, 1.4)],
    "foot": [(0, -1.4), (6, -28.0), (11, 6.0), (19, -14.0), (27, -6.0), (31, -22.0), (36, -30.0), (44, -2.0), (52, -1.4)],
    "spine": [(0, 0.8), (6, 16.0), (11, -4.0), (19, -2.0), (27, 4.0), (31, 14.0), (36, 18.0), (44, 2.0), (52, 0.8)],
    "spine3": [(0, 0.2), (6, 6.0), (11, -3.0), (19, -1.0), (27, 2.0), (31, 5.0), (36, 7.0), (44, 0.8), (52, 0.2)],
    "head": [(0, 0.0), (6, -6.0), (11, 2.0), (19, 3.0), (27, 0.0), (31, -5.0), (36, -7.0), (44, 0.0), (52, 0.0)],
    "arm": [(0, -1.0), (6, 28.0), (11, -70.0), (19, -95.0), (27, -50.0), (31, 10.0), (36, 25.0), (44, -2.0), (52, -1.0)],
    "abduct": [(0, 5.2), (6, 10.0), (11, 14.0), (19, 18.0), (31, 10.0), (36, 8.0), (52, 5.2)],
    "elbow": [(0, -7.0), (6, -15.0), (11, -25.0), (19, -40.0), (27, -25.0), (31, -15.0), (36, -20.0), (44, -8.0), (52, -7.0)],
}


def jump_pose(frame: float):
    v = {name: sample(keys, frame) for name, keys in JUMP_KEYS.items()}
    pose = base_pose()
    pose.update(
        {
            "pelvis": (v["spine"] * 0.25, 0.0, 0.0),
            "spine_01": (v["spine"], 0.0, 0.0),
            "spine_03": (v["spine3"], 0.0, 0.0),
            "neck_01": (-v["head"] * 0.35, 0.0, 0.0),
            "head": (v["head"], 0.0, 0.0),
            "upperarm_l": (v["arm"], 0.0, v["abduct"]),
            "upperarm_r": (v["arm"], 0.0, -v["abduct"]),
            "lowerarm_l": (v["elbow"], 0.0, 0.0),
            "lowerarm_r": (v["elbow"], 0.0, 0.0),
            "thigh_l": (v["thigh"], 0.0, 0.8),
            "thigh_r": (v["thigh"], 0.0, -0.8),
            "calf_l": (v["calf"], 0.0, 0.0),
            "calf_r": (v["calf"], 0.0, 0.0),
            "foot_l": (v["foot"], 0.0, 0.0),
            "foot_r": (v["foot"], 0.0, 0.0),
        }
    )
    return pose, (0.0, 0.0, v["z"])


def turn_pose(frame: float):
    n = CLIP_FRAMES["Turn_L"]
    # The head and chest lead, the hips follow with a small overshoot and settle.
    yaw = 90.0 * smoothstep(frame / 16.0) + 4.0 * math.sin(math.pi * frame / 16.0) * (0.5 if frame < 16 else 0.0)
    lead = math.sin(math.pi * frame / 18.0)
    step_l = math.sin(math.pi * max(0.0, min(1.0, frame / 9.0)))
    step_r = math.sin(math.pi * max(0.0, min(1.0, (frame - 8.0) / 10.0))) if frame >= 8 else 0.0
    dip = -0.045 * math.sin(math.pi * frame / n)
    pose = base_pose()
    pose.update(
        {
            "pelvis": (1.0, yaw, 1.2 * lead),
            "spine_01": (1.8, 9.0 * lead, 0.6 * lead),
            "spine_03": (0.5, 8.0 * lead, 0.0),
            "neck_01": (-0.3, -10.0 * lead, 0.0),
            "head": (0.2, -16.0 * lead, 0.0),
            "upperarm_l": (-2.0, 0.0, 7.0 + 5.0 * lead),
            "upperarm_r": (-2.0, 0.0, -7.0 - 5.0 * lead),
            "lowerarm_l": (-10.0 - 5.0 * lead, 0.0, 0.0),
            "lowerarm_r": (-10.0 - 5.0 * lead, 0.0, 0.0),
            "thigh_l": (-8.0 * step_l, 0.0, 0.8),
            "thigh_r": (-8.0 * step_r, 0.0, -0.8),
            "calf_l": (1.4 + 22.0 * step_l, 0.0, 0.0),
            "calf_r": (1.4 + 20.0 * step_r, 0.0, 0.0),
            "foot_l": (-1.4 - 10.0 * step_l, 0.0, 0.0),
            "foot_r": (-1.4 - 9.0 * step_r, 0.0, 0.0),
        }
    )
    return pose, (0.0, 0.0, dip)


CLIP_POSES = {
    "Idle": idle_pose,
    "Jump": jump_pose,
    "Talk": talk_pose,
    "Turn_L": turn_pose,
    "Walk": walk_pose,
}


def clear_pose(arm) -> None:
    for pb in arm.pose.bones:
        pb.rotation_mode = "QUATERNION"
        pb.rotation_quaternion = (1.0, 0.0, 0.0, 0.0)
        pb.location = (0.0, 0.0, 0.0)
        pb.scale = (1.0, 1.0, 1.0)


def set_pelvis_offset(arm, offset_world: Vector) -> None:
    pb = arm.pose.bones.get("pelvis")
    if pb is None:
        return
    rest_rotation = arm.data.bones["pelvis"].matrix_local.to_quaternion()
    pb.location = rest_rotation.inverted() @ offset_world


def build_clip(arm, name: str, pose_fn) -> None:
    action = bpy.data.actions.new(name=name)
    action.use_fake_user = True
    arm.animation_data.action = action
    frames = CLIP_FRAMES[name]
    for frame in range(frames + 1):
        pose, offset = pose_fn(frame)
        clear_pose(arm)
        for bone_name, euler in pose.items():
            pb = arm.pose.bones.get(bone_name)
            if pb is not None:
                pb.rotation_quaternion = euler_quat(*euler)
        set_pelvis_offset(arm, Vector(offset))
        for pb in arm.pose.bones:
            pb.keyframe_insert(data_path="rotation_quaternion", frame=frame)
        arm.pose.bones["pelvis"].keyframe_insert(data_path="location", frame=frame)
    arm.animation_data.action = None
    clear_pose(arm)


def add_nla_track(arm, name: str, action) -> None:
    track = arm.animation_data.nla_tracks.new()
    track.name = name
    strip = track.strips.new(name, 0, action)
    strip.name = name


def rebuild_file(path: str, out_path: str) -> None:
    bpy.ops.wm.read_factory_settings(use_empty=True)
    bpy.ops.import_scene.gltf(filepath=path)
    bpy.context.scene.render.fps = FPS
    bpy.context.scene.render.fps_base = 1.0

    for obj in list(bpy.data.objects):
        if "icosphere" in obj.name.lower():
            bpy.data.objects.remove(obj, do_unlink=True)

    arm = next((o for o in bpy.data.objects if o.type == "ARMATURE"), None)
    if arm is None or arm.animation_data is None:
        raise RuntimeError(f"{path}: no animated armature found")

    keep_actions = {}
    for clip in PROJECT_CLIPS:
        track = arm.animation_data.nla_tracks.get(clip)
        if track is None:
            raise RuntimeError(f"{path}: project clip {clip} missing")
        strip = track.strips[0]
        if strip.action is None:
            raise RuntimeError(f"{path}: project clip {clip} has no action")
        keep_actions[clip] = strip.action

    for track in list(arm.animation_data.nla_tracks):
        arm.animation_data.nla_tracks.remove(track)
    arm.animation_data.action = None
    for action in list(bpy.data.actions):
        if action not in keep_actions.values():
            bpy.data.actions.remove(action)

    clear_pose(arm)
    for name in CLIP_FRAMES:
        build_clip(arm, name, CLIP_POSES[name])

    for clip, action in keep_actions.items():
        add_nla_track(arm, clip, action)
    for name in CLIP_FRAMES:
        add_nla_track(arm, name, bpy.data.actions[name])

    for track in arm.animation_data.nla_tracks:
        track.mute = False
    bpy.context.scene.frame_set(0)
    bpy.context.view_layer.update()

    os.makedirs(os.path.dirname(out_path), exist_ok=True)
    bpy.ops.export_scene.gltf(
        filepath=out_path,
        export_format="GLB",
        export_animations=True,
        export_nla_strips=True,
        export_nla_strips_merged_animation_name="Idle",
    )
    print(f"MOTION_REBUILT {os.path.basename(path)} -> {out_path} bytes={os.path.getsize(out_path)}")


def main() -> None:
    argv = sys.argv[sys.argv.index("--") + 1 :] if "--" in sys.argv else []
    parser = argparse.ArgumentParser(description=__doc__)
    parser.add_argument("--only", action="append", default=[], help="character GLB filename to rebuild (repeatable)")
    parser.add_argument("--output-dir", default=None, help="write elsewhere instead of overwriting models")
    args = parser.parse_args(argv)

    files = sorted(glob.glob(os.path.join(MODELS_DIR, "char_*.glb")))
    if args.only:
        wanted = set(args.only)
        files = [f for f in files if os.path.basename(f) in wanted]
        missing = wanted - {os.path.basename(f) for f in files}
        if missing:
            raise SystemExit(f"unknown character GLB(s): {sorted(missing)}")
    if not files:
        raise SystemExit("no character GLBs found")

    for path in files:
        name = os.path.basename(path)
        out_path = os.path.join(args.output_dir, name) if args.output_dir else path
        rebuild_file(path, out_path)


if __name__ == "__main__":
    main()
