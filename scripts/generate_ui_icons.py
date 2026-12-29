#!/usr/bin/env python3
"""Generate original clay-style app icons for ART Simulator.

These icons are assembled from simple geometric primitives and gradients.
They are original project assets; no third-party artwork is used.
Run from anywhere: python3 scripts/generate_ui_icons.py
"""
from __future__ import annotations

import math
from pathlib import Path

import numpy as np
from PIL import Image, ImageChops, ImageDraw, ImageFilter

OUT = Path(__file__).resolve().parents[1] / "godot" / "assets" / "ui"
S = 4
SIZE = 256
N = SIZE * S


def sc_box(box: tuple[float, float, float, float]) -> tuple[int, int, int, int]:
    return tuple(int(round(v * S)) for v in box)  # type: ignore[return-value]


def rgb(value: str) -> tuple[int, int, int]:
    value = value.lstrip("#")
    return tuple(int(value[i : i + 2], 16) for i in (0, 2, 4))  # type: ignore[return-value]


def mask_round(box, radius, outline=False, width=0):
    mask = Image.new("L", (N, N), 0)
    draw = ImageDraw.Draw(mask)
    draw.rounded_rectangle(
        sc_box(box),
        radius=int(round(radius * S)),
        fill=0 if outline else 255,
        outline=255 if outline else None,
        width=int(round(width * S)),
    )
    return mask


def mask_ellipse(box, outline=False, width=0):
    mask = Image.new("L", (N, N), 0)
    draw = ImageDraw.Draw(mask)
    draw.ellipse(
        sc_box(box),
        fill=0 if outline else 255,
        outline=255 if outline else None,
        width=int(round(width * S)),
    )
    return mask


def mask_poly(points):
    mask = Image.new("L", (N, N), 0)
    ImageDraw.Draw(mask).polygon([(int(round(x * S)), int(round(y * S))) for x, y in points], fill=255)
    return mask


def union(*masks):
    out = Image.new("L", (N, N), 0)
    for mask in masks:
        out = ImageChops.lighter(out, mask)
    return out


def gradient_piece(mask, top, bottom):
    bbox = mask.getbbox()
    if bbox is None:
        return Image.new("RGBA", (N, N), (0, 0, 0, 0))
    x0, y0, x1, y1 = bbox
    w, h = x1 - x0, y1 - y0
    t = np.linspace(0.0, 1.0, h)[:, None]
    colors = np.empty((h, w, 4), dtype=np.uint8)
    for channel in range(3):
        colors[:, :, channel] = (top[channel] * (1.0 - t) + bottom[channel] * t).astype(np.uint8)
    colors[:, :, 3] = 255
    gradient = Image.fromarray(colors, "RGBA")
    layer = Image.new("RGBA", (N, N), (0, 0, 0, 0))
    layer.paste(gradient, (x0, y0), mask.crop(bbox))
    return layer


def add_shadow(canvas, mask, offset=(0, 5), blur=5, alpha=95, color=(52, 37, 24)):
    shifted = Image.new("L", (N, N), 0)
    shifted.paste(mask, (int(round(offset[0] * S)), int(round(offset[1] * S))))
    blurred = shifted.filter(ImageFilter.GaussianBlur(blur * S))
    shadow = Image.new("RGBA", (N, N), (*color, 0))
    shadow.putalpha(blurred.point(lambda v: int(v * alpha / 255)))
    canvas.alpha_composite(shadow)


def add_piece(canvas, mask, top, bottom, shadow=True):
    if shadow:
        add_shadow(canvas, mask)
    canvas.alpha_composite(gradient_piece(mask, rgb(top) if isinstance(top, str) else top, rgb(bottom) if isinstance(bottom, str) else bottom))


def add_shine(canvas, mask, box, radius, alpha=63, blur=2.0):
    sheen = Image.new("RGBA", (N, N), (0, 0, 0, 0))
    ImageDraw.Draw(sheen).rounded_rectangle(
        sc_box(box), radius=int(round(radius * S)), fill=(255, 255, 255, alpha)
    )
    sheen = sheen.filter(ImageFilter.GaussianBlur(blur * S))
    clipped = Image.new("RGBA", (N, N), (0, 0, 0, 0))
    clipped.alpha_composite(sheen)
    clipped.putalpha(ImageChops.multiply(clipped.getchannel("A"), mask))
    canvas.alpha_composite(clipped)


def star_points(cx, cy, outer, inner, rotation=-math.pi / 2):
    points = []
    for i in range(10):
        radius = outer if i % 2 == 0 else inner
        angle = rotation + i * math.pi / 5
        points.append((cx + math.cos(angle) * radius, cy + math.sin(angle) * radius))
    return points


def gear_mask(cx, cy, r_root, r_outer, teeth, half_tooth_w, center_hole):
    mask = mask_ellipse((cx - r_root, cy - r_root, cx + r_root, cy + r_root))
    for i in range(teeth):
        angle = i * 2 * math.pi / teeth
        mid = (r_root + r_outer) * 0.5
        wx, wy = cx + math.cos(angle) * mid, cy + math.sin(angle) * mid
        ux, uy = math.cos(angle), math.sin(angle)
        vx, vy = -uy, ux
        half_h = (r_outer - r_root) * 0.5
        pts = [
            (wx + ux * half_h + vx * half_tooth_w, wy + uy * half_h + vy * half_tooth_w),
            (wx + ux * half_h - vx * half_tooth_w, wy + uy * half_h - vy * half_tooth_w),
            (wx - ux * half_h - vx * half_tooth_w, wy - uy * half_h - vy * half_tooth_w),
            (wx - ux * half_h + vx * half_tooth_w, wy - uy * half_h + vy * half_tooth_w),
        ]
        mask = ImageChops.lighter(mask, mask_poly(pts))
    hole = mask_ellipse((cx - center_hole, cy - center_hole, cx + center_hole, cy + center_hole))
    return ImageChops.subtract(mask, hole)


def tile(top, bottom):
    canvas = Image.new("RGBA", (N, N), (0, 0, 0, 0))
    shape = mask_round((42, 42, 214, 214), 34)
    add_shadow(canvas, shape, offset=(0, 7), blur=7, alpha=90)
    canvas.alpha_composite(gradient_piece(shape, rgb(top), rgb(bottom)))
    add_shine(canvas, shape, (45, 44, 150, 150), 30, alpha=46, blur=8.0)
    # Subtle raised bevel around the rim.
    rim = mask_round((44, 44, 212, 212), 32, outline=True, width=2)
    light_rim = Image.new("RGBA", (N, N), (255, 255, 255, 34))
    light_rim.putalpha(ImageChops.multiply(light_rim.getchannel("A"), rim))
    canvas.alpha_composite(light_rim)
    return canvas


def calendar_icon():
    canvas = tile("#A9B8DF", "#7C90C4")
    # Calendar body / thickness and top sheet.
    body = mask_round((73, 88, 183, 194), 13)
    add_piece(canvas, body, "#DCC5AE", "#B8967E")
    sheet = mask_round((73, 81, 183, 188), 13)
    add_piece(canvas, sheet, "#FFF9EE", "#EAD8C1", shadow=False)
    header = union(
        mask_round((73, 81, 183, 110), 13),
        mask_round((73, 92, 183, 110), 0),
    )
    add_piece(canvas, header, "#E48462", "#C8634B", shadow=False)
    add_shine(canvas, header, (78, 83, 178, 99), 8, alpha=42, blur=1.2)
    # Small title stroke in the header.
    title = mask_round((94, 95, 162, 100), 2.5)
    title_layer = Image.new("RGBA", (N, N), (255, 247, 227, 205))
    title_layer.putalpha(ImageChops.multiply(title_layer.getchannel("A"), title))
    canvas.alpha_composite(title_layer)
    # Binder rings.
    for x in (92, 151):
        ring = mask_round((x, 71, x + 13, 99), 6.5)
        add_piece(canvas, ring, "#F5D675", "#C99B3C")
        add_shine(canvas, ring, (x + 2, 74, x + 6, 92), 2, alpha=150, blur=0.6)
    # Date cells.
    cells = [(92, 121), (120, 121), (148, 121), (92, 147), (148, 147)]
    for i, (x, y) in enumerate(cells):
        cell = mask_round((x, y, x + 13, y + 13), 3)
        cell_layer = Image.new("RGBA", (N, N), (137, 112, 93, 165))
        cell_layer.putalpha(ImageChops.multiply(cell_layer.getchannel("A"), cell))
        canvas.alpha_composite(cell_layer)
    # Highlighted appointment day.
    day = mask_ellipse((118, 145, 136, 163))
    add_piece(canvas, day, "#F19A61", "#D86C4C", shadow=False)
    add_shine(canvas, day, (121, 147, 128, 154), 3, alpha=125, blur=0.8)
    return canvas


def reviews_icon():
    canvas = tile("#E5A4A6", "#C77B84")
    bubble = union(
        mask_round((64, 75, 192, 163), 24),
        mask_poly([(89, 153), (89, 190), (126, 160)]),
    )
    add_piece(canvas, bubble, "#FFF9EE", "#F0DDC6")
    add_shine(canvas, bubble, (72, 79, 184, 118), 18, alpha=65, blur=3.0)
    # Five rating stars.
    positions = [(86, 126), (107, 126), (128, 126), (149, 126), (170, 126)]
    for i, (cx, cy) in enumerate(positions):
        star = mask_poly(star_points(cx, cy, 9.5, 4.2))
        add_shadow(canvas, star, offset=(0, 2), blur=1.4, alpha=70)
        canvas.alpha_composite(gradient_piece(star, rgb("#FFEB9C"), rgb("#D7A13F")))
        add_shine(canvas, star, (cx - 3, cy - 5, cx + 3, cy - 1), 2, alpha=140, blur=0.5)
    # A small speech-tail highlight.
    tail_line = mask_round((100, 168, 121, 172), 2)
    tail_hi = Image.new("RGBA", (N, N), (255, 255, 255, 40))
    tail_hi.putalpha(ImageChops.multiply(tail_hi.getchannel("A"), tail_line))
    canvas.alpha_composite(tail_hi)
    return canvas


def leaderboard_icon():
    canvas = tile("#9BC8B5", "#5C9985")
    # Cup handles (ring strokes).
    left_handle = mask_ellipse((65, 94, 103, 136), outline=True, width=9)
    right_handle = mask_ellipse((153, 94, 191, 136), outline=True, width=9)
    for handle in (left_handle, right_handle):
        add_shadow(canvas, handle, offset=(0, 4), blur=3, alpha=80)
        canvas.alpha_composite(gradient_piece(handle, rgb("#F6DB84"), rgb("#C79335")))
    # Cup bowl.
    bowl = union(
        mask_round((84, 85, 172, 134), 25),
        mask_poly([(93, 128), (116, 155), (140, 155), (163, 128)]),
    )
    add_piece(canvas, bowl, "#F7DD86", "#CE9A3B")
    add_shine(canvas, bowl, (92, 89, 160, 113), 14, alpha=80, blur=3.0)
    # Star embossed on the cup.
    star = mask_poly(star_points(128, 114, 15, 6.5))
    star_hi = Image.new("RGBA", (N, N), (255, 248, 212, 160))
    star_hi.putalpha(ImageChops.multiply(star_hi.getchannel("A"), star))
    canvas.alpha_composite(star_hi)
    # Stem and base.
    stem = mask_round((119, 151, 137, 174), 7)
    add_piece(canvas, stem, "#E6BE62", "#B9852F")
    base = mask_round((97, 171, 159, 190), 9)
    add_piece(canvas, base, "#F2D37A", "#B9852F")
    add_shine(canvas, base, (104, 173, 152, 179), 4, alpha=100, blur=1.0)
    return canvas


def daily_log_icon():
    canvas = tile("#E5C57F", "#C39B54")
    # Thick cover and cream page block.
    cover = mask_round((71, 79, 182, 195), 13)
    add_piece(canvas, cover, "#557C78", "#315B5B")
    pages = mask_round((82, 86, 179, 186), 8)
    add_piece(canvas, pages, "#FFFAEF", "#EAD8BD")
    # Ruled lines.
    for y in range(103, 178, 13):
        line = mask_round((93, y, 168, y + 3), 1.5)
        line_layer = Image.new("RGBA", (N, N), (135, 109, 88, 140))
        line_layer.putalpha(ImageChops.multiply(line_layer.getchannel("A"), line))
        canvas.alpha_composite(line_layer)
    # Spine shading.
    spine = mask_round((71, 79, 84, 195), 8)
    add_piece(canvas, spine, "#426D6B", "#284F50", shadow=False)
    add_shine(canvas, spine, (76, 84, 79, 188), 2, alpha=55, blur=1.0)
    # Gold elastic strap and coral bookmark.
    strap = mask_round((168, 79, 177, 195), 3.5)
    add_piece(canvas, strap, "#F4D478", "#BF8C2D")
    bookmark = mask_poly([(99, 188), (118, 188), (118, 215), (108.5, 207), (99, 215)])
    add_shadow(canvas, bookmark, offset=(0, 2), blur=2, alpha=85)
    canvas.alpha_composite(gradient_piece(bookmark, rgb("#F0956D"), rgb("#C95F4B")))
    # Stamped label panel on the cover/page.
    label = mask_round((96, 90, 138, 106), 4)
    label_layer = Image.new("RGBA", (N, N), (223, 194, 143, 150))
    label_layer.putalpha(ImageChops.multiply(label_layer.getchannel("A"), label))
    canvas.alpha_composite(label_layer)
    return canvas


def career_icon():
    canvas = tile("#A5BED8", "#5D83A8")
    handle = mask_round((105, 68, 151, 112), 15, outline=True, width=9)
    add_shadow(canvas, handle, offset=(0, 4), blur=3, alpha=80)
    canvas.alpha_composite(gradient_piece(handle, rgb("#F4D27A"), rgb("#BE8B2E")))
    body = mask_round((68, 92, 188, 190), 14)
    add_piece(canvas, body, "#C98F62", "#88583B")
    add_shine(canvas, body, (76, 96, 180, 116), 10, alpha=55, blur=2.0)
    lid = union(mask_round((68, 86, 188, 134), 15), mask_round((68, 112, 188, 136), 0))
    add_piece(canvas, lid, "#DCA97B", "#AB724D", shadow=False)
    add_shine(canvas, lid, (76, 90, 180, 112), 12, alpha=64, blur=2.0)
    clasp = mask_round((115, 126, 141, 147), 5)
    add_piece(canvas, clasp, "#F7DB88", "#C79335")
    add_shine(canvas, clasp, (118, 128, 133, 135), 3, alpha=150, blur=0.5)
    return canvas


def wardrobe_icon():
    canvas = tile("#E4A9B8", "#BD7C8D")
    dress = mask_poly([
        (106, 86), (150, 86), (170, 93), (158, 116), (151, 110),
        (151, 138), (175, 190), (81, 190), (105, 138), (105, 110),
        (98, 116), (86, 93),
    ])
    dress = ImageChops.subtract(dress, mask_ellipse((114, 76, 142, 101)))
    add_piece(canvas, dress, "#FFF9EE", "#E8D5BD")
    add_shine(canvas, dress, (109, 92, 146, 122), 10, alpha=60, blur=2.0)
    belt = mask_round((102, 131, 154, 140), 4)
    add_piece(canvas, belt, "#44827D", "#2E5F5F")
    apron = mask_round((112, 148, 144, 182), 7)
    add_piece(canvas, apron, "#F0A58B", "#C86558")
    add_shine(canvas, apron, (116, 151, 139, 160), 5, alpha=90, blur=1.0)
    return canvas


def room_icon():
    canvas = tile("#E8CB86", "#C29B55")
    headboard = mask_round((64, 96, 88, 170), 10)
    add_piece(canvas, headboard, "#B9845D", "#885637")
    frame = mask_round((68, 130, 190, 188), 12)
    add_piece(canvas, frame, "#A9734D", "#764A33")
    mattress = mask_round((75, 116, 182, 158), 14)
    add_piece(canvas, mattress, "#FFF8EB", "#E7D2BA", shadow=False)
    pillow = mask_round((82, 103, 122, 134), 12)
    add_piece(canvas, pillow, "#FFFDF5", "#E9D7C1")
    blanket = mask_round((122, 108, 184, 164), 14)
    add_piece(canvas, blanket, "#69A89F", "#3E7A73")
    fold = mask_round((122, 108, 184, 126), 11)
    add_piece(canvas, fold, "#83BDB3", "#5A9990", shadow=False)
    add_shine(canvas, blanket, (130, 112, 176, 136), 8, alpha=55, blur=2.0)
    return canvas


def skills_icon():
    canvas = tile("#9ECCA8", "#5B9B83")
    for box, top, bottom in [
        ((79, 141, 102, 180), "#F8E6B8", "#D5B16B"),
        ((113, 122, 136, 180), "#FAE9BD", "#D8B36A"),
        ((147, 103, 170, 180), "#FCEBC4", "#D9B36A"),
    ]:
        bar = mask_round(box, 8)
        add_piece(canvas, bar, top, bottom)
        add_shine(canvas, bar, (box[0] + 4, box[1] + 3, box[2] - 4, box[1] + 12), 8, alpha=80, blur=1.0)
    star = mask_poly(star_points(128, 79, 18, 8))
    add_piece(canvas, star, "#FFE79B", "#D6A13E")
    add_shine(canvas, star, (123, 69, 133, 79), 4, alpha=150, blur=0.7)
    return canvas


def business_icon():
    canvas = tile("#ECBB84", "#C8874C")
    canopy = union(
        mask_round((64, 89, 192, 121), 13),
        mask_ellipse((64, 108, 100, 136)),
        mask_ellipse((84, 108, 120, 136)),
        mask_ellipse((136, 108, 172, 136)),
        mask_ellipse((156, 108, 192, 136)),
    )
    add_piece(canvas, canopy, "#FFF4DF", "#EAD4B5")
    for x in (90, 126, 162):
        stripe = mask_round((x, 89, x + 13, 135), 4)
        stripe = ImageChops.multiply(stripe, canopy)
        layer = Image.new("RGBA", (N, N), (205, 118, 96, 150))
        layer.putalpha(ImageChops.multiply(layer.getchannel("A"), stripe))
        canvas.alpha_composite(layer)
    add_shine(canvas, canopy, (73, 92, 183, 108), 8, alpha=48, blur=2.0)
    base = mask_round((78, 130, 180, 190), 10)
    add_piece(canvas, base, "#FFF6E4", "#E5CBA7")
    window = mask_round((95, 142, 134, 184), 5)
    add_piece(canvas, window, "#5A9A8E", "#356C68", shadow=False)
    add_shine(canvas, window, (99, 146, 127, 158), 5, alpha=48, blur=1.0)
    coin = mask_ellipse((146, 146, 190, 190))
    add_piece(canvas, coin, "#FFE28A", "#C9912F")
    ring = mask_ellipse((153, 153, 183, 183), outline=True, width=3)
    ring_layer = Image.new("RGBA", (N, N), (255, 255, 255, 120))
    ring_layer.putalpha(ImageChops.multiply(ring_layer.getchannel("A"), ring))
    canvas.alpha_composite(ring_layer)
    add_shine(canvas, coin, (151, 148, 176, 160), 5, alpha=120, blur=1.0)
    return canvas


def profile_icon():
    canvas = tile("#B7AEDB", "#766CA8")
    shoulders = ImageChops.multiply(mask_ellipse((78, 126, 178, 210)), mask_round((42, 42, 214, 214), 34))
    add_piece(canvas, shoulders, "#FFF5E7", "#DFC9AE")
    apron = ImageChops.multiply(mask_poly([(108, 140), (148, 140), (157, 206), (99, 206)]), mask_round((42, 42, 214, 214), 34))
    add_piece(canvas, apron, "#6EAA9F", "#447C77", shadow=False)
    neck = mask_round((116, 113, 140, 142), 8)
    add_piece(canvas, neck, "#EFC1A0", "#C8916C", shadow=False)
    hair = mask_ellipse((92, 58, 164, 134))
    add_piece(canvas, hair, "#513A31", "#2B211D")
    face = mask_ellipse((107, 73, 149, 123))
    add_piece(canvas, face, "#F2C6A3", "#CE9772", shadow=False)
    fringe = ImageChops.subtract(mask_ellipse((94, 59, 162, 105)), mask_ellipse((108, 78, 148, 112)))
    add_piece(canvas, fringe, "#5B4237", "#352620", shadow=False)
    add_shine(canvas, face, (115, 79, 133, 92), 5, alpha=75, blur=1.0)
    return canvas


def achievements_icon():
    canvas = tile("#D9A5AF", "#A06376")
    for pts, top, bottom in [
        ([(110, 75), (126, 111), (98, 135), (80, 97)], "#E9997C", "#C96152"),
        ([(146, 75), (130, 111), (158, 135), (176, 97)], "#99C7BB", "#508B80"),
    ]:
        ribbon = mask_poly(pts)
        add_piece(canvas, ribbon, top, bottom)
        add_shine(canvas, ribbon, (103, 80, 127, 96), 5, alpha=70, blur=1.0)
    medal = mask_ellipse((90, 103, 166, 179))
    add_piece(canvas, medal, "#FCE28E", "#C89132")
    add_shine(canvas, medal, (100, 108, 147, 131), 9, alpha=95, blur=2.0)
    star = mask_poly(star_points(128, 141, 18, 8))
    add_piece(canvas, star, "#FFE9A0", "#CE9A3D", shadow=False)
    return canvas


def settings_icon():
    canvas = tile("#A9C0CE", "#6D879A")
    gear = gear_mask(128, 128, 38, 55, 8, 11, 17)
    add_piece(canvas, gear, "#F8EBCF", "#C6AE7A")
    add_shine(canvas, gear, (99, 89, 158, 128), 20, alpha=65, blur=3.0)
    return canvas


def letters_icon():
    canvas = tile("#E8C48A", "#BE8E52")
    envelope = mask_round((60, 78, 196, 184), 17)
    add_piece(canvas, envelope, "#FFF8E8", "#E6D0AA")
    letter = mask_round((73, 89, 183, 173), 9)
    add_piece(canvas, letter, "#F7E8CC", "#E0C494", shadow=False)
    flap = mask_poly(
        [(60, 82), (128, 132), (196, 82), (196, 108), (128, 158), (60, 108)]
    )
    add_piece(canvas, flap, "#F2D8AA", "#D1A96E")
    add_shine(canvas, flap, (72, 86, 150, 116), 8, alpha=60, blur=2.0)
    seal = mask_ellipse((112, 120, 144, 152))
    add_piece(canvas, seal, "#D96A5A", "#A84035")
    add_shine(canvas, seal, (116, 124, 134, 136), 4, alpha=115, blur=0.8)
    for y in (73, 82, 91):
        line = mask_round((148, y, 176, y + 4), 2)
        add_piece(canvas, line, "#C9A66F", "#B48C55", shadow=False)
    return canvas


GENERATORS = {
    "app_calendar.png": calendar_icon,
    "app_reviews.png": reviews_icon,
    "app_leaderboard.png": leaderboard_icon,
    "app_log.png": daily_log_icon,
    "app_career.png": career_icon,
    "app_wardrobe.png": wardrobe_icon,
    "app_room.png": room_icon,
    "app_skills.png": skills_icon,
    "app_business.png": business_icon,
    "app_profile.png": profile_icon,
    "app_achievements.png": achievements_icon,
    "app_settings.png": settings_icon,
    "app_letters.png": letters_icon,
}


def main() -> None:
    OUT.mkdir(parents=True, exist_ok=True)
    for name, generate in GENERATORS.items():
        icon = generate().resize((SIZE, SIZE), Image.Resampling.LANCZOS)
        icon.save(OUT / name, optimize=True)
        print("wrote", OUT / name)


if __name__ == "__main__":
    main()
