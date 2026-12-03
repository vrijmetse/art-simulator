#!/usr/bin/env python3
"""
Remaster MakeHuman diffuse skin textures for ART Simulator characters.
Transforms crushed dark brown textures into authentic, glowing Indonesian skin tones
(Sawo Matang baseline, RGB ~202, 142, 94 / #CA8E5E) while preserving facial shadows,
nostril depth, and lip contours with a smooth non-linear tone curve.
"""

import glob
import math
import os
import colorsys
from PIL import Image

MODELS_DIR = "/home/ubuntu/projects/art-simulator/godot/assets/models"

def remaster_image(path: str) -> bool:
    fname = os.path.basename(path)
    im = Image.open(path).convert("RGBA")
    w, h = im.size
    px = im.load()

    # Check average luminance of non-transparent pixels
    total_lum = 0.0
    count = 0
    for y in range(h):
        for x in range(w):
            r, g, b, a = px[x, y]
            if a > 32:
                total_lum += (0.299 * r + 0.587 * g + 0.114 * b) / 255.0
                count += 1
    
    avg_lum = total_lum / max(1, count)
    print(f"[{fname}] Original average luminance: {avg_lum:.3f}")

    # If the image is already bright (e.g. char_budi, char_pak_rt with avg > 0.48), apply gentle warming
    if avg_lum >= 0.48:
        print(f"  -> Already natural tone (>= 0.48). Applying gentle warm polish.")
        gamma = 0.85
        gain_r, gain_g, gain_b = 1.04, 1.01, 0.98
    else:
        print(f"  -> Crushed dark texture (< 0.48). Applying full Indonesian Sawo Matang remaster.")
        gamma = 0.46
        gain_r, gain_g, gain_b = 1.18, 1.12, 1.02

    modified = 0
    for y in range(h):
        for x in range(w):
            r, g, b, a = px[x, y]
            if a <= 10:
                continue

            # Convert to HSV to test for skin vs deep features
            rf, gf, bf = r / 255.0, g / 255.0, b / 255.0
            _, _, v = colorsys.rgb_to_hsv(rf, gf, bf)

            # Deep shadows (nostrils, pupil edges, darkest eyebrow hair) are kept dark
            if v < 0.08:
                continue
            
            # Transition weight between deep features and skin
            weight = min(1.0, max(0.0, (v - 0.08) / 0.14))

            # Non-linear boost
            nr = min(1.0, math.pow(rf, gamma) * gain_r)
            ng = min(1.0, math.pow(gf, gamma) * gain_g)
            nb = min(1.0, math.pow(bf, gamma) * gain_b)

            fr = int(round((rf * (1.0 - weight) + nr * weight) * 255))
            fg = int(round((gf * (1.0 - weight) + ng * weight) * 255))
            fb = int(round((bf * (1.0 - weight) + nb * weight) * 255))

            px[x, y] = (fr, fg, fb, a)
            modified += 1

    im.save(path, "PNG", optimize=True)
    print(f"  -> Saved {modified} pixels to {path}")
    return True

def main():
    targets = sorted(glob.glob(os.path.join(MODELS_DIR, "*_Image_0_warm.png")))
    print(f"Found {len(targets)} character diffuse skin textures to remaster:")
    for t in targets:
        remaster_image(t)
    print("All textures remastered successfully!")

if __name__ == "__main__":
    main()
