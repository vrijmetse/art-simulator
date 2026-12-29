class_name ArtUiScale
extends RefCounted

# One shared type and spacing language for gameplay UI, menus and activities.
# The text ramp is intentionally shallow so dense HUD panels stay readable:
# 12 → 14 → 16 → 20 → 24 → 32.
const TYPE_CAPTION := 12
const TYPE_BODY := 14
const TYPE_LABEL := 16
const TYPE_SUBHEAD := 20
const TYPE_TITLE := 24
const TYPE_DISPLAY := 32

const SPACE_0 := 0
const SPACE_1 := 4
const SPACE_2 := 8
const SPACE_3 := 12
const SPACE_4 := 16
const SPACE_5 := 24
const SPACE_6 := 32
const SPACE_7 := 48

const TOUCH_MIN := 44
const BUTTON_SM := 44
const BUTTON_MD := 48
const BUTTON_LG := 56
const BUTTON_PRIMARY := 60

const RADIUS_SM := 10
const RADIUS_MD := 14
const RADIUS_LG := 18
const RADIUS_XL := 24
const RADIUS_PILL := 999

const ICON_SM := 16
const ICON_MD := 24
const ICON_LG := 32
const ICON_XL := 64
