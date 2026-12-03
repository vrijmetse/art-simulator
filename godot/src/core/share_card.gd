class_name ArtShareCard
extends RefCounted

const Portraits := preload("res://src/core/portraits.gd")

# Compact 5x7 bitmap font encoding for uppercase ASCII, digits, and basic punctuation
const FONT_5X7 := {
	" ": [0, 0, 0, 0, 0],
	"-": [0x08, 0x08, 0x08, 0x08, 0],
	":": [0x24, 0, 0, 0, 0],
	".": [0x40, 0, 0, 0, 0],
	"/": [0x60, 0x18, 0x06, 0x01, 0],
	"#": [0x14, 0x3E, 0x14, 0x3E, 0x14],
	"+": [0x08, 0x08, 0x3E, 0x08, 0x08],
	"&": [0x36, 0x49, 0x55, 0x22, 0x50],
	"0": [0x3E, 0x51, 0x49, 0x45, 0x3E],
	"1": [0x00, 0x42, 0x7F, 0x40, 0x00],
	"2": [0x42, 0x61, 0x51, 0x49, 0x46],
	"3": [0x21, 0x41, 0x45, 0x4B, 0x31],
	"4": [0x18, 0x14, 0x12, 0x7F, 0x10],
	"5": [0x27, 0x45, 0x45, 0x45, 0x39],
	"6": [0x3C, 0x4A, 0x49, 0x49, 0x30],
	"7": [0x01, 0x71, 0x09, 0x05, 0x03],
	"8": [0x36, 0x49, 0x49, 0x49, 0x36],
	"9": [0x06, 0x49, 0x49, 0x29, 0x1E],
	"A": [0x7E, 0x11, 0x11, 0x11, 0x7E],
	"B": [0x7F, 0x49, 0x49, 0x49, 0x36],
	"C": [0x3E, 0x41, 0x41, 0x41, 0x22],
	"D": [0x7F, 0x41, 0x41, 0x22, 0x1C],
	"E": [0x7F, 0x49, 0x49, 0x49, 0x41],
	"F": [0x7F, 0x09, 0x09, 0x09, 0x01],
	"G": [0x3E, 0x41, 0x49, 0x49, 0x7A],
	"H": [0x7F, 0x08, 0x08, 0x08, 0x7F],
	"I": [0x00, 0x41, 0x7F, 0x41, 0x00],
	"J": [0x20, 0x40, 0x41, 0x3F, 0x01],
	"K": [0x7F, 0x08, 0x14, 0x22, 0x41],
	"L": [0x7F, 0x40, 0x40, 0x40, 0x40],
	"M": [0x7F, 0x02, 0x0C, 0x02, 0x7F],
	"N": [0x7F, 0x04, 0x08, 0x10, 0x7F],
	"O": [0x3E, 0x41, 0x41, 0x41, 0x3E],
	"P": [0x7F, 0x09, 0x09, 0x09, 0x06],
	"Q": [0x3E, 0x41, 0x51, 0x21, 0x5E],
	"R": [0x7F, 0x09, 0x19, 0x29, 0x46],
	"S": [0x46, 0x49, 0x49, 0x49, 0x31],
	"T": [0x01, 0x01, 0x7F, 0x01, 0x01],
	"U": [0x3F, 0x40, 0x40, 0x40, 0x3F],
	"V": [0x1F, 0x20, 0x40, 0x20, 0x1F],
	"W": [0x7F, 0x20, 0x18, 0x20, 0x7F],
	"X": [0x63, 0x14, 0x08, 0x14, 0x63],
	"Y": [0x07, 0x08, 0x70, 0x08, 0x07],
	"Z": [0x61, 0x51, 0x49, 0x45, 0x43],
	"*": [0x14, 0x08, 0x3E, 0x08, 0x14],
	"(": [0x00, 0x1C, 0x22, 0x41, 0x00],
	")": [0x00, 0x41, 0x22, 0x1C, 0x00],
	"[": [0x00, 0x7F, 0x41, 0x41, 0x00],
	"]": [0x00, 0x41, 0x41, 0x7F, 0x00],
}

static func _draw_pixel(img: Image, x: int, y: int, col: Color) -> void:
	if x >= 0 and x < img.get_width() and y >= 0 and y < img.get_height():
		img.set_pixel(x, y, col)

static func _draw_rect_fill(img: Image, rx: int, ry: int, rw: int, rh: int, col: Color) -> void:
	var w := img.get_width()
	var h := img.get_height()
	var x1: int = clampi(rx, 0, w)
	var y1: int = clampi(ry, 0, h)
	var x2: int = clampi(rx + rw, 0, w)
	var y2: int = clampi(ry + rh, 0, h)
	for y in range(y1, y2):
		for x in range(x1, x2):
			img.set_pixel(x, y, col)

static func _draw_rect_stroke(img: Image, rx: int, ry: int, rw: int, rh: int, thickness: int, col: Color) -> void:
	_draw_rect_fill(img, rx, ry, rw, thickness, col)
	_draw_rect_fill(img, rx, ry + rh - thickness, rw, thickness, col)
	_draw_rect_fill(img, rx, ry, thickness, rh, col)
	_draw_rect_fill(img, rx + rw - thickness, ry, thickness, rh, col)

static func _draw_text_5x7(img: Image, text_str: String, start_x: int, start_y: int, scale_factor: int, col: Color) -> void:
	var cur_x := start_x
	var upper := text_str.to_upper()
	for i in range(upper.length()):
		var ch := upper[i]
		var cols: Array = FONT_5X7.get(ch, FONT_5X7[" "])
		for col_idx in range(cols.size()):
			var bitmask: int = int(cols[col_idx])
			for row_idx in range(7):
				if (bitmask & (1 << row_idx)) != 0:
					_draw_rect_fill(img, cur_x + col_idx * scale_factor, start_y + row_idx * scale_factor, scale_factor, scale_factor, col)
		cur_x += (cols.size() + 1) * scale_factor

static func generate_card_image(save: Dictionary, locale: String = "id") -> Image:
	var w := 512
	var h := 640
	var img := Image.create(w, h, false, Image.FORMAT_RGBA8)

	# 1. Background ivory & warm teak border
	_draw_rect_fill(img, 0, 0, w, h, Color(0.976, 0.961, 0.925))
	_draw_rect_stroke(img, 12, 12, w - 24, h - 24, 6, Color(0.42, 0.28, 0.16))
	_draw_rect_stroke(img, 22, 22, w - 44, h - 44, 2, Color(0.72, 0.58, 0.44))

	# 2. Header banner
	_draw_rect_fill(img, 28, 28, w - 56, 72, Color(0.129, 0.431, 0.263))
	var head_txt := "KARTU WARGA TELADAN RT 04" if locale != "en" else "RT 04 CITIZEN MERIT CARD"
	_draw_text_5x7(img, head_txt, 44, 44, 3, Color(1.0, 1.0, 1.0))
	var subhead_txt := "DESA MAKMUR SEJAHTERA - ART SIMULATOR" if locale != "en" else "VILLAGE COMMERCE - ART SIMULATOR"
	_draw_text_5x7(img, subhead_txt, 56, 74, 2, Color(0.85, 0.95, 0.88))

	# 3. Portrait box
	var prt_x := 44
	var prt_y := 120
	var prt_w := 140
	var prt_h := 140
	_draw_rect_fill(img, prt_x - 4, prt_y - 4, prt_w + 8, prt_h + 8, Color(0.42, 0.28, 0.16))
	_draw_rect_fill(img, prt_x, prt_y, prt_w, prt_h, Color(0.89, 0.83, 0.75))

	var skin_hex := String(save.get("skin_hex", "#CA8E5E"))
	var shirt_hex := String(save.get("outfit_color_hex", "#4E7D63"))
	var starter_style := String(save.get("starter_style", "cepol"))
	var prt_tex := Portraits.get_player_portrait(skin_hex, shirt_hex, starter_style, "happy")
	if prt_tex != null:
		var prt_src: Image = prt_tex.get_image()
		if prt_src != null and not prt_src.is_empty():
			var scaled := prt_src.duplicate()
			scaled.resize(prt_w, prt_h, Image.INTERPOLATE_NEAREST)
			img.blit_rect(scaled, Rect2i(0, 0, prt_w, prt_h), Vector2i(prt_x, prt_y))

	# 4. Player identity on right
	var pname := String(save.get("player_name", "Mbak Sari")).to_upper()
	_draw_text_5x7(img, pname, 206, 126, 3, Color(0.18, 0.13, 0.09))

	var tier_id := String(save.get("active_tier_id", "kamar_kos"))
	var tier_name := "AHLI RUMAH MEWAH" if tier_id == "klaster_90" else ("AHLI PERUMAHAN 36" if tier_id == "perumahan_36" else "PEKERJA KAMAR KOS")
	if locale == "en":
		tier_name = "LUXURY VILLA SPECIALIST" if tier_id == "klaster_90" else ("SUBURBAN SPECIALIST" if tier_id == "perumahan_36" else "BOARDING HOUSE ART")
	_draw_text_5x7(img, tier_name, 206, 156, 2, Color(0.54, 0.32, 0.12))

	var stars := clampi(int(save.get("trust_stars", 5)), 1, 5)
	var star_glyphs := ""
	for _si in range(stars):
		star_glyphs += "* "
	star_glyphs = star_glyphs.strip_edges()
	var star_txt := "[%s] %d/5 BINTANG" % [star_glyphs, stars]
	if locale == "en":
		star_txt = "[%s] %d/5 STARS" % [star_glyphs, stars]
	_draw_text_5x7(img, star_txt, 206, 180, 2, Color(0.13, 0.43, 0.26))

	var reg_no := "NO.REG: RT04-2026-081"
	_draw_text_5x7(img, reg_no, 206, 206, 2, Color(0.42, 0.35, 0.28))

	# 5. Stats table panel
	_draw_rect_fill(img, 36, 280, w - 72, 230, Color(1.0, 1.0, 1.0))
	_draw_rect_stroke(img, 36, 280, w - 72, 230, 2, Color(0.85, 0.78, 0.68))

	var stat_hdr := "REKAM JEJAK & PRESTASI KERJA" if locale != "en" else "CAREER TRACK RECORD"
	_draw_text_5x7(img, stat_hdr, 52, 298, 2, Color(0.42, 0.28, 0.16))

	var shifts_done := int(save.get("total_shifts_completed", 0))
	var shifts_lbl := "TOTAL SHIFT SELESAI : %d SHIFT" % shifts_done if locale != "en" else "TOTAL SHIFTS DONE : %d SHIFTS" % shifts_done
	_draw_text_5x7(img, shifts_lbl, 52, 332, 2, Color(0.18, 0.13, 0.09))

	var bal_rp := int(save.get("total_earnings_rp", save.get("balance_rp", 0)))
	var earn_lbl := "TOTAL PENDAPATAN   : RP %s" % _format_num_commas(bal_rp) if locale != "en" else "TOTAL EARNINGS      : RP %s" % _format_num_commas(bal_rp)
	_draw_text_5x7(img, earn_lbl, 52, 366, 2, Color(0.13, 0.43, 0.26))

	var day_num := int(save.get("day", 1))
	var day_lbl := "HARI DI KAMPUNG     : HARI KE-%d" % day_num if locale != "en" else "DAYS IN TOWN        : DAY %d" % day_num
	_draw_text_5x7(img, day_lbl, 52, 400, 2, Color(0.18, 0.13, 0.09))

	var status_lbl := "STATUS WARGA        : TELADAN & AMANAH" if locale != "en" else "COMMUNITY STATUS    : EXEMPLARY & TRUSTED"
	_draw_text_5x7(img, status_lbl, 52, 434, 2, Color(0.54, 0.32, 0.12))

	var note_lbl := "DIVERIFIKASI OLEH   : PENGURUS RT 04" if locale != "en" else "VERIFIED BY         : RT 04 COMMITTEE"
	_draw_text_5x7(img, note_lbl, 52, 468, 2, Color(0.42, 0.35, 0.28))

	# 6. Seal stamp box on bottom right
	_draw_rect_fill(img, w - 160, h - 110, 120, 48, Color(0.72, 0.22, 0.16))
	_draw_rect_stroke(img, w - 160, h - 110, 120, 48, 2, Color(0.98, 0.90, 0.85))
	_draw_text_5x7(img, "RT 04 RESMI", w - 150, h - 98, 2, Color(1.0, 1.0, 1.0))
	_draw_text_5x7(img, "TERAKREDITASI", w - 152, h - 80, 1, Color(1.0, 0.95, 0.90))

	# 7. Footer note
	var foot_txt := "DIKELUARKAN OTENTIK OLEH KELURAHAN" if locale != "en" else "OFFICIALLY ISSUED BY RT 04"
	_draw_text_5x7(img, foot_txt, 44, h - 70, 2, Color(0.42, 0.35, 0.28))

	return img

static func export_png_buffer(save: Dictionary, locale: String = "id") -> PackedByteArray:
	var img := generate_card_image(save, locale)
	return img.save_png_to_buffer()

static func _format_num_commas(n: int) -> String:
	var s := str(absi(n))
	var res := ""
	var cnt := 0
	for i in range(s.length() - 1, -1, -1):
		res = s[i] + res
		cnt += 1
		if cnt % 3 == 0 and i > 0:
			res = "." + res
	return res
