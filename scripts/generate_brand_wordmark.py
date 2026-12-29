#!/usr/bin/env python3
"""Render ART Simulator's original editorial wordmark.

The wordmark is rendered from project-bundled fonts so it can be reproduced
without external artwork. Fraunces is used under the SIL Open Font License
(see godot/assets/fonts/Fraunces-OFL.txt); DejaVu Sans is the project's UI face.
"""

from pathlib import Path

from PIL import Image, ImageDraw, ImageFilter, ImageFont


ROOT = Path(__file__).resolve().parents[1]
DISPLAY_FONT = ROOT / "godot/assets/fonts/Fraunces-Display.ttf"
SANS_FONT = ROOT / "godot/assets/fonts/DejaVuSans.ttf"
OUTPUT = ROOT / "godot/assets/ui/logo_art_flagship.png"

IVORY = (255, 246, 228, 255)
CREAM = (247, 228, 192, 255)
GOLD = (232, 181, 103, 255)
SHADOW = (8, 24, 19, 190)


def tracked(draw: ImageDraw.ImageDraw, text: str, font: ImageFont.FreeTypeFont, at: tuple[float, float], fill, tracking: float) -> None:
    x, baseline = at
    for character in text:
        draw.text((x, baseline), character, font=font, fill=fill, anchor="ls")
        x += draw.textlength(character, font=font) + tracking


def render() -> None:
    width, height = 1200, 760
    base = Image.new("RGBA", (width, height), (0, 0, 0, 0))
    shadow = Image.new("RGBA", (width, height), (0, 0, 0, 0))
    shadow_draw = ImageDraw.Draw(shadow)
    draw = ImageDraw.Draw(base)

    art_font = ImageFont.truetype(str(DISPLAY_FONT), 420)
    sim_font = ImageFont.truetype(str(SANS_FONT), 84)
    tag_font = ImageFont.truetype(str(SANS_FONT), 30)

    art_box = shadow_draw.textbbox((0, 0), "ART", font=art_font, anchor="la")
    art_width = art_box[2] - art_box[0]
    art_x = (width - art_width) // 2 - art_box[0]
    art_y = 40 - art_box[1]
    shadow_draw.text((art_x + 4, art_y + 8), "ART", font=art_font, fill=SHADOW, anchor="la")

    simulator_text = "SIMULATOR"
    simulator_tracking = 17
    simulator_widths = [shadow_draw.textlength(character, font=sim_font) for character in simulator_text]
    simulator_width = sum(simulator_widths) + simulator_tracking * (len(simulator_text) - 1)
    simulator_x = (width - simulator_width) // 2
    tracked(shadow_draw, simulator_text, sim_font, (simulator_x + 3, 520), SHADOW, simulator_tracking)

    tagline = "A COZY HOMEKEEPER STORY"
    tagline_tracking = 7
    tagline_width = sum(shadow_draw.textlength(character, font=tag_font) for character in tagline) + tagline_tracking * (len(tagline) - 1)
    tagline_x = (width - tagline_width) // 2
    tracked(shadow_draw, tagline, tag_font, (tagline_x + 2, 630), SHADOW, tagline_tracking)

    base.alpha_composite(shadow.filter(ImageFilter.GaussianBlur(8)))

    draw.text((art_x, art_y), "ART", font=art_font, fill=IVORY, anchor="la")
    tracked(draw, simulator_text, sim_font, (simulator_x, 520), CREAM, simulator_tracking)

    rule_y = 570
    draw.line((simulator_x + 70, rule_y, width // 2 - 24, rule_y), fill=GOLD, width=2)
    draw.line((width // 2 + 24, rule_y, simulator_x + simulator_width - 70, rule_y), fill=GOLD, width=2)
    draw.polygon(
        [(width // 2, rule_y - 8), (width // 2 + 8, rule_y), (width // 2, rule_y + 8), (width // 2 - 8, rule_y)],
        fill=GOLD,
    )
    tracked(draw, tagline, tag_font, (tagline_x, 630), GOLD, tagline_tracking)

    bounds = base.getbbox()
    if bounds is not None:
        padding = 18
        crop = (
            max(0, bounds[0] - padding),
            max(0, bounds[1] - padding),
            min(width, bounds[2] + padding),
            min(height, bounds[3] + padding),
        )
        base = base.crop(crop)

    OUTPUT.parent.mkdir(parents=True, exist_ok=True)
    base.save(OUTPUT)
    print(f"Wrote {OUTPUT} ({base.width}x{base.height})")


if __name__ == "__main__":
    render()
