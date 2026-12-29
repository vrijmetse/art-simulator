import re
import unittest
from pathlib import Path


MAIN_GAME = Path("godot/src/scenes/main_game.gd")
LAUNDRY_BOARD = Path("godot/src/ui/laundry_sort_board.gd")
SOCK_BOARD = Path("godot/src/ui/sock_match_board.gd")


def _calls(text: str, name: str) -> list[str]:
    """Return the contents of every balanced call to ``name``."""
    found: list[str] = []
    for match in re.finditer(r"\b" + re.escape(name) + r"\(", text):
        start = match.end()
        depth = 1
        index = start
        quote = None
        escaped = False
        while index < len(text):
            char = text[index]
            if quote:
                if escaped:
                    escaped = False
                elif char == "\\":
                    escaped = True
                elif char == quote:
                    quote = None
            else:
                if char in ('"', "'"):
                    quote = char
                elif char in "([{":
                    depth += 1
                elif char in ")]}":
                    depth -= 1
                    if depth == 0:
                        found.append(text[start:index])
                        break
            index += 1
    return found


def _split_top_level(inner: str) -> list[str]:
    args: list[str] = []
    start = 0
    depth = 0
    quote = None
    escaped = False
    for index, char in enumerate(inner):
        if quote:
            if escaped:
                escaped = False
            elif char == "\\":
                escaped = True
            elif char == quote:
                quote = None
        else:
            if char in ('"', "'"):
                quote = char
            elif char in "([{":
                depth += 1
            elif char in ")]}":
                depth -= 1
            elif char == "," and depth == 0:
                args.append(inner[start:index].strip())
                start = index + 1
    args.append(inner[start:].strip())
    return args


class UiTokenTests(unittest.TestCase):
    def test_spacing_margins_icons_and_control_heights_use_tokens(self) -> None:
        source = MAIN_GAME.read_text(encoding="utf-8")
        theme_constant = re.compile(
            r'add_theme_constant_override\("(?:separation|h_separation|v_separation|'
            r"margin_(?:left|right|top|bottom)|icon_max_width)\",\s*\d+\)"
        )
        self.assertIsNone(theme_constant.search(source))
        control_height = re.compile(
            r"custom_minimum_size\s*=\s*Vector2\([^,\n]+,\s*(?:44|46|48|56|58|60|62|68)\s*\)"
        )
        self.assertIsNone(control_height.search(source))
        self.assertIn("UiScale.SPACE_0", source)
        self.assertIn("float(UiScale.TOUCH_MIN)", source)

    def test_stylebox_radii_and_padding_use_tokens(self) -> None:
        main_source = MAIN_GAME.read_text(encoding="utf-8")
        board_source = LAUNDRY_BOARD.read_text(encoding="utf-8")
        sock_source = SOCK_BOARD.read_text(encoding="utf-8")
        for call in _calls(main_source, "_make_box"):
            if "radius: int" in call:
                continue
            args = _split_top_level(call)
            for index in (2, 3, 4):
                if len(args) > index:
                    self.assertFalse(
                        re.fullmatch(r"\d+", args[index]),
                        f"Literal _make_box radius/padding argument: {args[index]}",
                    )
        for call in _calls(board_source, "_box"):
            if "radius: int" in call:
                continue
            args = _split_top_level(call)
            if len(args) > 2:
                self.assertFalse(
                    re.fullmatch(r"\d+", args[2]),
                    f"Literal Laundry box radius argument: {args[2]}",
                )
        for call in _calls(sock_source, "_box"):
            if "radius: int" in call:
                continue
            args = _split_top_level(call)
            if len(args) > 2:
                self.assertFalse(
                    re.fullmatch(r"\d+", args[2]),
                    f"Literal Sock box radius argument: {args[2]}",
                )
        self.assertIsNone(re.search(r"set_corner_radius_all\(\d+\)", main_source))
        self.assertIsNone(re.search(r"set_corner_radius_all\(\d+\)", board_source))
        self.assertIsNone(re.search(r"set_corner_radius_all\(\d+\)", sock_source))
        self.assertIn("UiScale.RADIUS_PILL", main_source)
        self.assertIn("UiScale.RADIUS_LG", board_source)


if __name__ == "__main__":
    unittest.main()
