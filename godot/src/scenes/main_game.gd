extends Node3D

const UiScale := preload("res://src/core/ui_scale.gd")
const I18n := preload("res://src/core/i18n.gd")
const CareerTiers := preload("res://src/core/career_tiers.gd")
const MajikanProfiles := preload("res://src/core/majikan_profiles.gd")
const MajikanCall := preload("res://src/core/majikan_call.gd")
const ChoreEngine := preload("res://src/core/chore_engine.gd")
const Economy := preload("res://src/core/economy.gd")
const Progression := preload("res://src/core/progression.gd")
const SaveStore := preload("res://src/core/save_store.gd")
const AudioSynth := preload("res://src/core/audio_synth.gd")
const AdaptiveMusic := preload("res://src/core/adaptive_music.gd")
const SceneVisuals := preload("res://src/core/scene_visuals.gd")
const NpcRoster := preload("res://src/core/npc_roster.gd")
const Neighborhood := preload("res://src/core/neighborhood.gd")
const Atmosphere := preload("res://src/core/atmosphere.gd")
const Settings := preload("res://src/core/settings_store.gd")
const PadInput := preload("res://src/core/pad_input.gd")
const StreetTraffic := preload("res://src/core/street_traffic.gd")
const Portraits := preload("res://src/core/portraits.gd")
const WishlistStory := preload("res://src/core/wishlist_story.gd")
const StreetPatrols := preload("res://src/core/street_patrols.gd")
const Retention := preload("res://src/core/retention.gd")
const LifeRhythm := preload("res://src/core/life_rhythm.gd")
const JemuranEvent := preload("res://src/core/jemuran_event.gd")
const HouseholdClues := preload("res://src/core/household_clues.gd")
const HouseholdSchedules := preload("res://src/core/household_schedules.gd")
const HouseholdDilemmas := preload("res://src/core/household_dilemmas.gd")
const CulturalNotes := preload("res://src/core/cultural_notes.gd")
const KosDecor := preload("res://src/core/kos_decor.gd")
const AgencyOps := preload("res://src/core/agency_ops.gd")
const RTChatFeed := preload("res://src/core/rt_chat_feed.gd")
const NeighborQuests := preload("res://src/core/neighbor_quests.gd")
const MajikanReviews := preload("res://src/core/majikan_reviews.gd")
const ShareCard := preload("res://src/core/share_card.gd")
const SideForaging := preload("res://src/core/side_foraging.gd")
const StreetIncidents := preload("res://src/core/street_incidents.gd")
const HomeActivities := preload("res://src/core/home_activities.gd")
const AudioCatalog := preload("res://src/core/audio_catalog.gd")
const AudioBank := preload("res://src/core/audio_bank.gd")
const Certifications := preload("res://src/core/certifications.gd")
const LiveOpsClient := preload("res://src/core/live_ops_client.gd")
const AppInfo := preload("res://src/core/app_info.gd")
const PrivacyCenter := preload("res://src/core/privacy_center.gd")
const CharacterMotion := preload("res://src/core/character_motion.gd")
const CharacterGestures := preload("res://src/core/character_gestures.gd")
const PlayerControllerScene := preload("res://src/scenes/player_controller.gd")
const ChoreHotspotScene := preload("res://src/scenes/chore_hotspot.gd")
const PracticeGauge := preload("res://src/ui/practice_gauge.gd")
const LaundrySortBoardScene := preload("res://src/ui/laundry_sort_board.gd")
const FridgeSortBoardScene := preload("res://src/ui/fridge_sort_board.gd")
const DustHuntBoardScene := preload("res://src/ui/dust_hunt_board.gd")
const FoldSequenceBoardScene := preload("res://src/ui/fold_sequence_board.gd")
const StainPickBoardScene := preload("res://src/ui/stain_pick_board.gd")
const SpicePickBoardScene := preload("res://src/ui/spice_pick_board.gd")
const CountBoardScene := preload("res://src/ui/count_board.gd")
const SequenceSceneBoardScene := preload("res://src/ui/sequence_scene_board.gd")
const EmoteWheelScene := preload("res://src/ui/emote_wheel.gd")
const RetentionBoardScene := preload("res://src/ui/retention_board.gd")
const EmoteReactions := preload("res://src/core/emote_reactions.gd")
const NeighborSmallTalk := preload("res://src/core/neighbor_small_talk.gd")
const PasarPagi := preload("res://src/core/pasar_pagi.gd")
const MarketStage := preload("res://src/scenes/market_stage.gd")
const MarketBoardScene := preload("res://src/ui/market_board.gd")
const BalaiWarga := preload("res://src/core/balai_warga.gd")
const SeasonalEvents := preload("res://src/core/seasonal_events.gd")
const BalaiStage := preload("res://src/scenes/balai_warga_stage.gd")
const BalaiBoardScene := preload("res://src/ui/balai_warga_board.gd")
const TamanBibit := preload("res://src/core/taman_bibit.gd")
const TamanBibitStage := preload("res://src/scenes/taman_bibit_stage.gd")
const TamanBibitBoardScene := preload("res://src/ui/taman_bibit_board.gd")
const WarungBuTini := preload("res://src/core/warung_bu_tini.gd")
const WarungBuTiniStage := preload("res://src/scenes/warung_bu_tini_stage.gd")
const WarungBuTiniBoardScene := preload("res://src/ui/warung_bu_tini_board.gd")
const CareerOffice := preload("res://src/core/career_office.gd")
const CareerOfficeStage := preload("res://src/scenes/career_office_stage.gd")
const CareerOfficeBoardScene := preload("res://src/ui/career_office_board.gd")
const Posyandu := preload("res://src/core/posyandu.gd")
const PosyanduStage := preload("res://src/scenes/posyandu_stage.gd")
const PosyanduBoardScene := preload("res://src/ui/posyandu_board.gd")
const VillageLetters := preload("res://src/core/village_letters.gd")
const VillageLettersBoardScene := preload("res://src/ui/village_letters_board.gd")
const SockMatchBoardScene := preload("res://src/ui/sock_match_board.gd")
const CharacterLife := preload("res://src/scenes/character_life.gd")

const CHORE_POSITIONS := {
	"make_bed": Vector3(-0.75, 0.0, -0.95),
	"sweep_floor": Vector3(0.20, 0.0, 0.35),
	"wash_dishes": Vector3(0.85, 0.0, -1.45),
	"cook_rice": Vector3(1.85, 0.0, -1.45),
	"iron_laundry": Vector3(1.35, 0.0, 0.55),
	"water_plants": Vector3(-1.45, 0.0, 0.95),
}
const GAMEPLAY_FOV := 68.0
const TITLE_FOV := 38.0
const HOME_HERO_FOV := 56.0
const HOME_HERO_CAM_OFFSET := Vector3(2.0, 2.1, 2.62)
const HOME_HERO_IDLE_SECONDS := 2.2
const CONVERSATION_CAM_FOV := 50.0
const CONVERSATION_CAM_DISTANCE := 2.45
const CONVERSATION_CAM_HEIGHT := 1.62
const CONVERSATION_CAM_LOOK_HEIGHT := 1.10
const CONVERSATION_CAM_BLEND_RATE := 2.2
const CHARACTER_GAZE_PLAYER_RANGE := 2.6
const CHARACTER_GAZE_NPC_RANGE := 3.4

const PHONE_APPS := [
	{"id": "bank", "ic": "app_bank", "id_lbl": "Bank Desaku", "en_lbl": "Village Bank"},
	{"id": "shop", "ic": "app_shop", "id_lbl": "Belanja", "en_lbl": "Supply Shop"},
	{"id": "chat", "ic": "app_chat", "id_lbl": "Pesan & Telp", "en_lbl": "Messages"},
	{"id": "calendar", "ic": "app_calendar", "id_lbl": "Kalender", "en_lbl": "Calendar"},
	{"id": "reviews", "ic": "app_reviews", "id_lbl": "Ulasan", "en_lbl": "Reviews"},
	{"id": "leaderboard", "ic": "app_leaderboard", "id_lbl": "Peringkat", "en_lbl": "Leaderboard"},
	{"id": "career", "ic": "app_career", "id_lbl": "Karier", "en_lbl": "Career"},
	{"id": "skills", "ic": "app_skills", "id_lbl": "Keahlian", "en_lbl": "Skills"},
	{"id": "wardrobe", "ic": "app_wardrobe", "id_lbl": "Lemari", "en_lbl": "Wardrobe"},
	{"id": "room", "ic": "app_room", "id_lbl": "Kamar", "en_lbl": "Room"},
	{"id": "debt", "ic": "app_debt", "id_lbl": "Buku Kasbon", "en_lbl": "Debt Book"},
	{"id": "log", "ic": "app_log", "id_lbl": "Catatan Harian", "en_lbl": "Daily Log"},
	{"id": "dreams", "ic": "app_dreams", "id_lbl": "Impian ART", "en_lbl": "Dreams"},
	{"id": "business", "ic": "app_business", "id_lbl": "Usaha", "en_lbl": "Business"},
	{"id": "story", "ic": "app_story", "id_lbl": "Buku Cerita", "en_lbl": "Story Book"},
	{"id": "letters", "ic": "app_letters", "id_lbl": "Surat Kampung", "en_lbl": "Letters Home"},
	{"id": "missions", "ic": "app_missions", "id_lbl": "Misi Harian", "en_lbl": "Missions"},
	{"id": "achievements", "ic": "app_achievements", "id_lbl": "Prestasi", "en_lbl": "Achievements"},
	{"id": "profile", "ic": "app_profile", "id_lbl": "Profil", "en_lbl": "Profile"},
	{"id": "map", "ic": "app_map", "id_lbl": "Peta", "en_lbl": "Map"},
	{"id": "guide", "ic": "app_guide", "id_lbl": "Panduan", "en_lbl": "Guide"},
	{"id": "settings", "ic": "app_settings", "id_lbl": "Atur", "en_lbl": "Settings"},
]

@onready var stage_root: Node3D = $StageRoot
@onready var hotspots_root: Node3D = $Hotspots
@onready var player: PlayerControllerScene = $Player
@onready var cam: Camera3D = $Camera3D
@onready var sfx: AudioStreamPlayer = $SfxPlayer
@onready var hud: CanvasLayer = $HUD
@onready var world_env: WorldEnvironment = $WorldEnvironment
@onready var sun_light: DirectionalLight3D = $SunLight
@onready var bounce_light: DirectionalLight3D = $GroundBounceLight

var _save: Dictionary = {}
var _shift: Dictionary = {}
var _call_state: Dictionary = {}
var _world_mode := "home"
var _in_shift := false
var _street_cfg: Dictionary = {}
var _street_npcs_data: Array = []
var _shift_npcs_data: Array = []
var _chatted_shift_npcs: Dictionary = {}
var _portal_nodes: Array = []
var _traffic_root: Node3D
var _traffic_items: Array = []
var _traffic_nodes: Array = []
var _fan_blades: Array = []
var _rain_particles: CPUParticles3D
var _cur_phase := "pagi"
var _cur_weather := "cerah"
var _reset_confirm := false
var _muted := false
var _active_chore_id := ""
var _chore_progress := 0.0
var _chore_duration := 3.5
var _chore_boosts_used := 0
var _chore_boost_cd := 0.0
var _pending_auto_chore_id := ""
var _float_popups: Array = []
var _footstep_cd := 0.0
var _call_cooldown := 14.0
var _shift_elapsed_s := 0.0
var _phone_open := false

var _wav_coin: AudioStream
var _wav_ring: AudioStream
var _wav_sweep: AudioStream
var _wav_fanfare: AudioStream
var _wav_buzz: AudioStream
var _wav_bgm: AudioStream
var _wav_rain: AudioStream
var _wav_click: AudioStream
var _wav_door: AudioStream
var _wav_chore_tick: AudioStream
var _wav_step: AudioStream
var _wav_prayer: AudioStream
var _wav_sleep: AudioStream
var _wav_dish: AudioStream
var _wav_sizzle: AudioStream
var _wav_cloth: AudioStream
var _wav_thunder: AudioStream
var _wav_step_wet: AudioStream
var _wav_rooster: AudioStream
var _wav_cat: AudioStream
var _cat_ambient_timer: float = 45.0
var _small_talk_cd := 7.0
var _small_talk_serial := 0
var _small_talk_last: Dictionary = {}
var _jemuran_state: Dictionary = {}
var _jemuran_triggered_shift := false
var _jemuran_node: Node3D = null
var _shift_clue: Dictionary = {}
var _clue_node: Node3D = null
var _dilemma_triggered_shift := false
var _photo_mode := false
var _btn_photo: Button
var _btn_photo_exit: Button
var _music: Variant
var _bgm_player: AudioStreamPlayer
var _rain_player: AudioStreamPlayer
var _ambience_player: AudioStreamPlayer
var _layer_player: AudioStreamPlayer
var _foley_player: AudioStreamPlayer
var _voice_player: AudioStreamPlayer
var _step_player: AudioStreamPlayer
var _music_streams: Dictionary = {}
var _ambience_streams: Dictionary = {}
var _foley_cache: Dictionary = {}
var _voice_cache: Dictionary = {}
var _foley_cycle := 0
var _ambient_foley_timer := 11.0
var _last_voice_ms := 0
var _audio_unlocked := false
var _pending_story_tier := ""
var _pending_level_unlocks: Array = []
var _shift_event: Dictionary = {}
var _clock_accum := 0.0
var _late_night_warned_day := 0
var _cam_punch := 0.0
var _home_idle_seconds := 0.0
var _home_hero_blend := 0.0
var _conversation_camera_npc: Variant = null
var _conversation_camera_until_msec := 0
var _conversation_camera_blend := 0.0
var _conversation_cam_pos := Vector3.ZERO
var _conversation_cam_look := Vector3.ZERO
var _conversation_cam_fov := CONVERSATION_CAM_FOV
var _last_prayer_id := ""
var _is_sleeping := false
var _tasks_collapsed := false
var _btn_tasks_toggle: Button
var _stage_mat_cache: Dictionary = {}
var _actor_mat_cache: Dictionary = {}
var _outline_mat: ShaderMaterial = null

# HUD nodes
var _lbl_balance: Label
var _lbl_level_badge: Label
var _lbl_meta: Label
var _lbl_day_sub: Label
var _lbl_energy: Label
var _bar_energy: ProgressBar
var _lbl_mood: Label
var _bar_mood: ProgressBar
var _lbl_trust: Label
var _lbl_tasks_hdr: Label
var _lbl_shift_event: Label
var _tasks_list: VBoxContainer
var _tasks_card: PanelContainer
var _btn_map: Button
var _btn_settings: Button
var _btn_action: Button
var _btn_shift: Button
var _btn_phone: Button
var _lbl_phone_badge: Label
var _phone_popup: PanelContainer
var _btn_game: Button
var _btn_call_bf: Button
var _btn_phone_answer: Button
var _btn_career: Button
var _btn_ward: Button
var _btn_kos: Button
var _tl_card: Control
var _tr_vbox: VBoxContainer
var _tr_row1: HBoxContainer
var _tr_row2: HBoxContainer
var _tc_center: CenterContainer
var _street_ticker_panel: PanelContainer
var _street_ticker_lbl: Label
var _puddle_nodes: Array[MeshInstance3D] = []
var _wet_ground_timer: float = 0.0
var _br_vbox: VBoxContainer
var _stars_row: HBoxContainer
var _safe_margins: Dictionary = {"left": 0.0, "top": 0.0, "right": 0.0, "bottom": 0.0}
var _last_prompt_key := ""
var _input_mode := "keyboard"
var _last_dock_action_key := ""
var _dlg_hbox: HBoxContainer
var _ob_card: PanelContainer
var _title_card: PanelContainer
var _title_br_info: VBoxContainer
var _title_was_active_before_modal := false
var _dock_labels: Dictionary = {}
var _dock_icons: Dictionary = {}
var _dock_badges: Dictionary = {}
var _spotlight_target_ctrl: Control
var _active_slot := 1
var _live_ops: ArtLiveOpsClient
var _live_msg_label: Label
var _live_url_edit: LineEdit
var _live_email_edit: LineEdit
var _live_name_edit: LineEdit
var _live_password_edit: LineEdit
var _live_delete_password: LineEdit
var _live_flush_busy := false
var _confirm_delete_slot := 0
var _title_wrap: Control
var _title_scrim: TextureRect
var _title_brand: TextureRect
var _title_hero_light: OmniLight3D
var _title_camera_t := 0.0
var _title_entrance_played := false
var _brand_font: Font
var _title_btn_continue: Button
var _title_btn_new: Button
var _title_btn_slots: Button
var _title_btn_settings: Button
var _title_btn_news: Button
var _capture_title := false
var _capture_phone := false
var _capture_dialogue := false
var _dialogue_bar: PanelContainer
var _dlg_portrait_wrap: Control
var _dlg_portrait: TextureRect
var _dlg_phone_badge: Label
var _dlg_speaker: Label
var _dlg_body: Label
var _dlg_next: Label
var _dlg_queue: Array = []
var _dlg_on_done: Callable
var _spotlight_wrap: Control
var _spotlight_ring: Panel
var _spotlight_hand: Control
var _spotlight_hand_base_pos := Vector2.ZERO
var _spotlight_card: PanelContainer
var _spotlight_title: Label
var _spotlight_body: Label
var _spotlight_btn_ok: Button
var _spotlight_btn_skip: Button
var _spotlight_t := 0.0
var _phone_os_wrap: Control
var _phone_os_bezel: PanelContainer
var _phone_os_bal: Label
var _phone_os_clock: Label
var _phone_os_body: VBoxContainer
var _phone_os_app := "home"
var _phone_skills_tab := "skills"
var _phone_chat_tab := "group"
var _phone_os_nav_back: Button
var _phone_os_nav_close: Button
var _ob_col_btns: Array = []
var _courier_toast: PanelContainer
var _courier_lbl: Label
var _courier_bar: ProgressBar
var _courier_claim_btn: Button
var _ob_season_lbl: Label
var _ob_subtitle: Label
var _ob_name_lbl: Label
var _ob_daster_lbl: Label
var _ob_portrait_light: OmniLight3D
var _ob_btn_back: Button
var _npcs_root: Node3D
var _onboarding_wrap: Control
var _ob_title: Label
var _ob_story: Label
var _ob_skin_lbl: Label
var _ob_name_edit: LineEdit
var _ob_btn_cepol: Button
var _ob_btn_hijab: Button
var _ob_btn_start: Button
var _ob_btn_lang: Button
var _ob_skin_btns: Array = []
var _ob_style := "cepol"
var _ob_skin := "#CA8E5E"
var _ob_color := "#4E7D63"
var _call_banner: PanelContainer
var _call_portrait: TextureRect
var _lbl_call_title: Label
var _bar_call: ProgressBar
var _btn_answer: Button
var _chore_bar_wrap: PanelContainer
var _lbl_chore_prog: Label
var _bar_chore: ProgressBar
var _toast_lbl: Label
var _toast_portrait: TextureRect
var _toast_panel: PanelContainer
var _toast_timer := 0.0
var _tutorial_panel: PanelContainer
var _lbl_tutorial: Label
var _btn_tutorial_skip: Button
var _world_prompt: Button
var _modal_backdrop: ColorRect
var _modal_card: PanelContainer
var _modal_scroll: ScrollContainer
var _modal_title: Label
var _modal_list: VBoxContainer
var _btn_modal_close: Button
var _posyandu_feedback: Dictionary = {}
var _system_accessibility: Dictionary = {"screen_reader": false, "reduce_motion": false, "reduce_transparency": false, "increase_contrast": false}
var _narrator_last_text := ""
var _narrator_last_msec := 0
var _joy_base: Panel
var _joy_knob: Panel
var _joy_touch_idx := -1
var _joy_active := false
var _practice_backdrop: ColorRect
var _practice_card: PanelContainer
var _practice_header: PanelContainer
var _practice_kicker: Label
var _practice_badge: TextureRect
var _practice_side: PanelContainer
var _practice_side_kicker: Label
var _practice_side_skill: Label
var _practice_side_level: Label
var _practice_side_bar: ProgressBar
var _practice_side_next: Label
var _practice_progress: ProgressBar
var _practice_progress_label: Label
var _practice_side_hint: Label
var _practice_title: Label
var _practice_subtitle: Label
var _practice_meta: HFlowContainer
var _practice_scroll: ScrollContainer
var _practice_stage: VBoxContainer
var _practice_feedback: Label
var _practice_active := false
var _practice_activity_id := ""
var _practice_activity: Dictionary = {}
var _practice_mechanic := ""
var _practice_match_board: Control
var _practice_dust_board: Control
var _practice_fold_board: Control
var _practice_stain_board: Control
var _practice_spice_board: Control
var _practice_count_board: Control
var _practice_scene_board: Control
var _emote_wheel: Control
var _btn_emote: Button
var _emote_open := false
var _emote_was_movement_locked := false
var _practice_round_index := 0
var _practice_round_count := 0
var _practice_state: Dictionary = {}
var _practice_buttons: Array = []
var _practice_bar: Variant
var _practice_bar_label: Label
var _practice_from_phone := false
var _practice_close_btn: Button

var _capture_path := ""
var _capture_shift := false
var _capture_street := false
var _capture_rain := false
var _capture_onboarding := false
var _capture_tier := ""
var _skip_onboarding := false
var _smoke_mode := false
var _frame_cnt := 0
var _captured := false

func _ready() -> void:
	PadInput.ensure_native_actions()
	_refresh_system_accessibility()
	var focus_vp := get_viewport()
	if focus_vp != null and not focus_vp.gui_focus_changed.is_connected(_on_gui_focus_changed):
		focus_vp.gui_focus_changed.connect(_on_gui_focus_changed)
	_input_mode = "keyboard" if _show_keyboard_hints() else "touch"
	_npcs_root = Node3D.new()
	_npcs_root.name = "NPCs"
	add_child(_npcs_root)

	_traffic_root = Node3D.new()
	_traffic_root.name = "StreetTraffic"
	add_child(_traffic_root)

	_build_rain_particles()

	_wav_coin = AudioBank.legacy_stream("_wav_coin")
	_wav_ring = AudioBank.legacy_stream("_wav_ring")
	_wav_sweep = AudioBank.legacy_stream("_wav_sweep")
	_wav_fanfare = AudioBank.legacy_stream("_wav_fanfare")
	_wav_buzz = AudioBank.legacy_stream("_wav_buzz")
	_music = AdaptiveMusic.new()
	_music.name = "AdaptiveMusic"
	add_child(_music)
	_music_streams = _music.get_base_streams()
	_wav_bgm = _music_streams.get("cozy", null)
	_ambience_streams = {}
	for raw_amb_id in AudioSynth.get_ambience_ids():
		var amb_id := String(raw_amb_id)
		_ambience_streams[amb_id] = AudioBank.ambience_loop(amb_id)
	_wav_rain = _ambience_streams.get("rain", null)
	_wav_click = AudioBank.legacy_stream("_wav_click")
	_wav_door = AudioBank.legacy_stream("_wav_door")
	_wav_chore_tick = AudioBank.legacy_stream("_wav_chore_tick")
	_wav_step = AudioBank.legacy_stream("_wav_step")
	_wav_prayer = AudioBank.legacy_stream("_wav_prayer")
	_wav_sleep = AudioBank.legacy_stream("_wav_sleep")
	_wav_dish = AudioBank.legacy_stream("_wav_dish")
	_wav_sizzle = AudioBank.legacy_stream("_wav_sizzle")
	_wav_cloth = AudioBank.legacy_stream("_wav_cloth")
	_wav_thunder = AudioBank.legacy_stream("_wav_thunder")
	_wav_step_wet = AudioBank.legacy_stream("_wav_step_wet")
	_wav_rooster = AudioBank.legacy_stream("_wav_rooster")
	_wav_cat = AudioBank.legacy_stream("_wav_cat")

	_bgm_player = _music.get_active_player()

	_rain_player = AudioStreamPlayer.new()
	_rain_player.name = "RainPlayer"
	_rain_player.stream = _wav_rain
	_rain_player.volume_db = -22.0
	add_child(_rain_player)

	_ambience_player = AudioStreamPlayer.new()
	_ambience_player.name = "AmbiencePlayer"
	_ambience_player.volume_db = -27.0
	add_child(_ambience_player)

	_layer_player = AudioStreamPlayer.new()
	_layer_player.name = "AmbienceLayerPlayer"
	_layer_player.volume_db = -31.0
	add_child(_layer_player)

	_foley_player = AudioStreamPlayer.new()
	_foley_player.name = "FoleyPlayer"
	_foley_player.volume_db = -9.0
	add_child(_foley_player)

	_voice_player = AudioStreamPlayer.new()
	_voice_player.name = "VoiceBarkPlayer"
	_voice_player.volume_db = -16.0
	add_child(_voice_player)

	_step_player = AudioStreamPlayer.new()
	_step_player.name = "StepPlayer"
	_step_player.stream = _wav_step
	_step_player.volume_db = -14.0
	add_child(_step_player)
	if OS.is_debug_build():
		print("[ART audio] backend=%s imported_bank_assets=%d" % [AudioBank.backend_name(), AudioBank.imported_asset_paths().size()])

	if player != null and not player.arrived_at_target.is_connected(_on_player_arrived):
		player.arrived_at_target.connect(_on_player_arrived)

	for arg in OS.get_cmdline_user_args():
		if arg == "--smoke-test":
			_smoke_mode = true
		elif arg == "--skip-onboarding":
			_skip_onboarding = true
		elif arg.begins_with("--capture="):
			_capture_path = arg.substr("--capture=".length())
		elif arg.begins_with("--capture-shift="):
			_capture_path = arg.substr("--capture-shift=".length())
			_capture_shift = true
		elif arg.begins_with("--capture-street="):
			_capture_path = arg.substr("--capture-street=".length())
			_capture_street = true
		elif arg == "--capture-rain":
			_capture_rain = true
		elif arg.begins_with("--capture-onboarding="):
			_capture_path = arg.substr("--capture-onboarding=".length())
			_capture_onboarding = true
		elif arg.begins_with("--capture-title="):
			_capture_path = arg.substr("--capture-title=".length())
			_capture_title = true
		elif arg.begins_with("--capture-phone="):
			_capture_path = arg.substr("--capture-phone=".length())
			_capture_phone = true
		elif arg.begins_with("--capture-dialogue="):
			_capture_path = arg.substr("--capture-dialogue=".length())
			_capture_dialogue = true
		elif arg.begins_with("--capture-tier="):
			_capture_tier = arg.substr("--capture-tier=".length())

	_save = SaveStore.load_from_slot(_active_slot)
	var today_s := _today_date_str()
	_save = Retention.sync_daily_login(_save, today_s)["save"]
	_save = Retention.evaluate_badges(_save)["save"]
	_muted = bool(_save.get("muted", false))
	_build_hud()
	_live_ops = LiveOpsClient.new()
	_live_ops.name = "LiveOpsClient"
	add_child(_live_ops)
	_apply_mobile_safe_area()
	get_viewport().size_changed.connect(_on_viewport_size_changed)
	Settings.apply_graphics_quality(sun_light, world_env.environment if world_env != null else null, String(_save.get("gfx_quality", "high")))
	_apply_ui_scale()

	if _smoke_mode:
		_run_headless_smoke_test()
		return

	if _capture_shift:
		_save["onboarding_done"] = true
		_save["guide_seen"] = true
		_save["tutorial_step"] = 4
		if _capture_tier != "":
			_save["xp"] = 2000
			_save = Progression.select_job_tier(_save, _capture_tier)["save"]
			if _capture_tier == "cluster_elite":
				_save = Progression.equip_outfit(_save, "housekeeper_elite", "#1E3442")["save"]
		_sync_player_outfit()
		_start_shift()
		_call_state = MajikanCall.start_call(_call_state, _t("Tolong bantu cek pintu depan!", "Please check the front gate!"))
		_refresh_hud()
		return

	if _capture_street:
		_save["onboarding_done"] = true
		_save["guide_seen"] = true
		_save["tutorial_step"] = 4
		if _capture_rain:
			_save["day"] = 3
			_save["weather_fx"] = true
		if _capture_tier != "":
			_save["xp"] = 2000
			_save = Progression.select_job_tier(_save, _capture_tier)["save"]
		_sync_player_outfit()
		_enter_street_mode()
		_refresh_hud()
		return

	_enter_home_mode()
	_sync_player_outfit()
	if _capture_title:
		_open_title_screen()
	elif _capture_phone:
		_save["onboarding_done"] = true
		_save["guide_seen"] = true
		_save["tutorial_step"] = 4
		_open_phone_os("home")
	elif _capture_dialogue:
		_save["onboarding_done"] = true
		_save["guide_seen"] = false
		_save["tutorial_step"] = 4
		_start_intro_cutscene()
	elif _capture_onboarding:
		_open_onboarding()
	elif _capture_path != "":
		_save["onboarding_done"] = true
		_save["guide_seen"] = true
		_save["tutorial_step"] = 4
		_sync_player_outfit()
	else:
		_open_title_screen()
	_on_viewport_size_changed()
	_refresh_hud()

func _loc() -> String:
	return String(_save.get("locale", "id"))

func _today_date_str() -> String:
	return Time.get_date_string_from_system()

func _notification(what: int) -> void:
	if what == NOTIFICATION_WM_GO_BACK_REQUEST:
		if _phone_os_wrap != null and _phone_os_wrap.visible:
			_phone_os_wrap.visible = false
			_refresh_hud()
		elif _modal_backdrop != null and _modal_backdrop.visible and (_btn_modal_close == null or _btn_modal_close.visible):
			_modal_backdrop.visible = false
			_refresh_tutorial_banner()
		elif _dialogue_bar != null and _dialogue_bar.visible:
			_advance_dialogue()
		elif _onboarding_wrap == null or not _onboarding_wrap.visible:
			if _title_wrap == null or not _title_wrap.visible:
				_open_settings_modal()

func _apply_mobile_safe_area() -> void:
	var vp := get_viewport().get_visible_rect().size
	if vp.x <= 1.0 or vp.y <= 1.0:
		vp = Vector2(1280.0, 720.0)
	if not _smoke_mode and DisplayServer.get_name() != "headless":
		var safe := DisplayServer.get_display_safe_area()
		var win := Vector2(DisplayServer.window_get_size())
		_safe_margins = Atmosphere.compute_hud_safe_margins(Rect2(safe), win, vp)
	else:
		_safe_margins = {"left": 0.0, "top": 0.0, "right": 0.0, "bottom": 0.0}
	var pad_l := float(_safe_margins.get("left", 0.0))
	var pad_t := float(_safe_margins.get("top", 0.0))
	var pad_r := float(_safe_margins.get("right", 0.0))
	var pad_b := float(_safe_margins.get("bottom", 0.0))
	if _tl_card != null:
		_tl_card.position = Vector2(14.0 + pad_l, 10.0 + pad_t)
	if _tr_vbox != null:
		_tr_vbox.offset_right = -16.0 - pad_r
		_tr_vbox.offset_top = 10.0 + pad_t
		var is_port_hud := vp.x < vp.y
		if _tr_row1 != null and _tr_row2 != null and _btn_map != null and _btn_photo != null and _btn_settings != null and _btn_emote != null:
			var target_parent: Node = _tr_row2 if is_port_hud else _tr_row1
			for hb in [_btn_map, _btn_photo, _btn_emote, _btn_settings]:
				if hb.get_parent() != target_parent:
					if hb.get_parent() != null:
						hb.get_parent().remove_child(hb)
					target_parent.add_child(hb)
			_tr_row2.visible = is_port_hud
	if _br_vbox != null:
		_br_vbox.offset_right = -14.0 - pad_r
		_br_vbox.offset_bottom = -12.0 - pad_b
	if _joy_base != null:
		_joy_base.offset_left = 16.0 + pad_l
		_joy_base.offset_right = 114.0 + pad_l
		_joy_base.offset_bottom = -14.0 - pad_b
		_joy_base.offset_top = -112.0 - pad_b
	if _tc_center != null:
		if vp.x < vp.y:
			# Mobile Portrait: stack cleanly below top status card to eliminate horizontal collisions
			_tc_center.offset_left = 16.0 + pad_l
			_tc_center.offset_right = -16.0 - pad_r
			_tc_center.offset_top = 102.0 + pad_t
		else:
			# Desktop / Landscape: center between left card and right buttons
			var tl_w := maxf(290.0, _tl_card.size.x if _tl_card != null else 290.0)
			var tr_w := maxf(430.0, _tr_vbox.size.x if _tr_vbox != null else 396.0)
			var tc_b := Atmosphere.compute_top_center_bounds(vp.x, tl_w, tr_w, pad_l, pad_r)
			_tc_center.offset_left = float(tc_b["offset_left"])
			_tc_center.offset_right = float(tc_b["offset_right"])
			_tc_center.offset_top = 10.0 + pad_t
	if _dialogue_bar != null:
		var dlg_w := minf(1080.0, maxf(320.0, vp.x - pad_l - pad_r - 24.0))
		_dialogue_bar.offset_left = -dlg_w * 0.5
		_dialogue_bar.offset_right = dlg_w * 0.5
		_dialogue_bar.offset_bottom = -pad_b
		_dialogue_bar.offset_top = -132.0 - pad_b
	if _title_card != null:
		if vp.x < vp.y:
			# Mobile Portrait: center bottom with wide responsive margins
			_title_card.set_anchors_preset(Control.PRESET_BOTTOM_WIDE)
			_title_card.grow_horizontal = Control.GROW_DIRECTION_BOTH
			_title_card.grow_vertical = Control.GROW_DIRECTION_BEGIN
			_title_card.offset_left = 16.0 + pad_l
			_title_card.offset_right = -16.0 - pad_r
			_title_card.offset_bottom = -16.0 - pad_b

			if _title_br_info != null:
				_title_br_info.set_anchors_preset(Control.PRESET_TOP_RIGHT)
				_title_br_info.grow_horizontal = Control.GROW_DIRECTION_BEGIN
				_title_br_info.grow_vertical = Control.GROW_DIRECTION_END
				_title_br_info.offset_right = -16.0 - pad_r
				_title_br_info.offset_top = 16.0 + pad_t
				_title_br_info.offset_bottom = 0.0
		else:
			# Desktop / Landscape: bottom-left card, bottom-right version pill
			_title_card.set_anchors_preset(Control.PRESET_BOTTOM_LEFT)
			_title_card.grow_horizontal = Control.GROW_DIRECTION_END
			_title_card.grow_vertical = Control.GROW_DIRECTION_BEGIN
			_title_card.offset_left = 24.0 + pad_l
			_title_card.offset_right = 0.0
			_title_card.offset_bottom = -20.0 - pad_b

			if _title_br_info != null:
				_title_br_info.set_anchors_preset(Control.PRESET_BOTTOM_RIGHT)
				_title_br_info.grow_horizontal = Control.GROW_DIRECTION_BEGIN
				_title_br_info.grow_vertical = Control.GROW_DIRECTION_BEGIN
				_title_br_info.offset_right = -24.0 - pad_r
			_title_br_info.offset_top = 0.0
			_title_br_info.offset_bottom = -20.0 - pad_b
	if _title_brand != null:
		_title_brand.set_anchors_preset(Control.PRESET_TOP_LEFT)
		if vp.x < vp.y:
			_title_brand.offset_left = 16.0 + pad_l
			_title_brand.offset_top = 16.0 + pad_t
			_title_brand.offset_right = 216.0 + pad_l
			_title_brand.offset_bottom = 157.0 + pad_t
		else:
			_title_brand.offset_left = 24.0 + pad_l
			_title_brand.offset_top = 26.0 + pad_t
			_title_brand.offset_right = 354.0 + pad_l
			_title_brand.offset_bottom = 258.0 + pad_t
	if _ob_card != null:
		if vp.x < vp.y:
			_ob_card.set_anchors_preset(Control.PRESET_BOTTOM_WIDE)
			_ob_card.grow_horizontal = Control.GROW_DIRECTION_BOTH
			_ob_card.grow_vertical = Control.GROW_DIRECTION_BEGIN
			_ob_card.offset_left = 14.0 + pad_l
			_ob_card.offset_right = -14.0 - pad_r
			_ob_card.offset_bottom = -14.0 - pad_b
			_ob_card.offset_top = -minf(560.0, vp.y * 0.56) - pad_b
		else:
			_ob_card.set_anchors_preset(Control.PRESET_CENTER_RIGHT)
			_ob_card.grow_horizontal = Control.GROW_DIRECTION_BEGIN
			_ob_card.grow_vertical = Control.GROW_DIRECTION_BOTH
			_ob_card.offset_right = -28.0 - pad_r
			_ob_card.offset_left = -504.0 - pad_r
			_ob_card.offset_top = -278.0
			_ob_card.offset_bottom = 278.0

func _set_control_focus_recursive(node: Node, enabled: bool) -> void:
	if node is Control:
		var c := node as Control
		if not enabled:
			if not c.has_meta("_saved_focus_mode"):
				c.set_meta("_saved_focus_mode", c.focus_mode)
			c.focus_mode = Control.FOCUS_NONE
		elif c.has_meta("_saved_focus_mode"):
			c.focus_mode = int(c.get_meta("_saved_focus_mode"))
	for ch in node.get_children():
		_set_control_focus_recursive(ch, enabled)

func _set_hud_focus_enabled(enabled: bool) -> void:
	for ctrl in [_tl_card, _tr_vbox, _br_vbox]:
		if ctrl != null:
			_set_control_focus_recursive(ctrl, enabled)

func _t(id_str: String, en_str: String) -> String:
	return en_str if _loc() == "en" else id_str

func _play_sfx(wav: AudioStream) -> void:
	if _muted or _smoke_mode or not _audio_unlocked or wav == null or sfx == null:
		return
	sfx.stream = wav
	sfx.play()

func _play_foley(cue_id: String, db_level: float = -9.0) -> void:
	if _muted or _smoke_mode or not _audio_unlocked or _foley_player == null:
		return
	if not _foley_cache.has(cue_id):
		_foley_cache[cue_id] = AudioBank.foley(cue_id)
	var stream := _foley_cache.get(cue_id, null) as AudioStream
	if stream == null:
		return
	_foley_player.stream = stream
	_foley_player.volume_db = db_level
	_foley_player.play()

func _play_voice_bark(speaker_id: String, mood: String = "neutral") -> void:
	if _muted or _smoke_mode or not _audio_unlocked or _voice_player == null or speaker_id.is_empty() or speaker_id == "player":
		return
	if _voice_player.playing:
		return
	var now_ms := Time.get_ticks_msec()
	if now_ms - _last_voice_ms < 180:
		return
	if not AudioCatalog.VOICE_PROFILES.has(speaker_id):
		return
	var mood_key := mood if mood in AudioCatalog.VOICE_MOODS else "neutral"
	var cache_key := speaker_id + "|" + mood_key
	if not _voice_cache.has(cache_key):
		_voice_cache[cache_key] = AudioBank.voice_bark(speaker_id, mood_key)
	var stream := _voice_cache.get(cache_key, null) as AudioStream
	if stream == null:
		return
	_last_voice_ms = now_ms
	_voice_player.stream = stream
	_voice_player.play()

func _get_player_portrait_tex(mood: String = "neutral") -> Texture2D:
	return Portraits.get_player_portrait(
		String(_save.get("skin_hex", "#CA8E5E")),
		String(_save.get("outfit_color_hex", "#4E7D63")),
		String(_save.get("starter_style", "cepol")),
		mood
	)

func _show_toast(msg: String, speaker_id: String = "", mood: String = "happy") -> void:
	if _photo_mode or _toast_lbl == null or _toast_panel == null:
		return
	if _call_banner != null and _call_banner.visible:
		_toast_panel.visible = false
		return
	_toast_lbl.text = msg
	if _toast_portrait != null:
		if speaker_id == "player":
			_toast_portrait.texture = _get_player_portrait_tex(mood)
			_toast_portrait.visible = true
		elif speaker_id != "":
			_toast_portrait.texture = Portraits.get_portrait(speaker_id, mood)
			_toast_portrait.visible = true
		else:
			_toast_portrait.visible = false
	_toast_panel.visible = true
	_toast_timer = 3.2
	_toast_lbl.accessibility_name = msg
	_speak_ui(msg)
	_play_voice_bark(speaker_id, mood)

func _spawn_float_popup(world_pos: Vector3, text: String, col: Color = Color(0.98, 0.84, 0.28)) -> void:
	if hud == null or cam == null or _smoke_mode:
		return
	var lbl := Label.new()
	lbl.text = text
	lbl.add_theme_font_size_override("font_size", UiScale.TYPE_LABEL)
	lbl.add_theme_color_override("font_color", col)
	lbl.add_theme_color_override("font_outline_color", Color(0.06, 0.08, 0.10))
	lbl.add_theme_constant_override("outline_size", 4)
	lbl.mouse_filter = Control.MOUSE_FILTER_IGNORE
	hud.add_child(lbl)
	var scr := cam.unproject_position(world_pos)
	lbl.position = scr - Vector2(60, 12)
	_float_popups.append({"node": lbl, "elapsed": 0.0, "dur": 1.35, "start_y": lbl.position.y})

func _spawn_speech_bubble(world_pos: Vector3, text: String, seconds: float = 3.2) -> void:
	if hud == null or cam == null or _smoke_mode or text == "":
		return
	var panel := PanelContainer.new()
	panel.mouse_filter = Control.MOUSE_FILTER_IGNORE
	panel.add_theme_stylebox_override("panel", _make_box(Color(1.0, 0.973, 0.933, 0.96), Color(0.72, 0.52, 0.24, 0.92), UiScale.RADIUS_MD, UiScale.SPACE_3, UiScale.SPACE_2))
	var bubble_label := Label.new()
	bubble_label.text = text
	bubble_label.autowrap_mode = TextServer.AUTOWRAP_WORD_SMART
	bubble_label.custom_minimum_size = Vector2(220.0, 0.0)
	bubble_label.size_flags_horizontal = Control.SIZE_EXPAND_FILL
	bubble_label.add_theme_font_size_override("font_size", UiScale.TYPE_BODY)
	bubble_label.add_theme_color_override("font_color", Color(0.176, 0.129, 0.094))
	panel.add_child(bubble_label)
	hud.add_child(panel)
	panel.reset_size()
	var bubble_size := panel.get_combined_minimum_size()
	var scr := cam.unproject_position(world_pos)
	var vp := get_viewport().get_visible_rect().size
	panel.position = Vector2(
		clampf(scr.x - bubble_size.x * 0.5, 8.0, maxf(8.0, vp.x - bubble_size.x - 8.0)),
		clampf(scr.y - bubble_size.y - 12.0, 8.0, maxf(8.0, vp.y - bubble_size.y - 8.0))
	)
	_float_popups.append({"node": panel, "elapsed": 0.0, "dur": seconds, "start_y": panel.position.y})

func _burst_chore_sparkles(world_pos: Vector3) -> void:
	if _smoke_mode or hotspots_root == null:
		return
	var p := CPUParticles3D.new()
	p.one_shot = true
	p.explosiveness = 0.92
	p.amount = 18
	p.lifetime = 0.65
	p.position = world_pos + Vector3(0.0, 0.9, 0.0)
	p.direction = Vector3(0.0, 1.0, 0.0)
	p.spread = 65.0
	p.initial_velocity_min = 1.4
	p.initial_velocity_max = 2.8
	p.gravity = Vector3(0.0, -3.5, 0.0)
	var mesh := SphereMesh.new()
	mesh.radius = 0.035
	mesh.height = 0.07
	var mat := StandardMaterial3D.new()
	mat.shading_mode = BaseMaterial3D.SHADING_MODE_UNSHADED
	mat.albedo_color = Color(1.0, 0.86, 0.30)
	mesh.material = mat
	p.mesh = mesh
	hotspots_root.add_child(p)
	p.emitting = true

func _build_rain_particles() -> void:
	_rain_particles = CPUParticles3D.new()
	_rain_particles.name = "RainParticles"
	_rain_particles.amount = 85
	_rain_particles.lifetime = 0.75
	_rain_particles.emission_shape = CPUParticles3D.EMISSION_SHAPE_BOX
	_rain_particles.emission_box_extents = Vector3(6.5, 0.2, 4.5)
	_rain_particles.position = Vector3(0.0, 4.8, 0.5)
	_rain_particles.direction = Vector3(-0.1, -1.0, 0.0)
	_rain_particles.spread = 4.0
	_rain_particles.initial_velocity_min = 6.5
	_rain_particles.initial_velocity_max = 8.5
	_rain_particles.emitting = false
	var drop := BoxMesh.new()
	drop.size = Vector3(0.010, 0.36, 0.010)
	var dmat := StandardMaterial3D.new()
	dmat.albedo_color = Color(0.84, 0.92, 1.0, 0.50)
	dmat.transparency = BaseMaterial3D.TRANSPARENCY_ALPHA
	dmat.shading_mode = BaseMaterial3D.SHADING_MODE_UNSHADED
	drop.material = dmat
	_rain_particles.amount = 180
	_rain_particles.lifetime = 0.65
	_rain_particles.mesh = drop
	add_child(_rain_particles)

func _unlock_audio() -> void:
	if _audio_unlocked:
		return
	_audio_unlocked = true
	_sync_ambient_audio()

func _sync_ambient_audio() -> void:
	if _smoke_mode or _muted or not _audio_unlocked:
		for p_player in [_bgm_player, _ambience_player, _layer_player, _rain_player, _foley_player, _voice_player]:
			if p_player != null and (p_player as AudioStreamPlayer).playing:
				(p_player as AudioStreamPlayer).stop()
		if _music != null:
			_music.set_enabled(false)
		return
	var want_bgm := bool(_save.get("bgm_enabled", true))
	if _music != null:
		if want_bgm:
			_music.set_theme(_pick_music_theme_id())
		_music.set_enabled(want_bgm)
		if want_bgm:
			_music.set_theme(_pick_music_theme_id())
		_bgm_player = _music.get_active_player()
	var ambience_ids := _pick_ambience_ids()
	_sync_loop_player(_ambience_player, _ambience_streams.get(String(ambience_ids.get("base", "")), null), not String(ambience_ids.get("base", "")).is_empty())
	_sync_loop_player(_layer_player, _ambience_streams.get(String(ambience_ids.get("layer", "")), null), not String(ambience_ids.get("layer", "")).is_empty())
	var want_rain := ((_world_mode == "street" or _world_mode == "market" or _world_mode == "garden") and _cur_weather == "hujan")
	_sync_loop_player(_rain_player, _wav_rain, want_rain)

func _sync_loop_player(player: AudioStreamPlayer, stream: AudioStream, want: bool) -> void:
	if player == null:
		return
	if not want or stream == null:
		if player.playing:
			player.stop()
		return
	var was_playing := player.playing
	if player.stream != stream:
		player.stream = stream
		if was_playing:
			player.play()
	elif not was_playing:
		player.play()

func _pick_music_theme_id() -> String:
	var title_active := (_title_wrap != null and _title_wrap.visible) or (_onboarding_wrap != null and _onboarding_wrap.visible)
	var theme_id := "cozy"
	if title_active:
		theme_id = "title"
	elif _in_shift or _world_mode == "shift":
		theme_id = "work"
	elif _cur_phase == "malam":
		theme_id = "night"
	elif _world_mode == "market" or _world_mode == "garden":
		theme_id = "morning" if _cur_phase == "pagi" else "street"
	elif _world_mode == "street":
		theme_id = "street"
	elif _cur_phase == "pagi":
		theme_id = "morning"
	return theme_id

func _update_adaptive_music(ui_cover: bool) -> void:
	if _music == null or not _audio_unlocked or _smoke_mode or _muted:
		return
	var bgm_on := bool(_save.get("bgm_enabled", true))
	_music.set_enabled(bgm_on)
	if not bgm_on:
		return
	_music.set_theme(_pick_music_theme_id())
	var title_active := (_title_wrap != null and _title_wrap.visible) or (_onboarding_wrap != null and _onboarding_wrap.visible)
	var energy := 0.25
	var sparkle := 0.30
	if title_active:
		energy = 0.16
		sparkle = 0.50
	elif _in_shift or _world_mode == "shift":
		energy = 1.0
		sparkle = 0.42
	elif _world_mode == "street" or _world_mode == "market" or _world_mode == "garden":
		energy = 0.72 if _cur_phase != "malam" else 0.48
		sparkle = 0.32 if _cur_weather != "hujan" else 0.24
	elif _world_mode == "home" or _world_mode == "hall" or _world_mode == "warung" or _world_mode == "office" or _world_mode == "posyandu":
		var moving := player != null and player.velocity.length() > 0.15
		energy = 0.42 if moving else 0.24
		sparkle = clampf(0.28 + float(_save.get("mood", 50)) / 140.0, 0.28, 0.92)
	if _photo_mode:
		energy *= 0.55
		sparkle *= 0.75
	if ui_cover or (_dialogue_bar != null and _dialogue_bar.visible) or (_phone_os_wrap != null and _phone_os_wrap.visible):
		energy *= 0.55
		sparkle *= 0.70
	_music.set_mix(energy, sparkle)
	_bgm_player = _music.get_active_player()

func _pick_ambience_ids() -> Dictionary:
	if _title_wrap != null and _title_wrap.visible:
		return {"base": "wind_breeze", "layer": ""}
	if _onboarding_wrap != null and _onboarding_wrap.visible:
		return {"base": "", "layer": "morning_birds"}
	var base_id := "home_room"
	if _world_mode == "shift" or _in_shift:
		base_id = "shift_kitchen"
	elif _world_mode == "street" or _world_mode == "market" or _world_mode == "garden":
		base_id = "street_day"
	var layer_id := "wind_breeze"
	if _cur_weather == "hujan" and (_world_mode == "street" or _world_mode == "market" or _world_mode == "garden"):
		layer_id = "wind_breeze"
	elif _cur_phase == "pagi":
		layer_id = "morning_birds"
	elif _cur_phase == "malam":
		layer_id = "night_crickets"
	elif _cur_phase == "sore":
		layer_id = "evening_cicadas"
	return {"base": base_id, "layer": layer_id}

func _refresh_atmosphere() -> void:
	var day := int(_save.get("day", 1))
	var g_min := int(_save.get("game_minutes", 360))
	_cur_phase = LifeRhythm.get_phase_from_minutes(g_min)
	_cur_weather = Atmosphere.get_weather(day, bool(_save.get("weather_fx", true)))
	var env := world_env.environment if world_env != null else null
	var view_mode := "street" if _world_mode == "market" or _world_mode == "garden" else ("home" if _world_mode == "hall" or _world_mode == "office" or _world_mode == "posyandu" else _world_mode)
	Atmosphere.apply_lighting(sun_light, bounce_light, env, _cur_phase, _cur_weather, view_mode)
	if sun_light != null:
		sun_light.directional_shadow_mode = DirectionalLight3D.SHADOW_ORTHOGONAL
		sun_light.directional_shadow_max_distance = 16.0 if view_mode == "street" else 11.0
		sun_light.shadow_blur = 0.85 if view_mode == "street" else 0.72
	Atmosphere.sync_stage_lights(stage_root, view_mode, _cur_phase)
	if _rain_particles != null:
		_rain_particles.emitting = (view_mode == "street" and _cur_weather == "hujan")
	StreetPatrols.sync_player_umbrella(player, view_mode == "street" and _cur_weather == "hujan")
	_sync_ambient_audio()

func _clear_street_traffic() -> void:
	_traffic_items.clear()
	_traffic_nodes.clear()
	if _traffic_root == null:
		return
	for c in _traffic_root.get_children():
		c.queue_free()

func _spawn_street_traffic(tier_id: String) -> void:
	_clear_street_traffic()
	if _traffic_root == null:
		return
	var cfg_list := StreetTraffic.get_traffic_config(tier_id)
	for item in cfg_list:
		var mpath := String(item.get("model_path", ""))
		if not ResourceLoader.exists(mpath):
			continue
		var ps: PackedScene = load(mpath)
		if ps == null:
			continue
		var v_inst := ps.instantiate() as Node3D
		v_inst.position = Vector3(float(item.get("x", 0.0)), 0.0, float(item.get("z", 2.55)))
		v_inst.rotation.y = 0.0 if int(item.get("dir", 1)) > 0 else PI
		StreetTraffic.apply_livery(v_inst, item.get("livery_color", Color("#1D84B5")))
		_traffic_root.add_child(v_inst)
		_traffic_items.append(item.duplicate(true))
		_traffic_nodes.append(v_inst)

func _ensure_outline() -> ShaderMaterial:
	if _outline_mat == null:
		_outline_mat = SceneVisuals.ensure_detail_outline_material()
	return _outline_mat

func _load_stage_glb(glb_path: String) -> void:
	_fan_blades.clear()
	_stage_mat_cache.clear()
	for c in stage_root.get_children():
		c.queue_free()
	var resolved := glb_path
	if not ResourceLoader.exists(resolved):
		resolved = "res://assets/models/kos_room.glb"
	var packed: PackedScene = load(resolved)
	if packed != null:
		var inst := packed.instantiate()
		stage_root.add_child(inst)
		var stage_base := resolved.get_file().get_basename()
		var lm_path := "res://assets/lightmaps/%s_lightmap.png" % stage_base
		var lm_tex: Texture2D = load(lm_path) as Texture2D if ResourceLoader.exists(lm_path) else null
		SceneVisuals.apply_unified_material_pass(inst, true, false, _ensure_outline(), _stage_mat_cache, lm_tex, true)
		if "kos_room" in resolved:
			Atmosphere.apply_kos_upgrades_visual(inst, _save.get("unlocked_kos_upgrades", []))
			for fb_name in ["FanBlade_0", "FanBlade_1", "FanBlade_2", "FanBlade_3"]:
				var fb := inst.find_child(fb_name, true, false)
				if fb is Node3D:
					_fan_blades.append(fb)

func _sync_player_outfit() -> void:
	var oid := String(_save.get("equipped_outfit_id", "starter_kasual"))
	var hex := String(_save.get("outfit_color_hex", "#4E7D63"))
	var skin_hex := String(_save.get("skin_hex", "#CA8E5E"))
	var model_path := Progression.resolve_player_model_path(_save)
	player.load_outfit(oid, model_path, hex, skin_hex)
	SceneVisuals.apply_unified_material_pass(player, false, false, _ensure_outline(), _actor_mat_cache)
	player.reapply_tints()

func _clear_npcs() -> void:
	if _npcs_root == null:
		return
	for c in _npcs_root.get_children():
		c.queue_free()

func _spawn_npcs(npc_list: Array) -> void:
	_clear_npcs()
	if _npcs_root == null:
		return
	for npc in npc_list:
		var mpath := String(npc.get("model_path", ""))
		if not ResourceLoader.exists(mpath):
			continue
		var ps: PackedScene = load(mpath)
		if ps == null:
			continue
		var holder := Node3D.new()
		holder.position = npc.get("pos", Vector3.ZERO)
		holder.rotation.y = float(npc.get("rot_y", 0.0))
		var inst := ps.instantiate() as Node3D
		inst.scale = Vector3.ONE * CharacterMotion.MODEL_SCALE
		holder.add_child(inst)
		SceneVisuals.apply_unified_material_pass(inst, false, false, _ensure_outline(), _actor_mat_cache)
		SceneVisuals.apply_readable_clothing(inst, mpath)
		SceneVisuals.attach_contact_shadow(holder, 0.36)
		var life := CharacterLife.attach_to(inst)
		holder.set_meta("art_character_life", life)

		var target_anim := String(npc.get("anim", "Idle")).to_lower()
		var ap := _find_anim_player_recursive(inst)
		CharacterGestures.ensure_wave_animation(ap)
		if ap != null:
			var alist := ap.get_animation_list()
			var picked := ""
			for a_name in alist:
				if a_name.to_lower() == target_anim or a_name.to_lower().begins_with(target_anim + "_"):
					picked = a_name
					break
			if picked == "":
				for a_name in alist:
					if target_anim in a_name.to_lower():
						picked = a_name
						break
			if picked == "" and not alist.is_empty():
				for a_name in alist:
					if "idle" in a_name.to_lower():
						picked = a_name
						break
				if picked == "":
					picked = alist[0]
			if picked != "":
				ap.play(picked)

		var badge := Label3D.new()
		badge.name = "_Label3D"
		badge.text = String(npc.get("label_en") if _loc() == "en" else npc.get("label_id"))
		badge.position = Vector3(0.0, 1.92, 0.0)
		badge.billboard = BaseMaterial3D.BILLBOARD_ENABLED
		badge.font_size = 18
		badge.pixel_size = 0.0026
		badge.modulate = Color(0.98, 0.84, 0.34)
		badge.outline_modulate = Color(0.06, 0.07, 0.09)
		badge.outline_size = 6
		badge.visible = false
		holder.add_child(badge)
		_npcs_root.add_child(holder)
		if npc is Dictionary:
			var npc_lid := String(npc.get("label_id", ""))
			var npc_len := String(npc.get("label_en", ""))
			if npc_lid != "" or npc_len != "":
				holder.set_meta("label_id", npc_lid if npc_lid != "" else npc_len)
				holder.set_meta("label_en", npc_len if npc_len != "" else npc_lid)
			npc["node"] = holder
			npc["anim_player"] = ap
			npc["character_life"] = life

func _update_character_gaze() -> void:
	if player == null or _npcs_root == null or not player.has_method("get_character_life"):
		return
	var player_life: Variant = player.get_character_life()
	if player_life == null or not is_instance_valid(player_life):
		return
	var player_eye: Variant = player_life.get_eye_target()
	if player_eye == null:
		return
	var player_pos: Vector3 = player.global_position
	var stationary: bool = player.velocity.length() <= 0.35
	var best_dist := CHARACTER_GAZE_PLAYER_RANGE
	var best_life: Variant = null
	for raw_child in _npcs_root.get_children():
		if not (raw_child is Node3D):
			continue
		var holder := raw_child as Node3D
		var life: Variant = holder.get_meta("art_character_life", null)
		if life == null or not is_instance_valid(life):
			continue
		if _photo_mode:
			life.clear_look_target()
			continue
		var offset := Vector2(holder.global_position.x - player_pos.x, holder.global_position.z - player_pos.z)
		var dist := offset.length()
		if dist <= CHARACTER_GAZE_NPC_RANGE:
			life.look_at_eye(player_eye)
		else:
			life.clear_look_target()
		if stationary and dist <= CHARACTER_GAZE_PLAYER_RANGE and dist < best_dist:
			best_dist = dist
			best_life = life
	if _photo_mode or not stationary or best_life == null:
		player_life.clear_look_target()
	else:
		player_life.look_at_eye(best_life.get_eye_target())

func _find_anim_player_recursive(node: Node) -> AnimationPlayer:
	if node is AnimationPlayer:
		return node as AnimationPlayer
	for c in node.get_children():
		var f := _find_anim_player_recursive(c)
		if f != null:
			return f
	return null

func _spawn_portal(pid: String, pos: Vector3, color: Color, label_id: String, label_en: String) -> void:
	var holder := Node3D.new()
	holder.position = pos
	holder.set_meta("portal_id", pid)
	holder.set_meta("label_id", label_id)
	holder.set_meta("label_en", label_en)

	var ring := MeshInstance3D.new()
	var disc := CylinderMesh.new()
	disc.top_radius = 0.28
	disc.bottom_radius = 0.30
	disc.height = 0.004
	disc.radial_segments = 24
	ring.mesh = disc
	ring.position.y = 0.015
	var mat := StandardMaterial3D.new()
	mat.albedo_color = Color(color.r, color.g, color.b, 0.22)
	mat.emission_enabled = true
	mat.emission = color
	mat.emission_energy_multiplier = 0.20
	mat.transparency = BaseMaterial3D.TRANSPARENCY_ALPHA
	mat.shading_mode = BaseMaterial3D.SHADING_MODE_UNSHADED
	ring.material_override = mat
	holder.add_child(ring)

	var badge := Label3D.new()
	badge.name = "_Label3D"
	badge.text = label_en if _loc() == "en" else label_id
	badge.position = Vector3(0.0, 0.36, 0.0)
	badge.billboard = BaseMaterial3D.BILLBOARD_ENABLED
	badge.font_size = 20
	badge.pixel_size = 0.0028
	badge.modulate = color.lightened(0.25)
	badge.outline_modulate = Color(0.06, 0.07, 0.09)
	badge.outline_size = 6
	badge.visible = false
	holder.add_child(badge)

	hotspots_root.add_child(holder)
	_portal_nodes.append(holder)

func _enter_home_mode() -> void:
	if _world_mode != "home" and _audio_unlocked:
		_play_sfx(_wav_door)
	cam.fov = GAMEPLAY_FOV
	_home_idle_seconds = 0.0
	_home_hero_blend = 0.0
	_world_mode = "home"
	_in_shift = false
	_active_chore_id = ""
	_pending_auto_chore_id = ""
	_street_npcs_data = []
	_shift_npcs_data = []
	player.set_cleaning(false)
	StreetPatrols.sync_chore_tool(player, "")
	if _chore_bar_wrap != null:
		_chore_bar_wrap.visible = false
	_toast_timer = 0.0
	if _toast_panel != null:
		_toast_panel.visible = false
	_clear_hotspots()
	_clear_shift_events()
	_portal_nodes.clear()
	var tier_id := String(_save.get("active_tier_id", "kamar_kos"))
	var tier := CareerTiers.get_tier(tier_id)
	var prof := MajikanProfiles.get_profile(String(_save.get("active_profile_id", "ibu_kos_melati")))
	var home_glb := "res://assets/models/kos_room.glb"
	if bool(tier.get("live_in_room_provided", false)):
		home_glb = String(prof.get("kamar_art_scene", "res://assets/models/kos_room.glb"))
	_load_stage_glb(home_glb)
	player.set_walk_bounds(-2.0, 2.0, -1.8, 1.7)
	player.position = Vector3(0.0, 0.0, 0.35)
	player.cancel_movement()
	_spawn_npcs(NpcRoster.get_home_npcs(tier_id))
	_clear_street_traffic()
	_clear_puddles()
	var is_small_art := "kamar_art_small" in home_glb
	_spawn_portal("exit_street", Vector3(0.08, 0.0, 1.15) if is_small_art else Vector3(0.45, 0.0, 1.15), Color(0.96, 0.78, 0.24), "Keluar Kamar", "Step Outside")
	_spawn_portal("sleep_bed", Vector3(-0.95, 0.0, -0.85), Color(0.45, 0.74, 0.96), "Tidur di Kasur", "Sleep to Recharge")
	_spawn_portal("portal_herbal", Vector3(0.75, 0.0, -0.2) if is_small_art else Vector3(1.35, 0.0, -0.2), Color(0.2, 0.85, 0.45), "Pot Herbal", "Herbal Pots")
	if bool(_save.get("prayer_reminders", true)):
		_spawn_portal("pray_mat", Vector3(0.65, 0.0, 0.95) if is_small_art else Vector3(1.20, 0.0, 0.95), Color(0.32, 0.84, 0.62), "Sholat / Doa", "Pray")
	KosDecor.spawn_decor_nodes(stage_root, _save)
	_refresh_atmosphere()
	_refresh_hud()
	if _street_ticker_panel != null:
		_street_ticker_panel.visible = false

func _enter_street_mode(from_mode: String = "home") -> void:
	if _is_sleeping:
		return
	cam.fov = GAMEPLAY_FOV
	if _audio_unlocked:
		_play_sfx(_wav_door)
	_world_mode = "street"
	_small_talk_cd = 4.0
	_in_shift = false
	_active_chore_id = ""
	_pending_auto_chore_id = ""
	_shift_npcs_data = []
	player.set_cleaning(false)
	StreetPatrols.sync_chore_tool(player, "")
	if _chore_bar_wrap != null:
		_chore_bar_wrap.visible = false
	_toast_timer = 0.0
	if _toast_panel != null:
		_toast_panel.visible = false
	if _street_ticker_panel != null and _street_ticker_lbl != null:
		_street_ticker_lbl.text = NeighborQuests.get_village_ticker_headline(int(_save.get("day", 1)), _loc())
		_street_ticker_panel.visible = true
	_clear_hotspots()
	_clear_shift_events()
	_portal_nodes.clear()

	var tier_id := String(_save.get("active_tier_id", "kamar_kos"))
	_street_cfg = NpcRoster.get_street_config(tier_id)
	_load_stage_glb(String(_street_cfg.get("street_scene", "res://assets/models/kampung_gang.glb")))
	_spawn_puddles()

	var wrect: Rect2 = _street_cfg.get("walk_rect", Rect2(-5.2, 0.35, 10.4, 1.70))
	player.set_walk_bounds(wrect.position.x, wrect.end.x, wrect.position.y, wrect.end.y)
	var spawn_pos: Vector3 = _street_cfg.get("player_spawn", Vector3(-1.4, 0.0, 1.25))
	if from_mode == "shift":
		var pw: Vector3 = _street_cfg.get("portal_work", spawn_pos)
		spawn_pos = Vector3(pw.x, 0.0, minf(wrect.end.y - 0.15, pw.z + 0.65))
	elif from_mode == "market":
		spawn_pos = Vector3(PasarPagi.STREET_PORTAL_POS.x, 0.0, minf(wrect.end.y - 0.15, PasarPagi.STREET_PORTAL_POS.z + 0.75))
	elif from_mode == "hall":
		spawn_pos = Vector3(BalaiWarga.STREET_PORTAL_POS.x, 0.0, minf(wrect.end.y - 0.15, BalaiWarga.STREET_PORTAL_POS.z + 0.75))
	elif from_mode == "warung":
		spawn_pos = Vector3(WarungBuTini.STREET_PORTAL_POS.x, 0.0, minf(wrect.end.y - 0.15, WarungBuTini.STREET_PORTAL_POS.z + 0.75))
	elif from_mode == "office":
		spawn_pos = Vector3(CareerOffice.STREET_PORTAL_POS.x, 0.0, minf(wrect.end.y - 0.15, CareerOffice.STREET_PORTAL_POS.z + 0.75))
	elif from_mode == "posyandu":
		spawn_pos = Vector3(Posyandu.STREET_PORTAL_POS.x, 0.0, minf(wrect.end.y - 0.15, Posyandu.STREET_PORTAL_POS.z + 0.75))
	player.position = spawn_pos
	player.cancel_movement()

	_street_npcs_data = StreetPatrols.create_runtime_npcs(_street_cfg.get("street_npcs", []))
	_spawn_npcs(_street_npcs_data)
	_spawn_street_traffic(tier_id)
	_spawn_portal("enter_home", _street_cfg.get("portal_home", Vector3(-3.9, 0.0, 0.55)), Color(0.96, 0.78, 0.24), "Masuk Kamar", "Enter Room")
	_spawn_portal("enter_work", _street_cfg.get("portal_work", Vector3(2.9, 0.0, 0.55)), Color(0.28, 0.86, 0.50), "Rumah Majikan", "Work Shift")
	_spawn_portal("portal_rongsok", Vector3(-3.8, 0.0, 0.95), Color(0.85, 0.65, 0.20), "Pilah Rongsok", "Sort Recyclables")
	_spawn_portal("enter_market", PasarPagi.STREET_PORTAL_POS, Color(0.93, 0.55, 0.22), "Pasar Pagi", "Morning Market")
	_spawn_portal("enter_hall", BalaiWarga.STREET_PORTAL_POS, Color(0.32, 0.72, 0.62), "Balai Warga", "Community Hall")
	_spawn_portal("enter_warung", WarungBuTini.STREET_PORTAL_POS, Color(0.78, 0.33, 0.23), "Warung Bu Tini", "Bu Tini's Shop")
	_spawn_portal("enter_office", CareerOffice.STREET_PORTAL_POS, Color(0.31, 0.62, 0.70), "Kantor Agensi ART", "ART Agency Office")
	_spawn_portal("enter_posyandu", Posyandu.STREET_PORTAL_POS, Color(0.34, 0.72, 0.55), "Posyandu Melati", "Melati Health Post")
	if int(_save.get("tutorial_step", 0)) < 1:
		_save = WishlistStory.advance_tutorial(_save, 1)
		SaveStore.save_to_slot(_save, _active_slot)
	_refresh_atmosphere()
	_show_toast(_t("Di gang luar — sapa tetangga atau masuk Rumah Majikan.", "Outside on the street — greet neighbors or enter Work Shift."))
	_refresh_hud()

	if not _is_sleeping and bool(_save.get("onboarding_done", false)):
		var c_day := int(_save.get("day", 1))
		var l_day := int(_save.get("last_incident_day", 0))
		var cur_m := int(_save.get("game_minutes", 480))
		var d_inc := StreetIncidents.get_daily_incident(c_day, _cur_weather)
		if StreetIncidents.is_incident_active(d_inc, cur_m, "street", c_day, l_day):
			call_deferred("_open_street_incident_modal", d_inc)

func _enter_market_mode() -> void:
	if _is_sleeping:
		return
	cam.fov = GAMEPLAY_FOV
	if _audio_unlocked:
		_play_sfx(_wav_door)
	_world_mode = "market"
	_small_talk_cd = 4.0
	_in_shift = false
	_active_chore_id = ""
	_pending_auto_chore_id = ""
	_shift_npcs_data = []
	_street_npcs_data = []
	player.set_cleaning(false)
	StreetPatrols.sync_chore_tool(player, "")
	if _chore_bar_wrap != null:
		_chore_bar_wrap.visible = false
	_toast_timer = 0.0
	if _toast_panel != null:
		_toast_panel.visible = false
	_clear_hotspots()
	_clear_shift_events()
	_portal_nodes.clear()
	_clear_street_traffic()
	_clear_puddles()
	_street_cfg = PasarPagi.get_market_cfg()
	_load_stage_glb(PasarPagi.SCENE)
	MarketStage.build(stage_root)
	_street_npcs_data = PasarPagi.get_vendor_npcs()
	_spawn_npcs(_street_npcs_data)
	var wrect: Rect2 = PasarPagi.WALK_RECT
	player.set_walk_bounds(wrect.position.x, wrect.end.x, wrect.position.y, wrect.end.y)
	player.position = PasarPagi.PLAYER_SPAWN
	player.cancel_movement()
	_spawn_portal("exit_market", PasarPagi.EXIT_PORTAL, Color(0.96, 0.78, 0.24), "Kembali ke Gang", "Back to Street")
	if _street_ticker_panel != null and _street_ticker_lbl != null:
		_street_ticker_lbl.text = _t("Pasar Pagi buka — harga warga, spesial harian, stok terbatas.", "Pasar Pagi is open — neighbor prices, daily specials, limited stock.")
		_street_ticker_panel.visible = true
	_refresh_atmosphere()
	_show_toast(_t("Pasar Pagi — pilih lapak dan borong yang segar.", "Pasar Pagi — step up to a stall and shop fresh."))
	_refresh_hud()

func _enter_hall_mode() -> void:
	if _is_sleeping:
		return
	cam.fov = GAMEPLAY_FOV
	if _audio_unlocked:
		_play_sfx(_wav_door)
	_world_mode = "hall"
	_small_talk_cd = 4.0
	_in_shift = false
	_active_chore_id = ""
	_pending_auto_chore_id = ""
	_shift_npcs_data = []
	_street_npcs_data = []
	player.set_cleaning(false)
	StreetPatrols.sync_chore_tool(player, "")
	if _chore_bar_wrap != null:
		_chore_bar_wrap.visible = false
	_toast_timer = 0.0
	if _toast_panel != null:
		_toast_panel.visible = false
	_clear_hotspots()
	_clear_shift_events()
	_portal_nodes.clear()
	_clear_street_traffic()
	_clear_puddles()
	_street_cfg = BalaiWarga.get_hall_cfg()
	_load_stage_glb(BalaiWarga.SCENE)
	BalaiStage.build(stage_root, int(_save.get("community_fund_rp", 0)), LifeRhythm.get_season(int(_save.get("day", 1))))
	_street_npcs_data = BalaiWarga.get_hall_npcs()
	_spawn_npcs(_street_npcs_data)
	var wrect: Rect2 = BalaiWarga.WALK_RECT
	player.set_walk_bounds(wrect.position.x, wrect.end.x, wrect.position.y, wrect.end.y)
	player.position = BalaiWarga.PLAYER_SPAWN
	player.cancel_movement()
	_spawn_portal("papan_warga", BalaiWarga.BOARD_PORTAL_POS, Color(0.96, 0.78, 0.24), "Papan Warga", "Community Board")
	_spawn_portal("kotak_warga", BalaiWarga.FUND_PORTAL_POS, Color(0.30, 0.76, 0.48), "Kas Warga", "Community Fund")
	if _street_ticker_panel != null:
		_street_ticker_panel.visible = false
	_refresh_atmosphere()
	_show_toast(_t("Balai Warga — baca kabar atau isi kas gotong royong.", "Community hall — read the news or contribute to the shared fund."))
	_refresh_hud()

func _refresh_hall_props() -> void:
	if _world_mode != "hall" or stage_root == null:
		return
	var old: Node = stage_root.get_node_or_null("BalaiWargaProps")
	if old != null:
		old.name = "BalaiWargaPropsOld"
		old.queue_free()
	BalaiStage.build(stage_root, int(_save.get("community_fund_rp", 0)), LifeRhythm.get_season(int(_save.get("day", 1))))

func _enter_warung_mode() -> void:
	if _is_sleeping:
		return
	cam.fov = GAMEPLAY_FOV
	if _audio_unlocked:
		_play_sfx(_wav_door)
	_world_mode = "warung"
	_small_talk_cd = 4.0
	_in_shift = false
	_active_chore_id = ""
	_pending_auto_chore_id = ""
	_shift_npcs_data = []
	_street_npcs_data = []
	player.set_cleaning(false)
	StreetPatrols.sync_chore_tool(player, "")
	if _chore_bar_wrap != null:
		_chore_bar_wrap.visible = false
	_toast_timer = 0.0
	if _toast_panel != null:
		_toast_panel.visible = false
	_clear_hotspots()
	_clear_shift_events()
	_portal_nodes.clear()
	_clear_street_traffic()
	_clear_puddles()
	_street_cfg = WarungBuTini.get_warung_cfg()
	_load_stage_glb(WarungBuTini.SCENE)
	WarungBuTiniStage.build(stage_root)
	_street_npcs_data = WarungBuTini.get_warung_npcs()
	_spawn_npcs(_street_npcs_data)
	var wrect: Rect2 = WarungBuTini.WALK_RECT
	player.set_walk_bounds(wrect.position.x, wrect.end.x, wrect.position.y, wrect.end.y)
	player.position = WarungBuTini.PLAYER_SPAWN
	player.cancel_movement()
	_spawn_portal("buku_warung", WarungBuTini.BOARD_PORTAL_POS, Color(0.96, 0.72, 0.28), "Belanja", "Shop")
	_spawn_portal("exit_warung", WarungBuTini.EXIT_PORTAL_POS, Color(0.96, 0.78, 0.24), "Kembali ke Gang", "Back to Street")
	if _street_ticker_panel != null:
		_street_ticker_panel.visible = false
	_refresh_atmosphere()
	_show_toast(_t("Warung Bu Tini — barang harian langsung dibawa, nasi bungkus bisa kasbon.", "Warung Bu Tini — household goods are ready now, rice packs can go on credit."))
	_refresh_hud()

func _enter_office_mode() -> void:
	if _is_sleeping:
		return
	cam.fov = GAMEPLAY_FOV
	if _audio_unlocked:
		_play_sfx(_wav_door)
	_world_mode = "office"
	_small_talk_cd = 4.0
	_in_shift = false
	_active_chore_id = ""
	_pending_auto_chore_id = ""
	_shift_npcs_data = []
	_street_npcs_data = []
	_spawn_npcs(_street_npcs_data)
	player.set_cleaning(false)
	StreetPatrols.sync_chore_tool(player, "")
	if _chore_bar_wrap != null:
		_chore_bar_wrap.visible = false
	_toast_timer = 0.0
	if _toast_panel != null:
		_toast_panel.visible = false
	_clear_hotspots()
	_clear_shift_events()
	_portal_nodes.clear()
	_clear_street_traffic()
	_clear_puddles()
	_street_cfg = CareerOffice.get_office_cfg()
	_load_stage_glb(CareerOffice.SCENE)
	CareerOfficeStage.build(stage_root)
	var wrect: Rect2 = CareerOffice.WALK_RECT
	player.set_walk_bounds(wrect.position.x, wrect.end.x, wrect.position.y, wrect.end.y)
	player.position = CareerOffice.PLAYER_SPAWN
	player.cancel_movement()
	_spawn_portal("papan_karier", CareerOffice.BOARD_PORTAL_POS, Color(0.96, 0.72, 0.28), "Papan Karier", "Career Board")
	_spawn_portal("exit_office", CareerOffice.EXIT_PORTAL_POS, Color(0.96, 0.78, 0.24), "Kembali ke Gang", "Back to Street")
	if _street_ticker_panel != null:
		_street_ticker_panel.visible = false
	_refresh_atmosphere()
	_show_toast(_t("Kantor Agensi ART — konsultasi karier dan cek langkah sertifikasi.", "ART Agency Office — career guidance and certification progress."))
	_refresh_hud()

func _enter_posyandu_mode() -> void:
	if _is_sleeping:
		return
	cam.fov = GAMEPLAY_FOV
	if _audio_unlocked:
		_play_sfx(_wav_door)
	_world_mode = "posyandu"
	_small_talk_cd = 4.0
	_in_shift = false
	_active_chore_id = ""
	_pending_auto_chore_id = ""
	_shift_npcs_data = []
	_street_npcs_data = []
	_spawn_npcs(_street_npcs_data)
	player.set_cleaning(false)
	StreetPatrols.sync_chore_tool(player, "")
	if _chore_bar_wrap != null:
		_chore_bar_wrap.visible = false
	_toast_timer = 0.0
	if _toast_panel != null:
		_toast_panel.visible = false
	_clear_hotspots()
	_clear_shift_events()
	_portal_nodes.clear()
	_clear_street_traffic()
	_clear_puddles()
	_street_cfg = Posyandu.get_posyandu_cfg()
	_load_stage_glb(Posyandu.SCENE)
	PosyanduStage.build(stage_root)
	var wrect: Rect2 = Posyandu.WALK_RECT
	player.set_walk_bounds(wrect.position.x, wrect.end.x, wrect.position.y, wrect.end.y)
	player.position = Posyandu.PLAYER_SPAWN
	player.cancel_movement()
	_spawn_portal("papan_tumbuh", Posyandu.BOARD_PORTAL_POS, Color(0.96, 0.72, 0.28), "Papan Tumbuh", "Growth Board")
	_spawn_portal("exit_posyandu", Posyandu.EXIT_PORTAL_POS, Color(0.96, 0.78, 0.24), "Kembali ke Gang", "Back to Street")
	if _street_ticker_panel != null:
		_street_ticker_panel.visible = false
	_refresh_atmosphere()
	_show_toast(_t("Posyandu Melati — bantu menimbang dan mencatat tumbuh kembang balita.", "Posyandu Melati — help weigh toddlers and record their growth."))
	_refresh_hud()

func _enter_garden_mode() -> void:
	if _is_sleeping:
		return
	cam.fov = GAMEPLAY_FOV
	if _audio_unlocked:
		_play_sfx(_wav_door)
	_world_mode = "garden"
	_in_shift = false
	_active_chore_id = ""
	_pending_auto_chore_id = ""
	_shift_npcs_data = []
	_street_npcs_data = []
	_spawn_npcs(_street_npcs_data)
	player.set_cleaning(false)
	StreetPatrols.sync_chore_tool(player, "")
	if _chore_bar_wrap != null:
		_chore_bar_wrap.visible = false
	_toast_timer = 0.0
	if _toast_panel != null:
		_toast_panel.visible = false
	_clear_hotspots()
	_clear_shift_events()
	_portal_nodes.clear()
	_clear_street_traffic()
	_clear_puddles()
	_street_cfg = TamanBibit.get_garden_cfg()
	_load_stage_glb(TamanBibit.SCENE)
	TamanBibitStage.build(stage_root, TamanBibit.get_plots(_save))
	var wrect: Rect2 = TamanBibit.WALK_RECT
	player.set_walk_bounds(wrect.position.x, wrect.end.x, wrect.position.y, wrect.end.y)
	player.position = TamanBibit.PLAYER_SPAWN
	player.cancel_movement()
	_spawn_portal("exit_garden", TamanBibit.EXIT_PORTAL_POS, Color(0.96, 0.78, 0.24), "Kembali ke Gang", "Back to Street")
	_spawn_portal("papan_taman", TamanBibit.BOARD_PORTAL_POS, Color(0.36, 0.72, 0.42), "Papan Taman", "Garden Board")
	if _street_ticker_panel != null:
		_street_ticker_panel.visible = false
	_refresh_atmosphere()
	_show_toast(_t("Taman Bibit — siram bed setiap hari dan panen saat siap.", "Seed garden — water the beds daily and harvest when ready."))
	_refresh_hud()

func _refresh_garden_props() -> void:
	if _world_mode != "garden" or stage_root == null:
		return
	var old: Node = stage_root.get_node_or_null("TamanBibitProps")
	if old != null:
		old.name = "TamanBibitPropsOld"
		old.queue_free()
	TamanBibitStage.build(stage_root, TamanBibit.get_plots(_save))

func _start_shift(force_low_energy: bool = false) -> void:
	var max_e := Progression.get_max_energy(_save)
	var cur_e := clampi(int(_save.get("energy", max_e)), 0, max_e)
	if not force_low_energy and cur_e < 20:
		_open_low_energy_modal(cur_e)
		return
	cam.fov = GAMEPLAY_FOV
	if _audio_unlocked:
		_play_sfx(_wav_door)
	var tier_id := String(_save.get("active_tier_id", "kamar_kos"))
	var prof := MajikanProfiles.get_profile(String(_save.get("active_profile_id", "ibu_kos_melati")))
	if prof.is_empty():
		prof = MajikanProfiles.get_profile("ibu_kos_melati")
	_shift = ChoreEngine.create_shift(tier_id, prof, max_e, cur_e)
	_shift_event = Retention.get_shift_event(int(_save.get("day", 1)), tier_id, _loc())
	var start_mood := Progression.get_shift_starting_mood(_save)
	_call_state = MajikanCall.create_state(prof, start_mood)
	_call_state["patience_mult"] = float(_shift_event.get("patience_mult", 1.0))
	_world_mode = "shift"
	_in_shift = true
	_live_track("shift_started", {
		"tier": tier_id,
		"employer": String(prof.get("id", "")),
		"day": int(_save.get("day", 1)),
		"event": String(_shift_event.get("id", "normal")),
	})
	_shift_elapsed_s = 0.0
	_phone_open = false
	_call_cooldown = 12.0
	_active_chore_id = ""
	_pending_auto_chore_id = ""
	_chore_boosts_used = 0
	_chore_boost_cd = 0.0
	_street_npcs_data = []
	_chatted_shift_npcs = {}
	_portal_nodes.clear()
	_clear_puddles()
	StreetPatrols.sync_chore_tool(player, "")
	if _street_ticker_panel != null:
		_street_ticker_panel.visible = false

	var work_glb := String(prof.get("work_interior_scene", "res://assets/models/room_majikan_living.glb"))
	_load_stage_glb(work_glb)
	if "elite_living" in work_glb:
		player.set_walk_bounds(-3.4, 3.4, -2.5, 2.3)
		player.position = Vector3(0.35, 0.0, 1.35)
	elif "majikan_living" in work_glb:
		player.set_walk_bounds(-2.8, 2.8, -2.1, 1.8)
		player.position = Vector3(0.0, 0.0, -0.5)
	elif "kampung_house" in work_glb:
		player.set_walk_bounds(-2.1, 2.1, -1.8, 1.7)
		player.position = Vector3(0.0, 0.0, 0.35)
	else:
		player.set_walk_bounds(-2.0, 2.0, -1.8, 1.7)
		player.position = Vector3(0.0, 0.0, 0.25)
	player.cancel_movement()
	_spawn_hotspots(work_glb)
	_shift_npcs_data = HouseholdSchedules.create_runtime_shift_npcs(NpcRoster.get_shift_npcs_for_profile(prof), tier_id)
	_spawn_npcs(_shift_npcs_data)
	_clear_street_traffic()
	_clear_shift_events()
	_shift_clue = HouseholdClues.pick_clue_for_shift(tier_id, _save.get("unlocked_clues", []), int(_save.get("day", 1)))
	if not _shift_clue.is_empty():
		_spawn_clue_marker(HouseholdClues.get_clue_pos(tier_id))
	if int(_save.get("tutorial_step", 0)) < 2:
		_save = WishlistStory.advance_tutorial(_save, 2)
		SaveStore.save_to_slot(_save, _active_slot)
	_refresh_atmosphere()
	var emp_lbl := String(prof.get("name", prof.get("label_id", "")))
	var greeting := String(prof.get("greeting_en" if _loc() == "en" else "greeting_id", ""))
	var ev_title := String(_shift_event.get("title", ""))
	if _toast_panel != null:
		_toast_panel.visible = false
		_toast_timer = 0.0
	if greeting != "":
		_show_toast(_t("Shift di %s dimulai! \"%s\"" % [emp_lbl, greeting], "Shift at %s started! \"%s\"" % [emp_lbl, greeting]), String(prof.get("portrait_id", "")), "happy")
	elif String(_shift_event.get("id", "normal")) == "normal" or ev_title == "":
		_show_toast(_t("Shift di %s dimulai! Kerjakan tugas & jawab panggilan." % emp_lbl, "Shift at %s started! Finish chores & answer calls." % emp_lbl))
	_refresh_hud()

func _clear_hotspots() -> void:
	for c in hotspots_root.get_children():
		c.queue_free()

func _clear_shift_events() -> void:
	_jemuran_state = {}
	_jemuran_triggered_shift = false
	if _jemuran_node != null and is_instance_valid(_jemuran_node):
		_jemuran_node.queue_free()
	_jemuran_node = null
	_shift_clue = {}
	if _clue_node != null and is_instance_valid(_clue_node):
		_clue_node.queue_free()
	_clue_node = null
	_dilemma_triggered_shift = false

func _clear_puddles() -> void:
	for p in _puddle_nodes:
		if is_instance_valid(p):
			p.queue_free()
	_puddle_nodes.clear()

func _spawn_puddles() -> void:
	_clear_puddles()
	var coords := [
		Vector3(-1.2, 0.012, 0.8),
		Vector3(1.5, 0.012, 1.1),
		Vector3(-3.2, 0.012, 0.6),
		Vector3(2.8, 0.012, 0.9),
	]
	var mat := StandardMaterial3D.new()
	mat.albedo_color = Color(0.12, 0.14, 0.16, 0.88)
	mat.roughness = 0.06
	mat.metallic = 0.42
	mat.transparency = BaseMaterial3D.TRANSPARENCY_ALPHA

	for pos in coords:
		var mi := MeshInstance3D.new()
		var cyl := CylinderMesh.new()
		cyl.top_radius = 0.55
		cyl.bottom_radius = 0.55
		cyl.height = 0.005
		mi.mesh = cyl
		mi.material_override = mat
		mi.position = pos
		mi.scale = Vector3(1.4, 1.0, 0.75)
		mi.visible = (_wet_ground_timer > 0.0 or _cur_weather == "hujan")
		stage_root.add_child(mi)
		_puddle_nodes.append(mi)

func _spawn_clue_marker(pos: Vector3) -> void:
	if _clue_node != null and is_instance_valid(_clue_node):
		_clue_node.queue_free()
	_clue_node = Node3D.new()
	_clue_node.position = Vector3(pos.x, 0.35, pos.z)
	var gem := MeshInstance3D.new()
	var pm := BoxMesh.new()
	pm.size = Vector3(0.16, 0.16, 0.16)
	gem.mesh = pm
	gem.rotation_degrees = Vector3(35.0, 45.0, 35.0)
	gem.cast_shadow = GeometryInstance3D.SHADOW_CASTING_SETTING_OFF
	var mat := StandardMaterial3D.new()
	mat.albedo_color = Color(0.99, 0.84, 0.28)
	mat.emission_enabled = true
	mat.emission = Color(0.99, 0.80, 0.22)
	mat.emission_energy_multiplier = 0.85
	gem.material_override = mat
	_clue_node.add_child(gem)
	add_child(_clue_node)

func _spawn_jemuran_marker(pos: Vector3) -> void:
	if _jemuran_node != null and is_instance_valid(_jemuran_node):
		_jemuran_node.queue_free()
	_jemuran_node = Node3D.new()
	_jemuran_node.position = Vector3(pos.x, 0.04, pos.z)
	var ring := MeshInstance3D.new()
	var cm := CylinderMesh.new()
	cm.top_radius = 0.42
	cm.bottom_radius = 0.46
	cm.height = 0.02
	ring.mesh = cm
	ring.cast_shadow = GeometryInstance3D.SHADOW_CASTING_SETTING_OFF
	var mat := StandardMaterial3D.new()
	mat.albedo_color = Color(0.24, 0.78, 0.98)
	mat.emission_enabled = true
	mat.emission = Color(0.24, 0.82, 0.99)
	mat.emission_energy_multiplier = 0.95
	ring.material_override = mat
	_jemuran_node.add_child(ring)
	var rack := MeshInstance3D.new()
	var bm := BoxMesh.new()
	bm.size = Vector3(0.60, 0.08, 0.12)
	rack.mesh = bm
	rack.position = Vector3(0.0, 0.78, 0.0)
	rack.cast_shadow = GeometryInstance3D.SHADOW_CASTING_SETTING_OFF
	var rmat := StandardMaterial3D.new()
	rmat.albedo_color = Color(0.96, 0.92, 0.82)
	rack.material_override = rmat
	_jemuran_node.add_child(rack)
	add_child(_jemuran_node)

func _play_chore_foley(cid: String) -> void:
	var pool: Array = AudioCatalog.CHORE_FOLEY_POOLS.get(cid, [])
	_foley_cycle += 1
	if not pool.is_empty() and _foley_cycle % 4 != 0:
		_play_foley(String(pool[_foley_cycle % pool.size()]), -8.0)
		return
	match cid:
		"wash_dishes", "water_plants":
			_play_sfx(_wav_dish)
		"cook_rice":
			_play_sfx(_wav_sizzle)
		"iron_laundry", "make_bed":
			_play_sfx(_wav_cloth)
		_:
			_play_sfx(_wav_sweep)

func _play_ambient_one_shot() -> void:
	var choices: Array = ["drawer_close", "paper_flip"]
	if _world_mode == "shift":
		choices = ["plate_clink", "cabinet_knock", "knife_chop", "drawer_open", "glass_clink", "pan_clang", "tap_water", "rice_pour"]
	elif _world_mode == "street" or _world_mode == "market" or _world_mode == "garden":
		choices = ["bike_bell", "motorbike_pass", "dog_bark", "child_laugh", "mailbox", "gate_latch", "angkot_horn", "bird_chirp"]
	else:
		match _cur_phase:
			"pagi":
				choices = ["bird_chirp", "kettle_whistle", "drawer_close", "rice_pour"]
			"siang":
				choices = ["cloth_wipe", "sponge_scrub", "keys_jingle", "fridge_open"]
			"sore":
				choices = ["kettle_whistle", "paper_flip", "mailbox", "cat_purr"]
			_:
				choices = ["cat_purr", "lock_click", "paper_flip", "drawer_close"]
	if not choices.is_empty():
		_play_foley(String(choices[randi() % choices.size()]), -18.0)

func _near_jemuran() -> bool:
	return _world_mode == "shift" and bool(_jemuran_state.get("active", false)) and _jemuran_node != null and is_instance_valid(_jemuran_node) and Vector2(player.position.x - _jemuran_node.position.x, player.position.z - _jemuran_node.position.z).length() <= 1.55

func _near_clue() -> bool:
	return _world_mode == "shift" and not _shift_clue.is_empty() and _clue_node != null and is_instance_valid(_clue_node) and Vector2(player.position.x - _clue_node.position.x, player.position.z - _clue_node.position.z).length() <= 1.45

func _rescue_jemuran() -> void:
	var res := JemuranEvent.rescue(_jemuran_state)
	_jemuran_state = res["state"]
	if not bool(res["ok"]):
		return
	if _jemuran_node != null and is_instance_valid(_jemuran_node):
		_jemuran_node.queue_free()
	_jemuran_node = null
	var bonus_rp := int(res["bonus_rp"])
	_shift["earned_rp"] = int(_shift.get("earned_rp", 0)) + bonus_rp
	_shift["xp_earned"] = int(_shift.get("xp_earned", 0)) + int(res["xp"])
	_call_state["mood"] = clampi(int(_call_state.get("mood", 60)) + int(res["mood_bonus"]), 0, 100)
	_call_state["trust"] = clampi(int(_call_state.get("trust", 60)) + int(res["trust_bonus"]), 0, 100)
	_play_sfx(_wav_fanfare)
	_cam_punch = 0.28
	_burst_chore_sparkles(player.position)
	_spawn_float_popup(player.position + Vector3(0.0, 1.95, 0.0), _t("Jemuran Aman! +%s" % I18n.format_balance(bonus_rp, "id"), "Laundry Saved! +%s" % I18n.format_balance(bonus_rp, "en")), Color(0.45, 0.96, 0.99))
	_show_toast(_t("Hebat! Jemuran berhasil diselamatkan sebelum hujan (+%s)!" % I18n.format_balance(bonus_rp, "id"), "Heroic save! Laundry rescued before rain (+%s)!" % I18n.format_balance(bonus_rp, "en")), "player", "happy")
	_refresh_hud()

func _collect_shift_clue() -> void:
	if _shift_clue.is_empty():
		return
	var cid := String(_shift_clue.get("id", ""))
	var res := HouseholdClues.collect_clue(_save, cid)
	_shift_clue = {}
	if _clue_node != null and is_instance_valid(_clue_node):
		_clue_node.queue_free()
	_clue_node = null
	if not bool(res["ok"]):
		return
	_save = res["save"]
	SaveStore.save_to_slot(_save, _active_slot)
	var clue: Dictionary = res["clue"]
	var title_c := String(clue["title_en"] if _loc() == "en" else clue["title_id"])
	var story_c := String(clue["story_en"] if _loc() == "en" else clue["story_id"])
	_play_sfx(_wav_coin)
	_burst_chore_sparkles(player.position)
	_spawn_float_popup(player.position + Vector3(0.0, 1.9, 0.0), _t("Jejak Cerita! +20 XP", "Story Clue! +20 XP"), Color(0.99, 0.86, 0.34))
	_show_toast("★ %s: %s" % [title_c, story_c], String(_save.get("active_profile_id", "player")), "happy")
	_refresh_hud()

func _get_chore_positions(work_glb: String) -> Dictionary:
	if "elite_living" in work_glb:
		return {
			"make_bed": Vector3(-2.35, 0.0, -1.65),
			"sweep_floor": Vector3(0.35, 0.0, 1.60),
			"wash_dishes": Vector3(2.25, 0.0, -0.35),
			"cook_rice": Vector3(2.45, 0.0, -1.45),
			"iron_laundry": Vector3(1.85, 0.0, 1.45),
			"water_plants": Vector3(-2.35, 0.0, 1.55),
		}
	if "kampung_house" in work_glb:
		return {
			"make_bed": Vector3(-1.35, 0.0, -1.15),
			"sweep_floor": Vector3(0.05, 0.0, 0.95),
			"wash_dishes": Vector3(0.95, 0.0, -0.55),
			"cook_rice": Vector3(1.55, 0.0, -0.55),
			"iron_laundry": Vector3(1.15, 0.0, 1.15),
			"water_plants": Vector3(-1.35, 0.0, 0.95),
		}
	if "kos_neighbor_room" in work_glb:
		return {
			"make_bed": Vector3(0.75, 0.0, -0.88),
			"sweep_floor": Vector3(-0.20, 0.0, 0.35),
			"water_plants": Vector3(1.45, 0.0, 0.95),
		}
	return CHORE_POSITIONS

func _spawn_hotspots(work_glb: String = "") -> void:
	_clear_hotspots()
	var pos_map := _get_chore_positions(work_glb)
	var assigned: Array = _shift.get("assigned_ids", [])
	for cid in assigned:
		var s_cid := String(cid)
		if not ChoreEngine.CHORES.has(s_cid):
			continue
		var cfg: Dictionary = ChoreEngine.CHORES[s_cid]
		var pos: Vector3 = pos_map.get(s_cid, Vector3(0.0, 0.0, 0.0))
		var hs := ChoreHotspotScene.new()
		hs.setup(s_cid, String(cfg["label_id"]), String(cfg["label_en"]), pos)
		hotspots_root.add_child(hs)

func _nearest_hotspot() -> ChoreHotspotScene:
	var best: ChoreHotspotScene = null
	var best_d := 1.45
	for c in hotspots_root.get_children():
		if c is ChoreHotspotScene and not c.completed:
			var d: float = player.position.distance_to(c.position)
			if d < best_d:
				best_d = d
				best = c
	return best

func _nearest_portal() -> Node3D:
	var best: Node3D = null
	var best_d := 1.45
	for p in _portal_nodes:
		if is_instance_valid(p):
			var d := player.position.distance_to(p.position)
			if d < best_d:
				best_d = d
				best = p
	return best

func _nearest_street_npc() -> Dictionary:
	if _world_mode != "street" and _world_mode != "market" and _world_mode != "hall" and _world_mode != "warung":
		return {}
	var best: Dictionary = {}
	var best_d := 1.75
	for npc in _street_npcs_data:
		var np: Vector3 = npc.get("pos", Vector3.ZERO)
		var d := player.position.distance_to(np)
		if d < best_d:
			best_d = d
			best = npc
	return best

func _play_npc_greeting(npc: Dictionary) -> void:
	var ap_val: Variant = npc.get("anim_player", null)
	if not (ap_val is AnimationPlayer) or not is_instance_valid(ap_val):
		return
	var ap := ap_val as AnimationPlayer
	if not ap.has_animation(CharacterGestures.WAVE_NAME):
		return
	var token := int(npc.get("greeting_token", 0)) + 1
	npc["greeting_token"] = token
	ap.speed_scale = 1.0
	ap.play(CharacterGestures.WAVE_NAME, 0.20)
	var wave_duration := ap.get_animation(CharacterGestures.WAVE_NAME).length
	var talk_duration := ap.get_animation("Talk").length if ap.has_animation("Talk") else 0.0
	npc["gesture_until_msec"] = Time.get_ticks_msec() + int(ceil((wave_duration + talk_duration) * 1000.0))
	_run_npc_greeting(ap, npc, wave_duration, talk_duration, token)

func _run_npc_greeting(ap: AnimationPlayer, npc: Dictionary, wave_duration: float, talk_duration: float, token: int) -> void:
	await get_tree().create_timer(maxf(0.05, wave_duration - CharacterGestures.GREETING_HANDOFF_SECONDS)).timeout
	if not is_instance_valid(ap) or int(npc.get("greeting_token", 0)) != token:
		return
	if talk_duration > 0.0 and ap.current_animation == CharacterGestures.WAVE_NAME:
		ap.play("Talk", 0.18)
		await get_tree().create_timer(talk_duration + 0.12).timeout
		if not is_instance_valid(ap) or int(npc.get("greeting_token", 0)) != token:
			return
	if ap.current_animation == "Talk" or ap.current_animation == CharacterGestures.WAVE_NAME or ap.current_animation == "":
		ap.play("Idle", 0.20)

func _stage_conversation(npc: Dictionary) -> void:
	var node_val: Variant = npc.get("node", null)
	var npc_pos: Vector3 = npc.get("pos", player.position)
	if node_val is Node3D and is_instance_valid(node_val):
		var node3d := node_val as Node3D
		npc_pos = node3d.position
		var to_player := player.position - npc_pos
		to_player.y = 0.0
		if to_player.length_squared() > 0.0025:
			node3d.rotation.y = atan2(to_player.x, to_player.z)
	player.face_point(npc_pos)
	player.play_greeting()
	_play_npc_greeting(npc)
	_conversation_camera_npc = npc
	var talk_seconds := 0.0
	var anim_value: Variant = npc.get("anim_player", null)
	if anim_value is AnimationPlayer and is_instance_valid(anim_value):
		var anim := anim_value as AnimationPlayer
		if anim.has_animation("Talk"):
			talk_seconds = anim.get_animation("Talk").length
	_conversation_camera_until_msec = Time.get_ticks_msec() + int(ceil((CharacterGestures.WAVE_LENGTH + talk_seconds + 0.35) * 1000.0))

func _talk_to_street_npc(npc: Dictionary) -> void:
	var nid := String(npc.get("id", "ibu_sari"))
	var nname := String(npc.get("label_en") if _loc() == "en" else npc.get("label_id"))
	_stage_conversation(npc)
	if not _smoke_mode and _capture_path == "":
		var q := NeighborQuests.get_active_quest_for_npc(nid, _save)
		if not q.is_empty():
			_open_neighbor_quest_modal(q, npc)
			return
	var date_key := "day_%d" % int(_save.get("day", 1))
	var cur_mins := int(_save.get("game_minutes", 480))
	var res := Neighborhood.claim_tip(_save, nid, date_key, cur_mins, _cur_weather, _loc())
	_save = res["state"]
	var quote := String(res.get("quote", ""))
	if quote == "":
		var cur_tier := String(_save.get("active_tier_id", "kamar_kos"))
		quote = Neighborhood.get_reactive_greeting(nid, cur_tier, _cur_phase, _cur_weather, _loc())
	if bool(res.get("claimed", false)):
		_save["mood"] = clampi(int(_save.get("mood", 65)) + 12, 0, 100)
		_save = Retention.record_mission_progress(_save, "neighbors", 1, _today_date_str())
		_save = Retention.evaluate_badges(_save)["save"]
		var tip_rp := int(res.get("tip_rp", 0))
		_save = Settings.append_daily_log(_save, {
			"day": int(_save.get("day", 1)),
			"kind": "chat",
			"title_id": "Sapa %s" % nname,
			"title_en": "Chatted w/ %s" % nname,
			"delta_rp": tip_rp,
		})
		SaveStore.save_to_slot(_save, _active_slot)
		_play_sfx(_wav_coin)
		_spawn_float_popup(player.position + Vector3(0.0, 1.85, 0.0), "+%s  +4 XP" % I18n.format_balance(tip_rp, _loc()))
		_show_toast("%s: \"%s\" (+%s, +12 %s)" % [nname, quote, I18n.format_balance(tip_rp, _loc()), _t("Semangat", "Mood")], nid, "happy")
	else:
		_show_toast("%s: \"%s\"" % [nname, quote], nid, "neutral")
	_refresh_hud()

func _nearest_shift_npc(max_dist: float = 1.75) -> Dictionary:
	if _world_mode != "shift":
		return {}
	var best: Dictionary = {}
	var best_d := max_dist
	for npc in _shift_npcs_data:
		var n3 = npc.get("node", null)
		var pos: Vector3 = (n3 as Node3D).position if (n3 != null and is_instance_valid(n3)) else npc.get("pos", Vector3.ZERO)
		var d := Vector2(player.position.x - pos.x, player.position.z - pos.z).length()
		if d < best_d:
			best_d = d
			best = npc
	return best

func _talk_to_shift_npc(npc: Dictionary) -> void:
	var nid := String(npc.get("id", "ibu_melati"))
	var nname := String(npc.get("label_en") if _loc() == "en" else npc.get("label_id"))
	_stage_conversation(npc)
	var react := NpcRoster.get_shift_npc_reaction(nid, _loc())
	var line := String(react.get("text", _t("Semangat kerjanya ya!", "Keep up the good work!")))
	if not _chatted_shift_npcs.has(nid):
		_chatted_shift_npcs[nid] = true
		_call_state["trust"] = clampi(int(_call_state.get("trust", 60)) + int(react.get("trust", 4)), 0, 100)
		_call_state["mood"] = clampi(int(_call_state.get("mood", 60)) + int(react.get("mood", 6)), 0, 100)
		_play_sfx(_wav_coin)
		_show_toast("%s: \"%s\" (+%d Trust, +%d %s)" % [nname, line, int(react.get("trust", 4)), int(react.get("mood", 6)), _t("Semangat", "Mood")], nid, "happy")
	else:
		_play_sfx(_wav_click)
		_show_toast("%s: \"%s\"" % [nname, line], nid, "neutral")
	_refresh_hud()

func _on_player_arrived() -> void:
	if _pending_auto_chore_id != "" and _world_mode == "shift" and _active_chore_id == "":
		var target_cid := _pending_auto_chore_id
		_pending_auto_chore_id = ""
		var near := _nearest_hotspot()
		if near != null and near.chore_id == target_cid:
			_begin_nearest_chore()

func _try_tap_boost() -> void:
	if _active_chore_id == "" or _chore_boost_cd > 0.0:
		return
	var max_b := Progression.get_max_boosts_for_save(_save)
	if _chore_boosts_used >= max_b:
		return
	_chore_boosts_used += 1
	_chore_boost_cd = 0.35
	var ratio := _chore_progress / maxf(0.1, _chore_duration)
	var osc_hit := sin(_chore_progress * 5.2) * 0.5 + 0.5
	var ev := ChoreEngine.evaluate_mini_loop_hit(_active_chore_id, {}, osc_hit)
	var boost_s := Progression.get_boost_seconds_for_save(_save) * (1.6 if bool(ev.get("perfect", false)) else 1.0)
	_chore_progress += boost_s
	var sweet_bonus := int(ev.get("bonus_rp", 0))
	if sweet_bonus > 0 and not _shift.is_empty():
		_shift["earned_rp"] = int(_shift.get("earned_rp", 0)) + sweet_bonus
	_save["shift_boost_count"] = int(_save.get("shift_boost_count", 0)) + 1
	_save = Retention.record_mission_progress(_save, "boosts", 1, _today_date_str())
	if bool(ev.get("perfect", false)):
		_play_sfx(_wav_coin)
	else:
		_play_chore_foley(_active_chore_id)
	_cam_punch = maxf(_cam_punch, 0.28 if bool(ev.get("perfect", false)) else 0.22)
	if player != null:
		var hit_lbl := String(ev.get("label_en" if _loc() == "en" else "label_id", ""))
		var pop_txt := ("%s +%s" % [hit_lbl, I18n.format_balance(sweet_bonus, _loc())]) if (bool(ev.get("perfect", false)) and sweet_bonus > 0) else (hit_lbl if hit_lbl != "" else _t("+Cepat!", "+Boost!"))
		var pop_col := Color(0.45, 0.98, 0.56) if bool(ev.get("perfect", false)) else Color(0.99, 0.86, 0.28)
		_spawn_float_popup(player.position + Vector3(0.0, 1.85, 0.0), pop_txt, pop_col)
		var tool_prop := player.find_child("ChoreToolProp", true, false) as Node3D
		if tool_prop != null and tool_prop.visible:
			var tw_tool := create_tween()
			tool_prop.scale = Vector3(1.28, 1.28, 1.28)
			tw_tool.tween_property(tool_prop, "scale", Vector3.ONE, 0.14)

func _trigger_world_action() -> void:
	if _is_sleeping:
		return
	if _world_mode == "shift":
		if bool(_call_state.get("active_call", false)):
			_on_answer_call()
			return
		if _active_chore_id != "":
			_try_tap_boost()
			return
		if _near_jemuran():
			_rescue_jemuran()
			return
		if _near_clue():
			_collect_shift_clue()
			return
		if _nearest_hotspot() != null:
			_begin_nearest_chore()
			return
		var sn_shift := _nearest_shift_npc()
		if not sn_shift.is_empty():
			_talk_to_shift_npc(sn_shift)
			return
		_begin_nearest_chore()
		return
	var p := _nearest_portal()
	if p != null:
		var pid := String(p.get_meta("portal_id", ""))
		if pid == "exit_street":
			_enter_street_mode("home")
			return
		elif pid == "sleep_bed":
			_perform_sleep_recharge()
			return
		elif pid == "pray_mat":
			_trigger_prayer_action()
			return
		elif pid == "enter_home":
			_enter_home_mode()
			return
		elif pid == "enter_work":
			_start_shift()
			return
		elif pid == "portal_rongsok":
			_trigger_rongsok_action()
			return
		elif pid == "portal_herbal":
			_trigger_herbal_action()
			return
		elif pid == "enter_market":
			_enter_market_mode()
			return
		elif pid == "exit_market":
			_enter_street_mode("market")
			return
		elif pid == "enter_hall":
			_enter_hall_mode()
			return
		elif pid == "enter_warung":
			_enter_warung_mode()
			return
		elif pid == "enter_office":
			_enter_office_mode()
			return
		elif pid == "exit_office":
			_enter_street_mode("office")
			return
		elif pid == "papan_karier":
			_open_office_modal()
			return
		elif pid == "enter_posyandu":
			_enter_posyandu_mode()
			return
		elif pid == "exit_posyandu":
			_enter_street_mode("posyandu")
			return
		elif pid == "papan_tumbuh":
			_open_posyandu_modal()
			return
		elif pid == "papan_warga" or pid == "kotak_warga":
			_open_hall_modal()
			return
		elif pid == "exit_garden":
			_enter_street_mode("garden")
			return
		elif pid == "papan_taman":
			_open_garden_modal()
			return
		elif pid == "exit_warung":
			_enter_street_mode("warung")
			return
		elif pid == "buku_warung":
			_open_warung_modal()
			return
	if _world_mode == "hall":
		var hall_npc := _nearest_street_npc()
		if not hall_npc.is_empty():
			_talk_to_street_npc(hall_npc)
		else:
			_enter_street_mode("hall")
		return
	if _world_mode == "garden":
		_enter_street_mode("garden")
		return
	if _world_mode == "warung":
		_open_warung_modal()
		return
	if _world_mode == "office":
		_open_office_modal()
		return
	if _world_mode == "posyandu":
		_open_posyandu_modal()
		return
	if _world_mode == "market":
		var vendor := _nearest_street_npc()
		if not vendor.is_empty():
			_open_market_modal(vendor)
		else:
			_show_toast(_t("Dekati lapak untuk berbelanja.", "Step up to a stall to shop."))
		return
	if _world_mode == "street":
		var snpc := _nearest_street_npc()
		if not snpc.is_empty():
			_talk_to_street_npc(snpc)
			return
		_enter_home_mode()
	elif _world_mode == "home":
		_enter_street_mode("home")

func _begin_nearest_chore() -> void:
	if not _in_shift or _active_chore_id != "":
		return
	var hs := _nearest_hotspot()
	if hs == null:
		_show_toast(_t("Dekati lingkaran hijau untuk mengerjakan tugas.", "Walk near a green ring to start a chore."))
		return
	var cfg: Dictionary = ChoreEngine.CHORES[hs.chore_id]
	if int(_shift.get("energy", 0)) < int(cfg["energy"]):
		_show_toast(_t("Energi habis! Selesaikan shift atau istirahat.", "Low energy! Finish shift to rest."))
		return
	var skill_key := String(cfg["skill"])
	var sk_xp := int(_save.get("skill_xp", {}).get(skill_key, 0))
	var sk_lvl := Progression.skill_level_from_xp(sk_xp)
	var cur_mood := int(_call_state.get("mood", 60))
	_active_chore_id = hs.chore_id
	_chore_duration = ChoreEngine.effective_duration(hs.chore_id, sk_lvl, cur_mood)
	_chore_progress = 0.0
	_chore_boosts_used = 0
	_chore_boost_cd = 0.0
	player.set_cleaning(true)
	StreetPatrols.sync_chore_tool(player, String(ChoreEngine.CHORE_TOOLS.get(_active_chore_id, "broom")))
	_play_chore_foley(_active_chore_id)

func _finish_active_chore() -> void:
	var cid := _active_chore_id
	_active_chore_id = ""
	player.set_cleaning(false)
	StreetPatrols.sync_chore_tool(player, "")
	var tier := CareerTiers.get_tier(String(_save.get("active_tier_id", "kamar_kos")))
	var pay_mult := float(tier.get("pay_multiplier", 1.0))
	var cfg: Dictionary = ChoreEngine.CHORES[cid]
	var sk_lvl := Progression.skill_level_from_xp(int(_save.get("skill_xp", {}).get(String(cfg["skill"]), 0)))
	var res := ChoreEngine.complete_chore(_shift, cid, pay_mult, sk_lvl)
	if res["ok"]:
		_shift = res["shift"]
		_save = Retention.record_mission_progress(_save, "chores", 1, _today_date_str())
		var ev_xp_mult := float(_shift_event.get("xp_mult", 1.0))
		if ev_xp_mult > 1.0:
			var extra_xp := int(round(float(res["xp_gain"]) * (ev_xp_mult - 1.0)))
			_shift["xp_earned"] = int(_shift.get("xp_earned", 0)) + extra_xp
		var ev_e_mult := float(_shift_event.get("energy_mult", 1.0))
		if ev_e_mult < 1.0:
			var saved_e := int(round(float(cfg["energy"]) * (1.0 - ev_e_mult)))
			_shift["energy"] = mini(int(_shift.get("max_energy", 100)), int(_shift.get("energy", 0)) + saved_e)
		var boost_rp := 0
		if _chore_boosts_used >= 2:
			boost_rp = ChoreEngine.TAP_BOOST_BONUS_RP
			_shift["earned_rp"] = int(_shift.get("earned_rp", 0)) + boost_rp
		_call_state = MajikanCall.consume_chore_mood(_call_state, 6)
		for c in hotspots_root.get_children():
			if c is ChoreHotspotScene and c.chore_id == cid:
				c.mark_completed()
		_play_sfx(_wav_coin)
		var total_c_rp := int(res["payout_rp"]) + boost_rp
		var popup_txt := "+%s  +%d XP%s" % [I18n.format_balance(total_c_rp, _loc()), int(res["xp_gain"]), " ⚡" if boost_rp > 0 else ""]
		_spawn_float_popup(player.position + Vector3(0.0, 1.85, 0.0), popup_txt)
		_burst_chore_sparkles(player.position)
		_cam_punch = 0.24
		_show_toast(popup_txt)
		for npc in _shift_npcs_data:
			var n3d = npc.get("node", null)
			if n3d != null and is_instance_valid(n3d):
				var to_p := Vector2(player.position.x - (n3d as Node3D).position.x, player.position.z - (n3d as Node3D).position.z)
				if to_p.length() > 0.05 and to_p.length() < 4.5:
					(n3d as Node3D).rotation.y = atan2(to_p.x, to_p.y)
		if ChoreEngine.is_shift_complete(_shift):
			player.play_celebrate()
			_play_sfx(_wav_fanfare)
			_show_toast(_t("Semua tugas beres! Tekan Selesai Shift untuk gajian.", "All chores done! Tap End Shift to collect pay."))
			if int(_save.get("tutorial_step", 0)) < 3:
				_save = WishlistStory.advance_tutorial(_save, 3)
				SaveStore.save_to_slot(_save, _active_slot)
	_refresh_hud()

func _finish_shift() -> void:
	if not _in_shift:
		return
	var final_clean_pct := ChoreEngine.compute_room_cleanliness(_shift)
	_clear_shift_events()
	var prev_lv := Progression.level_from_xp(int(_save.get("xp", 0)))
	var prev_xp := int(_save.get("xp", 0))
	var res := Progression.settle_shift(_save, _shift, _call_state)
	if not res["ok"]:
		return
	res["clean_pct"] = final_clean_pct
	_save = res["save"]
	_shift = res["shift"]
	if bool(res.get("aborted", false)):
		_live_track("shift_aborted", {
			"tier": String(_save.get("active_tier_id", "")),
			"employer": String(_save.get("active_profile_id", "")),
			"day": int(_save.get("day", 1)),
		})
		SaveStore.save_to_slot(_save, _active_slot)
		_enter_street_mode("shift")
		_show_toast(_t("Belum ada tugas selesai — shift dibatalkan (tanpa bayaran).", "No chores completed — shift cancelled (no pay)."))
		return
	var settled_shift: Dictionary = res.get("shift", {})
	_live_track("shift_completed", {
		"tier": String(_save.get("active_tier_id", "")),
		"employer": String(_save.get("active_profile_id", "")),
		"day": maxi(1, int(_save.get("day", 1)) - 1),
		"payout_rp": int(res.get("payout_rp", 0)),
		"xp": int(res.get("xp_gained", 0)),
		"fired": bool(res.get("fired", false)),
		"clean_pct": int(round(final_clean_pct * 100.0)),
		"chores_done": (settled_shift.get("completed_ids", []) as Array).size(),
	})
	var shift_summary := {
		"aborted": bool(res.get("aborted", false)),
		"fired": bool(res.get("fired", false)),
		"final_mood": int(_call_state.get("mood", 60)),
		"penalties_rp": int(_call_state.get("penalties_rp", 0)),
	}
	var prev_chs: Array = (_save.get("unlocked_challenges", []) as Array).duplicate()
	_save = Progression.evaluate_shift_quality_challenges(_save, shift_summary)
	for n_ch in (_save.get("unlocked_challenges", []) as Array):
		if not (n_ch in prev_chs):
			_show_toast(_t("Tantangan Karir Terbuka: %s!" % n_ch, "Career Challenge Met: %s!" % n_ch), "player", "happy")
	var ev_bonus_rp := 0
	if not bool(res.get("fired", false)):
		_save = Retention.record_mission_progress(_save, "shifts", 1, _today_date_str())
		var ev_pm := float(_shift_event.get("pay_mult", 1.0))
		if ev_pm > 1.0:
			ev_bonus_rp += int(round(float(res.get("payout_rp", 0)) * (ev_pm - 1.0)))
		ev_bonus_rp += int(_shift_event.get("flat_bonus_rp", 0))
		if ev_bonus_rp > 0:
			_save["balance_rp"] = int(_save.get("balance_rp", 0)) + ev_bonus_rp
			_save["total_earnings_rp"] = int(_save.get("total_earnings_rp", 0)) + ev_bonus_rp
			res["payout_rp"] = int(res.get("payout_rp", 0)) + ev_bonus_rp
	var bg_eval := Retention.evaluate_badges(_save)
	_save = bg_eval["save"]
	for nb in (bg_eval.get("newly_unlocked", []) as Array):
		var b_lbl := String(nb.get("label_en" if _loc() == "en" else "label_id", ""))
		_show_toast(_t("Lencana Baru: %s (+25 XP)!" % b_lbl, "New Badge: %s (+25 XP)!" % b_lbl), "player", "happy")
	_save = Settings.append_daily_log(_save, {
		"day": int(_save.get("day", 1)) - 1,
		"kind": "fired" if bool(res.get("fired", false)) else "shift",
		"title_id": "Dipecat di shift" if bool(res.get("fired", false)) else "Shift selesai",
		"title_en": "Fired on shift" if bool(res.get("fired", false)) else "Shift completed",
		"delta_rp": int(res.get("payout_rp", 0)),
	})
	if not bool(res.get("aborted", false)):
		var prof_id := String(_save.get("active_profile_id", "ibu_kos_melati"))
		var s_rev := MajikanReviews.generate_shift_review(prof_id, int(_call_state.get("mood", 60)), final_clean_pct, int(_save.get("day", 1)), _loc())
		var r_list: Array = (_save.get("employer_reviews", []) as Array).duplicate()
		r_list.push_front(s_rev)
		while r_list.size() > 10:
			r_list.pop_back()
		_save["employer_reviews"] = r_list
	if int(_save.get("tutorial_step", 0)) < 4:
		_save = WishlistStory.advance_tutorial(_save, 4)
	SaveStore.save_to_slot(_save, _active_slot)
	var new_lv := Progression.level_from_xp(int(_save.get("xp", 0)))
	_pending_story_tier = WishlistStory.get_newly_unlocked_chapter_tier(prev_xp, int(_save.get("xp", 0)), _save)
	if _pending_story_tier == "":
		# A tier has two chapters: the arrival chapter and a quieter second beat.
		# After the next shift, queue that second beat (or any unread tier chapter).
		var active_story_tid := String(_save.get("active_tier_id", "kamar_kos"))
		if not WishlistStory.get_unseen_chapter(_save, active_story_tid).is_empty():
			_pending_story_tier = active_story_tid
	_pending_level_unlocks = Progression.get_xp_unlocks(prev_xp, int(_save.get("xp", 0)), _loc()) if new_lv > prev_lv else []
	if new_lv > prev_lv:
		_play_sfx(_wav_fanfare)
	else:
		_play_sfx(_wav_coin)
	_enter_home_mode()
	var tier := CareerTiers.get_tier(String(_save.get("active_tier_id", "kamar_kos")))
	if Progression.should_collect_weekly_rent(_save, tier):
		_open_rent_modal(res, new_lv if new_lv > prev_lv else 0)
	elif new_lv > prev_lv:
		_open_levelup_modal(new_lv, res)
	else:
		_open_summary_modal(res)
	if not bool(tier.get("live_in_room_provided", false)) and int(_save.get("day", 1)) in [5, 6]:
		var rent_fmt := I18n.format_balance(120000, _loc())
		_show_toast(_t("Ingat: Sewa kos %s jatuh tempo Hari 7!" % rent_fmt, "Reminder: %s kos rent due on Day 7!" % rent_fmt))

func _process(delta: float) -> void:
	if _title_hero_light != null:
		_title_hero_light.visible = _title_wrap != null and _title_wrap.visible
		if _title_hero_light.visible and player != null:
			_title_hero_light.position = player.position + Vector3(-0.65, 1.65, 1.35)
	if _practice_active:
		_process_practice(delta)
	if _capture_path != "" and not _captured:
		_frame_cnt += 1
		if _frame_cnt >= 4:
			_captured = true
			call_deferred("_do_capture")

	if _toast_timer > 0.0:
		_toast_timer -= delta
		if _toast_timer <= 0.0 and _toast_panel != null:
			_toast_panel.visible = false

	if _cur_weather == "hujan":
		_wet_ground_timer = 30.0
	elif _wet_ground_timer > 0.0:
		_wet_ground_timer = maxf(0.0, _wet_ground_timer - delta)

	if _world_mode == "street" and _puddle_nodes.size() > 0:
		var show_puddles := (_cur_weather == "hujan" or _wet_ground_timer > 0.0)
		for p in _puddle_nodes:
			if is_instance_valid(p):
				p.visible = show_puddles

	if _chore_boost_cd > 0.0:
		_chore_boost_cd = maxf(0.0, _chore_boost_cd - delta)

	if _float_popups.size() > 0:
		for fi in range(_float_popups.size() - 1, -1, -1):
			var fp: Dictionary = _float_popups[fi]
			var pop: Control = fp["node"]
			fp["elapsed"] = float(fp["elapsed"]) + delta
			var ratio := float(fp["elapsed"]) / float(fp["dur"])
			if not is_instance_valid(pop) or ratio >= 1.0:
				if is_instance_valid(pop):
					pop.queue_free()
				_float_popups.remove_at(fi)
			else:
				pop.position.y = float(fp["start_y"]) - ratio * 46.0
				pop.modulate.a = clampf(1.0 - ratio * 0.9, 0.0, 1.0)

	if _footstep_cd > 0.0:
		_footstep_cd = maxf(0.0, _footstep_cd - delta)
	if not _muted and not _smoke_mode and _audio_unlocked and _active_chore_id == "" and player.velocity.length() > 0.5 and _footstep_cd <= 0.0:
		_footstep_cd = player.walk_footstep_interval() if player != null and player.has_method("walk_footstep_interval") else 0.36
		if _step_player != null:
			var want_wet_step := ((_world_mode == "street" or _world_mode == "market" or _world_mode == "garden") and (_cur_weather == "hujan" or _wet_ground_timer > 0.0))
			var target_step := _wav_step_wet if (want_wet_step and _wav_step_wet != null) else _wav_step
			if _step_player.stream != target_step:
				_step_player.stream = target_step
			if _step_player.stream != null:
				_step_player.play()

	var ui_cover := _practice_active or (_title_wrap != null and _title_wrap.visible) or (_onboarding_wrap != null and _onboarding_wrap.visible) or (_modal_backdrop != null and _modal_backdrop.visible) or (_dialogue_bar != null and _dialogue_bar.visible) or (_phone_os_wrap != null and _phone_os_wrap.visible)
	_update_adaptive_music(ui_cover)
	if _audio_unlocked and not _muted and not _smoke_mode and not _photo_mode and not ui_cover and bool(_save.get("onboarding_done", false)):
		_ambient_foley_timer -= delta
		if _ambient_foley_timer <= 0.0:
			_ambient_foley_timer = randf_range(12.0, 22.0)
			_play_ambient_one_shot()
	if (_world_mode == "street" or _world_mode == "market" or _world_mode == "garden") and not ui_cover:
		_cat_ambient_timer -= delta
		if _cat_ambient_timer <= 0.0:
			_cat_ambient_timer = randf_range(45.0, 75.0)
			_play_sfx(_wav_cat)
	if (_world_mode == "street" or _world_mode == "market" or _world_mode == "hall" or _world_mode == "warung") and not ui_cover and not _photo_mode and not _is_sleeping and not _emote_open:
		_small_talk_cd -= delta
		if _small_talk_cd <= 0.0:
			_small_talk_cd = _try_ambient_small_talk()
	if _spotlight_wrap != null and _spotlight_wrap.visible and _spotlight_hand != null:
		_spotlight_t += delta * 5.0
		_spotlight_hand.position.y = _spotlight_hand_base_pos.y + sin(_spotlight_t) * 6.0
	if not ui_cover and bool(_save.get("onboarding_done", false)):
		var prev_orders: Array = _save.get("courier_orders", [])
		if not prev_orders.is_empty():
			_save = Progression.tick_courier_orders(_save, delta)
			_refresh_courier_toast()
		_clock_accum += delta * 2.0
		if _clock_accum >= 1.0:
			var step_m := int(_clock_accum)
			_clock_accum -= float(step_m)
			var prev_m := int(_save.get("game_minutes", 360))
			var cur_m := mini(1439, prev_m + step_m)
			if cur_m != prev_m:
				_save["game_minutes"] = cur_m
				var cur_day := int(_save.get("day", 1))
				var trig := LifeRhythm.check_prayer_trigger(prev_m, cur_m, int(_save.get("prayed_day", cur_day)), cur_day, _save.get("prayed_today", []), bool(_save.get("prayer_reminders", true)))
				if bool(trig.get("triggered", false)):
					_last_prayer_id = String(trig["id"])
					_play_sfx(_wav_coin)
					var p_lbl := String(trig["label_en" if _loc() == "en" else "label_id"])
					if _last_prayer_id == "maghrib" and LifeRhythm.get_season(cur_day) == "ramadhan":
						_show_toast(_t("Adzan Maghrib! Waktunya Sholat & Buka Puasa Takjil (Menu / Sajadah).", "Maghrib time! Time to pray & break fast (Menu / Prayer Mat)."), "player", "happy")
					else:
						_show_toast(_t("Waktu Sholat %s tiba! (+12 Mood lewat Menu/Kamar)" % p_lbl, "%s prayer time! (+12 Mood via Menu/Room)" % p_lbl), "player", "happy")
				elif LifeRhythm.is_late_night(cur_m) and _late_night_warned_day != cur_day:
					_late_night_warned_day = cur_day
					_show_toast(_t("Sudah larut malam (21:30)! Pulang ke kamar & Tidur di Kasur.", "Late night (21:30)! Head back & sleep in your bed."))
				if LifeRhythm.get_phase_from_minutes(cur_m) != _cur_phase:
					_refresh_atmosphere()
				if _lbl_meta != null:
					_lbl_meta.text = _format_meta_clock()

	if _title_wrap != null and _title_wrap.visible:
		_update_title_camera(delta)
		return

	# Smooth camera follow (or close-up turntable framing during Onboarding!)
	if _onboarding_wrap != null and _onboarding_wrap.visible:
		var ob_vp := get_viewport().get_visible_rect().size
		var ob_is_port := ob_vp.x < ob_vp.y
		var ob_fov := 62.0 if ob_is_port else 48.0
		cam.fov = lerpf(cam.fov, ob_fov, minf(1.0, delta * 8.0))
		var ob_cam_target := player.position + (Vector3(-0.18, 1.34, 2.38) if ob_is_port else Vector3(1.18, 1.24, 1.88))
		var ob_look_target := player.position + (Vector3(0.0, 0.62, 0.0) if ob_is_port else Vector3(0.32, 0.88, -0.35))
		cam.position = cam.position.lerp(ob_cam_target, minf(1.0, delta * 6.0))
		cam.look_at(ob_look_target, Vector3.UP)
		return

	if _reduce_motion_enabled():
		_cam_punch = 0.0
	elif _cam_punch > 0.0:
		_cam_punch = maxf(0.0, _cam_punch - delta * 1.45)

	var conversation_allowed := _conversation_camera_allowed()
	_conversation_camera_blend = move_toward(_conversation_camera_blend, 1.0 if conversation_allowed else 0.0, delta * CONVERSATION_CAM_BLEND_RATE)
	if conversation_allowed:
		var conversation_pose := _conversation_camera_pose()
		if not conversation_pose.is_empty():
			_conversation_cam_pos = conversation_pose["position"]
			_conversation_cam_look = conversation_pose["look"]
			_conversation_cam_fov = float(conversation_pose["fov"])

	var hero_allowed := _home_hero_camera_allowed()
	if hero_allowed:
		_home_idle_seconds += delta
	else:
		_home_idle_seconds = 0.0
	var hero_target := 1.0 if _home_idle_seconds >= HOME_HERO_IDLE_SECONDS else 0.0
	_home_hero_blend = lerpf(_home_hero_blend, hero_target, 1.0 - exp(-1.8 * delta))
	var cam_offset := ArtAtmosphere.get_camera_offset("street" if _world_mode == "market" or _world_mode == "garden" else _world_mode)
	if _world_mode == "home":
		cam_offset = cam_offset.lerp(HOME_HERO_CAM_OFFSET, _home_hero_blend)
	cam_offset *= (1.0 - _cam_punch * 0.14)
	var cam_target := player.position + cam_offset
	var cam_look_target := player.position + Vector3(0.0, 0.80, -0.35)
	var cam_fov_target := GAMEPLAY_FOV
	if _world_mode == "home":
		cam_look_target = player.position + Vector3(0.0, 0.80, -0.35).lerp(Vector3(0.0, 0.84, -0.31), _home_hero_blend)
		cam_fov_target = lerpf(GAMEPLAY_FOV, HOME_HERO_FOV, _home_hero_blend)
	if _conversation_camera_blend > 0.001:
		cam_target = cam_target.lerp(_conversation_cam_pos, _conversation_camera_blend)
		cam_look_target = cam_look_target.lerp(_conversation_cam_look, _conversation_camera_blend)
		cam_fov_target = lerpf(cam_fov_target, _conversation_cam_fov, _conversation_camera_blend)
	cam.position = cam.position.lerp(cam_target, minf(1.0, delta * 5.0))
	cam.fov = lerpf(cam.fov, cam_fov_target, minf(1.0, delta * 6.0))
	cam.look_at(cam_look_target, Vector3.UP)
	var conversation_cover := _conversation_camera_blend > 0.35

	if _world_mode == "home" and _fan_blades.size() > 0 and ("kipas_angin" in _save.get("unlocked_kos_upgrades", [])):
		for fb in _fan_blades:
			if is_instance_valid(fb):
				(fb as Node3D).rotate_z(delta * 5.5)

	if _world_mode == "street" and _traffic_items.size() > 0:
		StreetTraffic.step_vehicles(_traffic_items, delta, player.position)
		for ti in range(mini(_traffic_items.size(), _traffic_nodes.size())):
			var tn: Node3D = _traffic_nodes[ti]
			if is_instance_valid(tn):
				StreetTraffic.sync_vehicle_node(tn, _traffic_items[ti], _cur_phase == "malam")

	if (_world_mode == "street" or _world_mode == "market" or _world_mode == "hall" or _world_mode == "warung") and _street_npcs_data.size() > 0:
		StreetPatrols.step_patrols(_street_npcs_data, _street_cfg, player.position, delta, _cur_weather == "hujan")
	_update_character_gaze()

	var np := _nearest_portal()
	var sn := _nearest_street_npc()
	var modal_cover := _modal_backdrop != null and _modal_backdrop.visible
	# Wayfinding Label3D fade: hide during UI overlays/dialogue/phone/spotlight, overlapping player, or when _world_prompt announces the portal
	var hide_labels := ui_cover or modal_cover or conversation_cover or _emote_open or (_dialogue_bar != null and _dialogue_bar.visible) or (_phone_os_wrap != null and _phone_os_wrap.visible) or (_spotlight_wrap != null and _spotlight_wrap.visible)
	for pnode in _portal_nodes:
		if is_instance_valid(pnode):
			var p_lbl3d := pnode.find_child("_Label3D", false, false) as Label3D
			if p_lbl3d != null:
				var pdist: float = (pnode as Node3D).position.distance_to(player.position)
				p_lbl3d.visible = (not hide_labels) and pnode != np and pdist >= 0.85 and pdist <= 3.2
	for s_npc in _street_npcs_data:
		var sn_node = s_npc.get("node", null)
		if sn_node != null and is_instance_valid(sn_node):
			var n_lbl3d := sn_node.find_child("_Label3D", false, false) as Label3D
			if n_lbl3d != null:
				n_lbl3d.visible = (not hide_labels) and sn_node.position.distance_to(player.position) <= 3.2

	var show_key := _input_mode == "keyboard"
	if _photo_mode or ui_cover or modal_cover or conversation_cover or _emote_open or (_dialogue_bar != null and _dialogue_bar.visible) or (_phone_os_wrap != null and _phone_os_wrap.visible):
		if _world_prompt != null:
			_world_prompt.visible = false
	elif not _in_shift:
		if _world_prompt != null:
			if np != null and not cam.is_position_behind(np.global_position):
				var p_lbl := String(np.get_meta("label_en" if _loc() == "en" else "label_id", ""))
				var pk := "p:" + p_lbl + ":" + str(show_key)
				if pk != _last_prompt_key:
					_last_prompt_key = pk
					_world_prompt.text = Atmosphere.format_action_prompt(p_lbl, _loc(), show_key, _input_mode)
				_position_world_prompt(np.global_position + Vector3(0.0, 0.72, 0.0))
				_world_prompt.visible = true
				var short_lbl := p_lbl.split(" ")[0] if p_lbl.length() > 8 else p_lbl
				if _last_dock_action_key != short_lbl:
					_last_dock_action_key = short_lbl
					_set_dock_label("action", short_lbl)
			elif not sn.is_empty():
				var npos: Vector3 = sn.get("pos", Vector3.ZERO)
				if not cam.is_position_behind(npos):
					var n_lbl := String(sn.get("label_en") if _loc() == "en" else sn.get("label_id"))
					var nk := "s:" + n_lbl + ":" + str(show_key)
					if nk != _last_prompt_key:
						_last_prompt_key = nk
						var prompt_lbl := ""
						if _world_mode == "market":
							prompt_lbl = _t("Beli di %s" % n_lbl, "Shop at %s" % n_lbl)
						elif _world_mode == "warung":
							prompt_lbl = _t("Buku Warung · %s" % n_lbl, "Warung Ledger · %s" % n_lbl)
						else:
							prompt_lbl = "%s %s" % [_t("Ngobrol:", "Chat:"), n_lbl]
						_world_prompt.text = Atmosphere.format_action_prompt(prompt_lbl, _loc(), show_key, _input_mode)
					_position_world_prompt(npos + Vector3(0.0, 1.55, 0.0))
					_world_prompt.visible = true
					var chat_lbl := _t("Belanja", "Shop") if _world_mode == "market" or _world_mode == "warung" else _t("Ngobrol", "Chat")
					if _last_dock_action_key != chat_lbl:
						_last_dock_action_key = chat_lbl
						_set_dock_label("action", chat_lbl)
				else:
					_world_prompt.visible = false
			else:
				_world_prompt.visible = false
				var idle_lbl := _t("Masuk", "Enter") if _world_mode == "street" else (_t("Belanja", "Shop") if _world_mode == "market" or _world_mode == "warung" else (_t("Karier", "Career") if _world_mode == "office" else (_t("Tumbuh", "Growth") if _world_mode == "posyandu" else _t("Keluar", "Outside"))))
				if _last_dock_action_key != idle_lbl:
					_last_dock_action_key = idle_lbl
					_set_dock_label("action", idle_lbl)
		return

	_shift_elapsed_s += delta
	var next_phase := Atmosphere.get_phase(_world_mode, int(_save.get("day", 1)), _shift_elapsed_s)
	if next_phase != _cur_phase:
		_refresh_atmosphere()
	_lbl_meta.text = _format_meta_clock()

	# Highlight nearest chore & float world prompt
	var near := _nearest_hotspot()
	for c in hotspots_root.get_children():
		if c is ChoreHotspotScene:
			c.set_highlighted(c == near)
	if _world_prompt != null:
		if _photo_mode or ui_cover or modal_cover or conversation_cover or (_dialogue_bar != null and _dialogue_bar.visible) or (_phone_os_wrap != null and _phone_os_wrap.visible):
			_world_prompt.visible = false
		elif _near_jemuran() and _active_chore_id == "" and not cam.is_position_behind(_jemuran_node.global_position):
			var j_sec := int(ceil(float(_jemuran_state.get("remaining_s", 0.0))))
			var j_lbl := _t("Selamatkan Jemuran! (%dd)" % j_sec, "Save Laundry! (%ds)" % j_sec)
			_last_prompt_key = "j:" + str(j_sec)
			_world_prompt.text = Atmosphere.format_action_prompt(j_lbl, _loc(), show_key, _input_mode)
			_position_world_prompt(_jemuran_node.global_position + Vector3(0.0, 0.95, 0.0))
			_world_prompt.visible = true
			var j_btn_lbl := _t("Jemuran", "Rescue")
			if _last_dock_action_key != j_btn_lbl:
				_last_dock_action_key = j_btn_lbl
				_set_dock_label("action", j_btn_lbl)
		elif _near_clue() and _active_chore_id == "" and not cam.is_position_behind(_clue_node.global_position):
			var cl_lbl := _t("Periksa Jejak Cerita", "Inspect Clue")
			var clk := "cl:" + cl_lbl + ":" + str(show_key)
			if clk != _last_prompt_key:
				_last_prompt_key = clk
				_world_prompt.text = Atmosphere.format_action_prompt(cl_lbl, _loc(), show_key, _input_mode)
			_position_world_prompt(_clue_node.global_position + Vector3(0.0, 0.45, 0.0))
			_world_prompt.visible = true
			var cl_btn_lbl := _t("Periksa", "Inspect")
			if _last_dock_action_key != cl_btn_lbl:
				_last_dock_action_key = cl_btn_lbl
				_set_dock_label("action", cl_btn_lbl)
		elif near != null and _active_chore_id == "" and not cam.is_position_behind(near.global_position):
			var w_lbl: String = near.label_en if _loc() == "en" else near.label_id
			var wk := "c:" + w_lbl + ":" + str(show_key)
			if wk != _last_prompt_key:
				_last_prompt_key = wk
				_world_prompt.text = Atmosphere.format_action_prompt(w_lbl, _loc(), show_key, _input_mode)
			_position_world_prompt(near.global_position + Vector3(0.0, 0.65, 0.0))
			_world_prompt.visible = true
			var ch_lbl := _t("Kerjakan", "Chore")
			if _last_dock_action_key != ch_lbl:
				_last_dock_action_key = ch_lbl
				_set_dock_label("action", ch_lbl)
		elif _active_chore_id == "":
			var sn_sh := _nearest_shift_npc()
			if not sn_sh.is_empty():
				var sh_pos: Vector3 = sn_sh.get("pos", Vector3.ZERO)
				if not cam.is_position_behind(sh_pos):
					var sh_lbl := String(sn_sh.get("label_en") if _loc() == "en" else sn_sh.get("label_id"))
					var shk := "sh:" + sh_lbl + ":" + str(show_key)
					if shk != _last_prompt_key:
						_last_prompt_key = shk
						_world_prompt.text = Atmosphere.format_action_prompt("%s %s" % [_t("Sapa:", "Greet:"), sh_lbl], _loc(), show_key, _input_mode)
					_position_world_prompt(sh_pos + Vector3(0.0, 1.55, 0.0))
					_world_prompt.visible = true
					var gr_lbl := _t("Sapa", "Greet")
					if _last_dock_action_key != gr_lbl:
						_last_dock_action_key = gr_lbl
						_set_dock_label("action", gr_lbl)
				else:
					_world_prompt.visible = false
			else:
				_world_prompt.visible = false
				var ch_idle := _t("Kerjakan", "Chore")
				if _last_dock_action_key != ch_idle:
					_last_dock_action_key = ch_idle
					_set_dock_label("action", ch_idle)
		else:
			_world_prompt.visible = false
			var max_b_dock := Progression.get_max_boosts_for_save(_save)
			var fast_lbl := _t("Cepat! %d/%d" % [_chore_boosts_used, max_b_dock], "Fast! %d/%d" % [_chore_boosts_used, max_b_dock])
			if _last_dock_action_key != fast_lbl:
				_last_dock_action_key = fast_lbl
				_set_dock_label("action", fast_lbl)

	# Active chore progress
	if _active_chore_id != "":
		if not ui_cover and not modal_cover:
			_chore_progress += delta
		_chore_bar_wrap.visible = true
		_bar_chore.max_value = _chore_duration
		_bar_chore.value = _chore_progress
		if not ChoreEngine.CHORES.has(_active_chore_id):
			return
		var cfg: Dictionary = ChoreEngine.CHORES[_active_chore_id]
		var ratio_bar := _chore_progress / maxf(0.1, _chore_duration)
		for hs_m in hotspots_root.get_children():
			if hs_m is ChoreHotspotScene and hs_m.chore_id == _active_chore_id:
				hs_m.set_progress(ratio_bar)
		var osc_now := sin(_chore_progress * 5.2) * 0.5 + 0.5
		var hit_eval := ChoreEngine.evaluate_mini_loop_hit(_active_chore_id, {}, osc_now)
		var is_sweet_now := bool(hit_eval.get("perfect", false))
		var max_b_hint := Progression.get_max_boosts_for_save(_save)
		var tap_hint := ""
		if _chore_boosts_used < max_b_hint:
			if is_sweet_now:
				tap_hint = _t("  ★ PAS! Ketuk!", "  ★ SWEET SPOT!")
			else:
				tap_hint = _t("  [Tekan E = Cepat!]", "  [Press E = Boost!]") if show_key else _t("  [Ketuk = Cepat!]", "  [Tap = Boost!]")
		else:
			tap_hint = "  ⚡"
		_lbl_chore_prog.text = "%s%s" % [String(cfg["label_en"] if _loc() == "en" else cfg["label_id"]), tap_hint]
		if _chore_progress >= _chore_duration:
			_chore_bar_wrap.visible = false
			_finish_active_chore()
	else:
		_chore_bar_wrap.visible = false

	if _clue_node != null and is_instance_valid(_clue_node):
		_clue_node.rotation.y += delta * 2.2
	if _jemuran_node != null and is_instance_valid(_jemuran_node):
		_jemuran_node.scale = Vector3.ONE * (1.0 + sin(_shift_elapsed_s * 7.0) * 0.08)

	if _in_shift and _shift_npcs_data.size() > 0:
		HouseholdSchedules.step_shift_npcs(_shift_npcs_data, player.position, delta, ui_cover or modal_cover)

	if _in_shift and not ui_cover and not bool(_call_state.get("fired", false)):
		var tier_id_j := String(_save.get("active_tier_id", "kamar_kos"))
		var done_j := (_shift.get("completed_ids", []) as Array).size()
		var tot_j := (_shift.get("assigned_ids", []) as Array).size()
		if not _jemuran_triggered_shift and JemuranEvent.should_trigger(tier_id_j, _shift_elapsed_s, _jemuran_triggered_shift, done_j, tot_j):
			_jemuran_triggered_shift = true
			var jpos := JemuranEvent.get_stage_pos(tier_id_j)
			_jemuran_state = JemuranEvent.create_state(jpos)
			_spawn_jemuran_marker(jpos)
			_play_sfx(_wav_thunder)
			_cam_punch = 0.25
			_show_toast(_t("⚡ GUNTUR! Jemuran mau kehujanan — lari ke teras & selamatkan (15d)!", "⚡ THUNDER! Laundry outside is about to get soaked — rescue it (15s)!"), "player", "worried")
		elif bool(_jemuran_state.get("active", false)):
			_jemuran_state = JemuranEvent.tick_state(_jemuran_state, delta)
			if bool(_jemuran_state.get("failed", false)):
				if _jemuran_node != null and is_instance_valid(_jemuran_node):
					_jemuran_node.queue_free()
				_jemuran_node = null
				_call_state["mood"] = maxi(0, int(_call_state.get("mood", 60)) - 6)
				_call_state["trust"] = maxi(0, int(_call_state.get("trust", 60)) - 5)
				_play_sfx(_wav_buzz)
				_show_toast(_t("Yah! Jemuran keburu kehujanan (-5 Trust).", "Oh no! Laundry got soaked in the rain (-5 Trust)."), "player", "worried")
		var blocked_dil := ui_cover or modal_cover or bool(_call_state.get("active_call", false)) or bool(_jemuran_state.get("active", false)) or not _active_chore_id.is_empty()
		if not _smoke_mode and _capture_path == "" and HouseholdDilemmas.should_trigger(tier_id_j, _shift_elapsed_s, _dilemma_triggered_shift, done_j, blocked_dil):
			_dilemma_triggered_shift = true
			_open_dilemma_modal(HouseholdDilemmas.pick_for_tier(tier_id_j, _save))

	# Majikan call & distraction loop (active strictly during shifts, never on Title/Home/Modals!)
	if _in_shift and not ui_cover and bool(_call_state.get("active_call", false)):
		var prev_warn := int(_call_state.get("warnings", 0))
		_call_state = MajikanCall.tick_call(_call_state, delta)
		if not bool(_call_state.get("active_call", false)) and int(_call_state.get("warnings", 0)) > prev_warn:
			_play_sfx(_wav_buzz)
			var w_txt := String(_call_state.get("last_warning_text_en" if _loc() == "en" else "last_warning_text", ""))
			_show_toast(w_txt)
			if bool(_call_state.get("fired", false)):
				_finish_shift()
				return
			_refresh_hud()
			return
		_refresh_call_banner()
	elif _in_shift and not ui_cover and not bool(_call_state.get("fired", false)):
		_call_cooldown -= delta
		if _call_cooldown <= 0.0:
			_call_cooldown = 16.0
			var reason := _t("Tolong bantu cek pintu depan sebentar!", "Please check the front gate right now!")
			_call_state = MajikanCall.start_call(_call_state, reason)
			_play_sfx(_wav_ring)
			_refresh_hud()

func _refresh_dialogue_hint() -> void:
	if _dlg_next == null:
		return
	if _input_mode == "gamepad":
		_dlg_next.text = _t("A: LANJUT ▸", "A: CONTINUE ▸")
	elif _input_mode == "touch":
		_dlg_next.text = _t("KETUK UNTUK LANJUT ▸", "TAP TO CONTINUE ▸")
	else:
		_dlg_next.text = _t("SPASI / KLIK UNTUK LANJUT ▸", "SPACE / CLICK TO CONTINUE ▸")

func _input(event: InputEvent) -> void:
	var mode := _input_mode
	if event is InputEventJoypadButton:
		if event.pressed:
			mode = "gamepad"
	elif event is InputEventJoypadMotion:
		if absf(event.axis_value) >= 0.45:
			mode = "gamepad"
	elif event is InputEventKey:
		if event.pressed:
			mode = "keyboard"
	elif event is InputEventScreenTouch or event is InputEventScreenDrag:
		mode = "touch"
	if mode != _input_mode:
		_input_mode = mode
		_last_prompt_key = ""
		if _dialogue_bar != null and _dialogue_bar.visible:
			_refresh_dialogue_hint()
		_refresh_hud()

func _is_world_action_event(event: InputEvent) -> bool:
	if event is InputEventKey:
		return event.pressed and event.keycode in [KEY_E, KEY_SPACE]
	if event is InputEventJoypadButton:
		return event.pressed and event.button_index == JOY_BUTTON_A
	return false

func _is_dialogue_advance_event(event: InputEvent) -> bool:
	if event is InputEventKey:
		return event.pressed and event.keycode in [KEY_E, KEY_SPACE, KEY_ENTER, KEY_KP_ENTER]
	if event is InputEventJoypadButton:
		return event.pressed and event.button_index == JOY_BUTTON_A
	return false

func _is_gamepad_back(event: InputEvent) -> bool:
	return event is InputEventJoypadButton and event.pressed and (event as InputEventJoypadButton).button_index == JOY_BUTTON_B

func _is_emote_toggle_event(event: InputEvent) -> bool:
	if event is InputEventKey:
		return event.pressed and event.keycode == KEY_Q
	if event is InputEventJoypadButton:
		return event.pressed and event.button_index == JOY_BUTTON_Y
	return false

func _is_back_event(event: InputEvent) -> bool:
	if event is InputEventKey:
		return event.pressed and event.keycode == KEY_ESCAPE
	return _is_gamepad_back(event)

func _unhandled_input(event: InputEvent) -> void:
	if event is InputEventKey or event is InputEventMouseButton or event is InputEventScreenTouch or event is InputEventJoypadButton:
		_unlock_audio()
	if _emote_open:
		if _is_emote_toggle_event(event) or _is_back_event(event):
			_close_emote_wheel()
		return
	if _photo_mode:
		if _is_back_event(event) or _is_world_action_event(event) or _is_dialogue_advance_event(event):
			_set_photo_mode(false)
		return
	if _practice_active:
		if _is_back_event(event):
			_close_practice_activity()
		return
	if _dialogue_bar != null and _dialogue_bar.visible:
		if _is_dialogue_advance_event(event):
			_advance_dialogue()
		return
	if _phone_os_wrap != null and _phone_os_wrap.visible:
		if _is_back_event(event):
			_phone_os_wrap.visible = false
			_refresh_hud()
		return
	if _modal_backdrop != null and _modal_backdrop.visible:
		if _is_back_event(event) and (_btn_modal_close == null or _btn_modal_close.visible):
			_modal_backdrop.visible = false
			_refresh_tutorial_banner()
		return
	if _is_sleeping or (_onboarding_wrap != null and _onboarding_wrap.visible):
		return
	if _is_emote_toggle_event(event):
		_open_emote_wheel()
		return
	if _is_world_action_event(event):
		if _in_shift and bool(_call_state.get("active_call", false)):
			_on_answer_call()
		else:
			_trigger_world_action()
	elif event is InputEventMouseButton and event.pressed and event.button_index == MOUSE_BUTTON_LEFT:
		if _modal_backdrop != null and _modal_backdrop.visible:
			return
		var from := cam.project_ray_origin(event.position)
		var dir := cam.project_ray_normal(event.position)
		if absf(dir.y) > 0.01:
			var t := -from.y / dir.y
			if t > 0.0 and t < 40.0:
				var hit := from + dir * t
				_pending_auto_chore_id = ""
				if _world_mode == "shift" and _active_chore_id == "":
					for c in hotspots_root.get_children():
						if c is ChoreHotspotScene and not c.completed:
							if Vector2(hit.x - c.position.x, hit.z - c.position.z).length() <= 0.75:
								_pending_auto_chore_id = c.chore_id
								hit = Vector3(c.position.x, 0.0, c.position.z)
								break
				player.set_tap_target(hit)
	elif event is InputEventScreenTouch and event.pressed:
		if _modal_backdrop != null and _modal_backdrop.visible:
			return
		var from := cam.project_ray_origin(event.position)
		var dir := cam.project_ray_normal(event.position)
		if absf(dir.y) > 0.01:
			var t := -from.y / dir.y
			if t > 0.0 and t < 40.0:
				var hit := from + dir * t
				_pending_auto_chore_id = ""
				if _world_mode == "shift" and _active_chore_id == "":
					for c in hotspots_root.get_children():
						if c is ChoreHotspotScene and not c.completed:
							if Vector2(hit.x - c.position.x, hit.z - c.position.z).length() <= 0.75:
								_pending_auto_chore_id = c.chore_id
								hit = Vector3(c.position.x, 0.0, c.position.z)
								break
				player.set_tap_target(hit)

func _on_joy_gui_input(event: InputEvent) -> void:
	if event is InputEventScreenTouch:
		if event.pressed:
			_joy_active = true
			_joy_touch_idx = event.index
			_update_joystick(event.position)
		elif event.index == _joy_touch_idx:
			_reset_joystick()
	elif event is InputEventScreenDrag and event.index == _joy_touch_idx:
		_update_joystick(event.position)
	elif event is InputEventMouseButton and event.button_index == MOUSE_BUTTON_LEFT:
		if event.pressed:
			_joy_active = true
			_update_joystick(event.position)
		else:
			_reset_joystick()
	elif event is InputEventMouseMotion and _joy_active:
		_update_joystick(event.position)

func _update_joystick(local_pos: Vector2) -> void:
	var center := Vector2(56.0, 56.0)
	var delta := local_pos - center
	var max_r := 40.0
	if delta.length() > max_r:
		delta = delta.normalized() * max_r
	_joy_knob.position = center + delta - Vector2(20.0, 20.0)
	player.joystick_input = delta / max_r

func _reset_joystick() -> void:
	_joy_active = false
	_joy_touch_idx = -1
	_joy_knob.position = Vector2(36.0, 36.0)
	player.joystick_input = Vector2.ZERO

func _on_answer_call() -> void:
	if not bool(_call_state.get("active_call", false)):
		return
	var prev_warn := int(_call_state.get("warnings", 0))
	_call_state = MajikanCall.respond_to_call(_call_state)
	if int(_call_state.get("warnings", 0)) > prev_warn:
		_play_sfx(_wav_buzz)
		_show_toast(String(_call_state.get("last_warning_text_en" if _loc() == "en" else "last_warning_text", "")))
	else:
		_play_sfx(_wav_coin)
		_save["calls_answered_count"] = int(_save.get("calls_answered_count", 0)) + 1
		_save = Retention.record_mission_progress(_save, "calls", 1, _today_date_str())
		_show_toast(_t("Sigap! Trust naik & bonus +%s" % I18n.format_balance(5000, "id"), "Quick answer! Trust up & +%s tip!" % I18n.format_balance(5000, "en")))
	_refresh_hud()

func _on_distract(activity_id: String) -> void:
	if not _in_shift:
		_show_toast(_t("Mulai shift dulu sebelum main HP.", "Start a shift first."))
		return
	if int(_call_state.get("distractions_used", 0)) >= MajikanCall.MAX_DISTRACTIONS_PER_SHIFT:
		_show_toast(_t("HP dipakai maksimal 2x per shift agar tidak ketahuan Majikan!", "Phone limit reached (2x per shift)!"))
		return
	_call_state = MajikanCall.apply_distraction(_call_state, activity_id)
	_shift = ChoreEngine.rest_recover(_shift, 8)
	_play_sfx(_wav_click)
	_show_toast(_t("Semangat +Energi naik! Hati-hati panggilan Majikan.", "Mood + Energy up! Watch for employer calls."))
	_refresh_hud()

func _on_viewport_size_changed() -> void:
	var win_node := get_window()
	if win_node != null and DisplayServer.get_name() != "headless":
		var w_sz := Vector2(DisplayServer.window_get_size())
		if w_sz.x > 0.0 and w_sz.y > 0.0:
			var target_scale := Vector2i(720, clampi(int(round(720.0 * w_sz.y / w_sz.x)), 960, 1800)) if w_sz.x < w_sz.y else Vector2i(1280, 720)
			if win_node.content_scale_size != target_scale:
				win_node.content_scale_size = target_scale

		var vp := get_viewport()
		var is_touch := DisplayServer.is_touchscreen_available() or OS.has_feature("mobile")
		var is_narrow := (w_sz.x < w_sz.y) or (w_sz.x < 900.0)
		var sp := get_node_or_null("SharpenPost") as CanvasLayer
		if is_touch and is_narrow:
			vp.scaling_3d_mode = Viewport.SCALING_3D_MODE_BILINEAR
			vp.scaling_3d_scale = 0.82
			RenderingServer.directional_shadow_atlas_set_size(1024, true)
			if sp != null:
				sp.visible = false
		else:
			vp.scaling_3d_scale = 1.0
			RenderingServer.directional_shadow_atlas_set_size(2048, true)
			if sp != null:
				sp.visible = true
	_apply_mobile_safe_area()
	if _phone_os_wrap != null and _phone_os_wrap.visible:
		_render_phone_app()
	_refresh_hud()

func _effective_window_size() -> Vector2:
	var scale := maxf(1.0, DisplayServer.screen_get_scale())
	var win := Vector2(DisplayServer.window_get_size()) / scale
	if win.x > 0.0 and win.y > 0.0:
		return win
	return get_viewport().get_visible_rect().size

func _show_keyboard_hints() -> bool:
	return Atmosphere.should_show_keyboard_hints(_effective_window_size(), DisplayServer.is_touchscreen_available(), OS.has_feature("mobile"))

func _position_world_prompt(world_pos: Vector3) -> void:
	if _world_prompt == null or cam == null:
		return
	var scr := cam.unproject_position(world_pos)
	var vp := get_viewport().get_visible_rect().size
	var sz := _world_prompt.get_combined_minimum_size().max(_world_prompt.size)
	_world_prompt.position = Atmosphere.clamp_world_prompt_pos(scr, sz, vp, _safe_margins)

func _format_meta_clock() -> String:
	return LifeRhythm.format_clock(int(_save.get("game_minutes", 360))).replace(":", ".")

func _set_dock_label(key: String, txt: String) -> void:
	if _dock_labels.has(key):
		var lbl := _dock_labels[key] as Label
		if lbl != null:
			lbl.text = txt

func _set_dock_badge(key: String, count_txt: String) -> void:
	if _dock_badges.has(key):
		var b := _dock_badges[key] as Label
		if b != null:
			b.text = count_txt
			b.visible = not count_txt.is_empty()

func _refresh_hud() -> void:
	var title_active := _title_wrap != null and _title_wrap.visible
	var ob_active := _onboarding_wrap != null and _onboarding_wrap.visible
	var dlg_active := _dialogue_bar != null and _dialogue_bar.visible
	var phone_os_active := _phone_os_wrap != null and _phone_os_wrap.visible
	var modal_active := _modal_backdrop != null and _modal_backdrop.visible
	var practice_active := _practice_active
	var ui_cover := title_active or ob_active or practice_active
	var overlay_cover := ui_cover or dlg_active or phone_os_active or modal_active or _emote_open
	var vp := _effective_window_size()
	var canvas_sz := get_viewport().get_visible_rect().size
	if canvas_sz.x <= 1.0:
		canvas_sz = Vector2(1280.0, 720.0)
	var show_joy := Atmosphere.should_show_virtual_joystick(vp, DisplayServer.is_touchscreen_available(), OS.has_feature("mobile"))
	var pad_l := float(_safe_margins.get("left", 0.0))
	var pad_b := float(_safe_margins.get("bottom", 0.0))
	if _photo_mode:
		if _npcs_root != null:
			_npcs_root.visible = not ob_active
		if hotspots_root != null:
			hotspots_root.visible = false
		if _tl_card != null:
			_tl_card.visible = false
		if _tr_vbox != null:
			_tr_vbox.visible = false
		if _br_vbox != null:
			_br_vbox.visible = false
		if _joy_base != null:
			_joy_base.visible = false
		if _toast_panel != null:
			_toast_panel.visible = false
		if _world_prompt != null:
			_world_prompt.visible = false
		if _call_banner != null:
			_call_banner.visible = false
		if _courier_toast != null:
			_courier_toast.visible = false
		if _btn_photo_exit != null:
			_btn_photo_exit.text = _t("✕ Keluar Foto", "✕ Exit Photo")
			_btn_photo_exit.visible = true
		return
	if _btn_photo_exit != null:
		_btn_photo_exit.visible = false
	if _npcs_root != null:
		_npcs_root.visible = not ob_active
	if hotspots_root != null:
		hotspots_root.visible = not ui_cover
	if _tl_card != null:
		_tl_card.visible = not ui_cover and not _emote_open
	if _tr_vbox != null:
		_tr_vbox.visible = not ui_cover and not _emote_open
	if _br_vbox != null:
		_br_vbox.visible = (not ui_cover) and (not dlg_active) and (not phone_os_active) and (not _emote_open)
	if _joy_base != null:
		_joy_base.visible = show_joy and (not ui_cover) and (not dlg_active) and (not phone_os_active) and (not _emote_open)
	if _courier_toast != null:
		_courier_toast.offset_left = 14.0 + pad_l
		if show_joy:
			_courier_toast.offset_bottom = -120.0 - pad_b
			_courier_toast.offset_top = -188.0 - pad_b
		else:
			_courier_toast.offset_bottom = -16.0 - pad_b
			_courier_toast.offset_top = -84.0 - pad_b
	_set_hud_focus_enabled(not overlay_cover)

	var xp := int(_save.get("xp", 0))
	var lv := Progression.level_from_xp(xp)
	var tier := CareerTiers.get_tier(String(_save.get("active_tier_id", "kamar_kos")))
	var p_name := String(_save.get("player_name", "Mbak Sari"))
	if _lbl_level_badge != null:
		_lbl_level_badge.text = "Lv %d" % lv
	_lbl_balance.text = I18n.format_balance(int(_save.get("balance_rp", 0)), _loc())
	_lbl_meta.text = LifeRhythm.format_clock(int(_save.get("game_minutes", 360))).replace(":", ".")
	if _lbl_day_sub != null:
		var cur_day := maxi(1, int(_save.get("day", 1)))
		var w_icon := _t("Hujan", "Rain") if _cur_weather == "hujan" else (_t("Malam", "Night") if _cur_phase == "malam" else "☀")
		_lbl_day_sub.text = "%s %d · %s" % [_t("HARI", "DAY"), cur_day, w_icon]

	var star_score := int(_call_state.get("trust", 60)) if _in_shift else clampi(40 + lv * 8, 40, 100)
	var filled_stars := clampi(int(round(float(star_score) / 20.0)), 1, 5)
	if _stars_row != null:
		var s_idx := 0
		for st_child in _stars_row.get_children():
			var st_ic := st_child as TextureRect
			if st_ic != null:
				st_ic.texture = Portraits.get_ui_icon("star_filled" if s_idx < filled_stars else "star_empty")
				s_idx += 1

	if _in_shift:
		var e_val := int(_shift.get("energy", 0))
		var e_max := maxi(1, int(_shift.get("max_energy", 100)))
		var e_pct := int(round(100.0 * float(e_val) / float(e_max)))
		var m_val := int(_call_state.get("mood", 60))
		_lbl_energy.text = "%s %d%%" % [_t("ENERGI", "ENERGY"), e_pct]
		_bar_energy.max_value = e_max
		_bar_energy.value = e_val
		if _lbl_mood != null:
			var bonus_tag := _t(" (+15%!)", " (+15%!)") if m_val >= 80 else (_t(" (Lelah)", " (Tired)") if m_val <= 25 else "")
			_lbl_mood.text = "%s %d%%%s" % [_t("SEMANGAT", "MOOD"), m_val, bonus_tag]
			_lbl_mood.add_theme_color_override("font_color", Color(0.541, 0.322, 0.118) if m_val >= 80 else (Color(0.659, 0.196, 0.141) if m_val <= 25 else Color(0.176, 0.129, 0.094)))
		if _bar_mood != null:
			_bar_mood.max_value = 100
			_bar_mood.value = m_val
		_lbl_trust.text = "%s · %s" % [p_name, Economy.get_career_rank(xp, _loc())]

		var done_n := (_shift.get("completed_ids", []) as Array).size()
		var tot_n := (_shift.get("assigned_ids", []) as Array).size()
		var active_r := (_chore_progress / maxf(0.1, _chore_duration)) if _active_chore_id != "" else 0.0
		var clean_pct := ChoreEngine.compute_room_cleanliness(_shift, _active_chore_id, active_r)
		var arrow := " ▼" if _tasks_collapsed else " ▲"
		_lbl_tasks_hdr.text = "%d/%d %s · %d%%%s" % [done_n, tot_n, _t("BERSIH", "CLEAN"), clean_pct, arrow]
		if _btn_tasks_toggle != null:
			_btn_tasks_toggle.text = _lbl_tasks_hdr.text
		if _lbl_shift_event != null:
			var ev_id_now := String(_shift_event.get("id", "normal"))
			var ev_t_now := String(_shift_event.get("title", ""))
			var show_ev := (ev_id_now != "normal" and ev_t_now != "")
			_lbl_shift_event.text = "★ %s" % ev_t_now if show_ev else ""
			_lbl_shift_event.visible = show_ev
		for c in _tasks_list.get_children():
			c.queue_free()
		for item in ChoreEngine.get_checklist_items(_shift, _loc()):
			var cid := String(item.get("id", ""))
			var row := Label.new()
			var mark := "✓" if bool(item["done"]) else "○"
			var reward_rp := int(ChoreEngine.CHORES.get(cid, {}).get("base_rp", 12000))
			row.text = "%s %s (%s)" % [mark, String(item["label"]), I18n.format_balance(reward_rp, _loc())]
			row.add_theme_font_size_override("font_size", UiScale.TYPE_BODY)
			row.add_theme_color_override("font_color", Color(0.118, 0.420, 0.259) if bool(item["done"]) else Color(0.176, 0.129, 0.094))
			_tasks_list.add_child(row)
		var hint_row := Label.new()
		hint_row.autowrap_mode = TextServer.AUTOWRAP_WORD_SMART
		hint_row.text = Atmosphere.format_tasks_hint(_loc(), _input_mode == "keyboard", _input_mode)
		hint_row.add_theme_font_size_override("font_size", UiScale.TYPE_CAPTION)
		hint_row.add_theme_color_override("font_color", Color(0.420, 0.341, 0.267))
		_tasks_list.add_child(hint_row)
		_tasks_list.visible = not _tasks_collapsed
		_tasks_card.visible = true

		_set_dock_label("shift", _t("Selesai", "Finish") if done_n >= tot_n else (_t("Pulang", "Leave") if done_n > 0 else _t("Batal", "Cancel")))
		if _dock_icons.has("shift"):
			(_dock_icons["shift"] as TextureRect).texture = Portraits.get_ui_icon("icon_door")
		_btn_action.visible = true
		if _dock_icons.has("action"):
			(_dock_icons["action"] as TextureRect).texture = Portraits.get_ui_icon("icon_broom")
		_set_dock_label("action", _t("Kerjakan", "Chore"))
	else:
		var max_e := Progression.get_max_energy(_save)
		var cur_e := clampi(int(_save.get("energy", max_e)), 0, max_e)
		var cur_e_pct := int(round(100.0 * float(cur_e) / float(maxi(1, max_e))))
		var tier_label := String(tier.get("house_type_en", tier.get("house_type", "")) if _loc() == "en" else tier.get("house_type", ""))
		var h_mood := clampi(int(_save.get("mood", 65)) + Progression.get_mood_bonus(_save), 0, 100)
		_lbl_energy.text = "%s %d%%" % [_t("ENERGI", "ENERGY"), cur_e_pct]
		_bar_energy.max_value = max_e
		_bar_energy.value = cur_e
		if _lbl_mood != null:
			var h_bonus := _t(" (+15%!)", " (+15%!)") if h_mood >= 80 else ""
			_lbl_mood.text = "%s %d%%%s" % [_t("SEMANGAT", "MOOD"), h_mood, h_bonus]
			_lbl_mood.add_theme_color_override("font_color", Color(0.541, 0.322, 0.118) if h_mood >= 80 else Color(0.176, 0.129, 0.094))
		if _bar_mood != null:
			_bar_mood.max_value = 100
			_bar_mood.value = h_mood
		_lbl_trust.text = "%s · %s" % [p_name, tier_label]
		if _lbl_shift_event != null:
			_lbl_shift_event.visible = false
		_tasks_card.visible = false
		if _dock_icons.has("shift"):
			(_dock_icons["shift"] as TextureRect).texture = Portraits.get_ui_icon("icon_broom")
		_set_dock_label("shift", _t("Shift", "Shift"))
		_btn_action.visible = true
		if _world_mode == "street" or _world_mode == "market" or _world_mode == "hall" or _world_mode == "garden" or _world_mode == "warung" or _world_mode == "office" or _world_mode == "posyandu":
			var near_p := _nearest_portal()
			var near_n := _nearest_street_npc()
			if near_p != null:
				var p_raw := String(near_p.get_meta("label_en" if _loc() == "en" else "label_id", _t("Masuk", "Enter")))
				_set_dock_label("action", p_raw.split(" ")[0] if p_raw.length() > 8 else p_raw)
				if _dock_icons.has("action"):
					(_dock_icons["action"] as TextureRect).texture = Portraits.get_ui_icon("icon_door")
			elif _world_mode == "market" or _world_mode == "warung":
				_set_dock_label("action", _t("Belanja", "Shop"))
				if _dock_icons.has("action"):
					(_dock_icons["action"] as TextureRect).texture = Portraits.get_ui_icon("app_shop")
			elif _world_mode == "office":
				_set_dock_label("action", _t("Karier", "Career"))
				if _dock_icons.has("action"):
					(_dock_icons["action"] as TextureRect).texture = Portraits.get_ui_icon("app_dreams")
			elif _world_mode == "posyandu":
				_set_dock_label("action", _t("Tumbuh", "Growth"))
				if _dock_icons.has("action"):
					(_dock_icons["action"] as TextureRect).texture = Portraits.get_ui_icon("icon_career")
			elif not near_n.is_empty():
				_set_dock_label("action", _t("Ngobrol", "Chat"))
				if _dock_icons.has("action"):
					(_dock_icons["action"] as TextureRect).texture = Portraits.get_ui_icon("app_chat")
			elif _world_mode == "hall" or _world_mode == "garden":
				_set_dock_label("action", _t("Keluar", "Outside"))
				if _dock_icons.has("action"):
					(_dock_icons["action"] as TextureRect).texture = Portraits.get_ui_icon("icon_door")
			else:
				_set_dock_label("action", _t("Ngobrol", "Chat"))
				if _dock_icons.has("action"):
					(_dock_icons["action"] as TextureRect).texture = Portraits.get_ui_icon("app_chat")
		else:
			if _dock_icons.has("action"):
				(_dock_icons["action"] as TextureRect).texture = Portraits.get_ui_icon("icon_door")
			_set_dock_label("action", _t("Keluar", "Outside"))
	if _world_prompt != null and ui_cover:
		_world_prompt.visible = false

	if _btn_map != null:
		_btn_map.text = _t("Peta", "Map")
	if _btn_photo != null:
		_btn_photo.text = _t("Foto", "Photo")
	if _btn_emote != null:
		_btn_emote.text = _t("Gaya", "Emote")
		_btn_emote.disabled = not _can_open_emote_wheel()
	if _btn_settings != null:
		var has_rw := Retention.has_unclaimed_daily_reward(_save, _today_date_str())
		_btn_settings.text = _t("Menu ★" if has_rw else "Menu", "Menu ★" if has_rw else "Menu")

	var badge_n := MajikanCall.get_phone_badge_count(_call_state) if _in_shift else 0
	var ready_orders := 0
	for ord in _save.get("courier_orders", []):
		if typeof(ord) == TYPE_DICTIONARY and float(ord.get("remaining_s", 1.0)) <= 0.01:
			ready_orders += 1
	var rem_st := WishlistStory.get_remittance_goal_status(_save, _loc())
	var unread_letters := VillageLetters.unread_count(_save, int(_save.get("day", 1)))
	var tot_phone_badge := badge_n + ready_orders + (0 if bool(rem_st["completed"]) else 1) + unread_letters
	_lbl_phone_badge.text = str(tot_phone_badge) if tot_phone_badge <= 9 else "9+"
	_lbl_phone_badge.visible = tot_phone_badge > 0

	var affordable_ups := 0
	var bal_now := int(_save.get("balance_rp", 0))
	var owned_ups: Array = _save.get("unlocked_kos_upgrades", [])
	for ruid in Progression.KOS_UPGRADES.keys():
		if not (String(ruid) in owned_ups) and bal_now >= int(Progression.KOS_UPGRADES[ruid]["cost_rp"]):
			affordable_ups += 1
	_set_dock_badge("upgrade", str(affordable_ups) if affordable_ups > 0 else "")
	var has_claim_ret := Retention.has_unclaimed_daily_reward(_save, _today_date_str())
	_set_dock_badge("career", "!" if has_claim_ret else "")

	if _phone_popup != null:
		_phone_popup.visible = false
	_set_dock_label("career", _t("Karier", "Career"))
	_set_dock_label("wardrobe", _t("Seragam", "Outfits"))
	_set_dock_label("upgrade", _t("Upgrade", "Upgrade"))
	_btn_modal_close.text = "×"
	_refresh_courier_toast()
	_refresh_world_label_texts()
	if _practice_active:
		_refresh_practice_header_texts()
	_refresh_tutorial_banner()
	_refresh_onboarding_texts()
	_refresh_call_banner()

func _refresh_tutorial_banner() -> void:
	if _tutorial_panel != null:
		_tutorial_panel.visible = false
	_refresh_spotlight()

func _find_first_enabled_button(root: Node) -> Button:
	for ch in root.get_children():
		if ch is Button and not (ch as Button).disabled and (ch as Button).visible:
			return ch as Button
		var nested := _find_first_enabled_button(ch)
		if nested != null:
			return nested
	return null

func _defer_grab_focus(ctrl: Control) -> void:
	# Deferred focus can run after the owning modal has been cleared or hidden.
	# Validate at execution time instead of letting Godot emit not-in-tree errors.
	if ctrl == null or not is_instance_valid(ctrl) or not ctrl.is_inside_tree() or ctrl.is_queued_for_deletion() or not ctrl.is_visible_in_tree():
		return
	ctrl.grab_focus()

func _add_cozy_pill(parent: Control, txt: String, bg: Color, fg: Color) -> PanelContainer:
	var pill := PanelContainer.new()
	pill.add_theme_stylebox_override("panel", _make_box(bg, Color(bg.r * 0.9, bg.g * 0.9, bg.b * 0.9, 0.65), UiScale.RADIUS_PILL, UiScale.SPACE_3, UiScale.SPACE_1))
	var lbl := Label.new()
	lbl.text = txt
	lbl.add_theme_font_size_override("font_size", UiScale.TYPE_CAPTION)
	lbl.add_theme_color_override("font_color", fg)
	pill.add_child(lbl)
	parent.add_child(pill)
	return pill

func _add_segmented_tabs(tabs: Array, active_id: String, on_pick: Callable) -> void:
	var outer := PanelContainer.new()
	outer.size_flags_horizontal = Control.SIZE_SHRINK_BEGIN
	outer.add_theme_stylebox_override("panel", _make_box(Color(0.937, 0.890, 0.824), Color(0.86, 0.78, 0.68), UiScale.RADIUS_MD, UiScale.SPACE_1, UiScale.SPACE_1))
	var row := HBoxContainer.new()
	row.add_theme_constant_override("separation", UiScale.SPACE_1)
	for td in tabs:
		var tid := String(td["id"])
		var is_act := tid == active_id
		var b := Button.new()
		b.text = String(td["label"])
		b.custom_minimum_size = Vector2(0, UiScale.BUTTON_SM)
		b.set_meta("skip_auto_style", true)
		b.set_meta("skip_autowrap", true)
		if is_act:
			_style_btn(b, Color(0.176, 0.478, 0.325), Color(0.145, 0.396, 0.271), Color(1.0, 0.98, 0.94))
		else:
			_style_btn(b, Color(0.937, 0.890, 0.824), Color(0.937, 0.890, 0.824), Color(0.431, 0.337, 0.255))
		b.pressed.connect(func():
			_play_foley("ui_tab")
			on_pick.call(tid)
		)
		row.add_child(b)
	outer.add_child(row)
	_modal_list.add_child(outer)

func _build_cozy_grid() -> GridContainer:
	var vp_sz := get_viewport().get_visible_rect().size
	if vp_sz.x <= 1.0:
		vp_sz = Vector2(1280.0, 720.0)
	var grid := GridContainer.new()
	grid.columns = 2 if (vp_sz.x >= 900.0 and vp_sz.x > vp_sz.y) else 1
	grid.size_flags_horizontal = Control.SIZE_EXPAND_FILL
	grid.add_theme_constant_override("h_separation", UiScale.SPACE_3)
	grid.add_theme_constant_override("v_separation", UiScale.SPACE_3)
	return grid

func _build_cozy_item_card(icon_tex: Texture2D, title: String, badge_txt: String, badge_bg: Color, badge_fg: Color, right_ctrl: Control = null, bottom_ctrl: Control = null, badge_wrap: bool = false) -> PanelContainer:
	var card := PanelContainer.new()
	card.size_flags_horizontal = Control.SIZE_EXPAND_FILL
	card.add_theme_stylebox_override("panel", _make_box(Color(1.0, 1.0, 1.0), Color(0.898, 0.831, 0.745), UiScale.RADIUS_MD, UiScale.SPACE_3, UiScale.SPACE_3))
	var outer_v := VBoxContainer.new()
	outer_v.add_theme_constant_override("separation", UiScale.SPACE_2)
	var row := HBoxContainer.new()
	row.add_theme_constant_override("separation", UiScale.SPACE_3)
	if icon_tex != null:
		var ic_wrap := PanelContainer.new()
		ic_wrap.custom_minimum_size = Vector2(40, 40)
		ic_wrap.size_flags_vertical = Control.SIZE_SHRINK_CENTER
		ic_wrap.add_theme_stylebox_override("panel", _make_box(Color(0.965, 0.925, 0.867), Color(0.91, 0.84, 0.74), UiScale.RADIUS_SM, UiScale.SPACE_1, UiScale.SPACE_1))
		var ic := TextureRect.new()
		ic.texture = icon_tex
		ic.custom_minimum_size = Vector2(UiScale.ICON_LG, UiScale.ICON_LG)
		ic.expand_mode = TextureRect.EXPAND_IGNORE_SIZE
		ic.stretch_mode = TextureRect.STRETCH_KEEP_ASPECT_CENTERED
		ic_wrap.add_child(ic)
		row.add_child(ic_wrap)
	var body := VBoxContainer.new()
	body.size_flags_horizontal = Control.SIZE_EXPAND_FILL
	body.size_flags_vertical = Control.SIZE_SHRINK_CENTER
	body.add_theme_constant_override("separation", UiScale.SPACE_1)
	var tl := Label.new()
	tl.text = title
	tl.autowrap_mode = TextServer.AUTOWRAP_WORD_SMART
	tl.add_theme_font_size_override("font_size", UiScale.TYPE_BODY)
	tl.add_theme_color_override("font_color", Color(0.176, 0.129, 0.094))
	body.add_child(tl)
	if badge_txt != "":
		var b_wrap := HBoxContainer.new()
		var badge_pill := _add_cozy_pill(b_wrap, badge_txt, badge_bg, badge_fg)
		if badge_wrap:
			badge_pill.size_flags_horizontal = Control.SIZE_EXPAND_FILL
			var badge_lbl := badge_pill.get_child(0) as Label
			if badge_lbl != null:
				badge_lbl.autowrap_mode = TextServer.AUTOWRAP_WORD_SMART
		body.add_child(b_wrap)
	row.add_child(body)
	if right_ctrl != null:
		right_ctrl.size_flags_vertical = Control.SIZE_SHRINK_CENTER
		row.add_child(right_ctrl)
	outer_v.add_child(row)
	if bottom_ctrl != null:
		outer_v.add_child(bottom_ctrl)
	card.add_child(outer_v)
	return card

func _auto_style_modal_buttons(node: Node) -> void:
	for ch in node.get_children():
		if ch is Button:
			var b := ch as Button
			# Let a drag that starts on a list button continue to the modal
			# ScrollContainer. The project's 30 px touch deadzone keeps short
			# taps as button presses; longer drags become scrolling.
			b.mouse_filter = Control.MOUSE_FILTER_PASS
			if not b.has_meta("skip_autowrap"):
				b.autowrap_mode = TextServer.AUTOWRAP_WORD_SMART
			b.custom_minimum_size.y = maxf(b.custom_minimum_size.y, float(UiScale.TOUCH_MIN))
			if not b.has_theme_stylebox_override("normal") and not b.has_meta("skip_auto_style"):
				var bg_c := Color(0.925, 0.894, 0.847) if b.disabled else Color(1.0, 1.0, 1.0)
				var bd_c := Color(0.82, 0.76, 0.68) if b.disabled else Color(0.84, 0.74, 0.62)
				var fg_c := Color(0.361, 0.263, 0.188) if b.disabled else Color(0.176, 0.129, 0.094)
				_style_btn(b, bg_c, bd_c, fg_c)
		elif ch.get_child_count() > 0:
			_auto_style_modal_buttons(ch)

# A scroll list can contain PanelContainer cards and custom-drawn controls, not
# just Buttons. Those default to MOUSE_FILTER_STOP and swallow a touch drag
# before the ScrollContainer sees it. Let drags pass through cards while keeping
# text fields and sliders interactive (their own drags matter).
func _enable_drag_scroll_content(node: Node) -> void:
	for ch in node.get_children():
		if ch is Control:
			var c := ch as Control
			if c.mouse_filter == Control.MOUSE_FILTER_STOP and not (c is LineEdit) and not (c is TextEdit) and not (c is Range):
				c.mouse_filter = Control.MOUSE_FILTER_PASS
		if ch.get_child_count() > 0:
			_enable_drag_scroll_content(ch)

func _fit_modal_scroll_height(allow_defer: bool = true) -> void:
	if _modal_scroll == null or _modal_list == null:
		return
	var canvas_sz := get_viewport().get_visible_rect().size
	if canvas_sz.x <= 1.0 or canvas_sz.y <= 1.0:
		canvas_sz = Vector2(1280.0, 720.0)
	var scroll_w := (canvas_sz.x - 64.0) if canvas_sz.x < 720.0 else minf(760.0, canvas_sz.x - 144.0)
	_modal_scroll.custom_minimum_size = Vector2(scroll_w, 0.0)
	_modal_list.custom_minimum_size = Vector2(scroll_w - 8.0, 0.0)
	var max_h := minf(600.0 if canvas_sz.y > 750.0 else 490.0, maxf(220.0, canvas_sz.y - 170.0))
	var content_h := _modal_list.get_combined_minimum_size().y + 14.0
	var target_h := clampf(content_h, 48.0, max_h)
	_modal_scroll.custom_minimum_size = Vector2(scroll_w, target_h)
	if _modal_card != null:
		_modal_card.custom_minimum_size.y = 0.0
		_modal_card.size = Vector2.ZERO
		_modal_card.reset_size()
		if _modal_card.get_parent() is Container:
			(_modal_card.get_parent() as Container).queue_sort()
	if allow_defer and _modal_backdrop != null and _modal_backdrop.visible and get_tree() != null:
		if not get_tree().process_frame.is_connected(_on_modal_layout_frame):
			get_tree().process_frame.connect(_on_modal_layout_frame, CONNECT_ONE_SHOT)

func _on_modal_layout_frame() -> void:
	_fit_modal_scroll_height(false)

func _show_modal() -> void:
	if _is_sleeping:
		return
	var canvas_sz := get_viewport().get_visible_rect().size
	if canvas_sz.x <= 1.0 or canvas_sz.y <= 1.0:
		canvas_sz = Vector2(1280.0, 720.0)
	if _modal_card != null:
		var card_w := (canvas_sz.x - 32.0) if canvas_sz.x < 720.0 else minf(800.0, canvas_sz.x - 96.0)
		_modal_card.custom_minimum_size = Vector2(card_w, 0.0)
	if _modal_list != null:
		_auto_style_modal_buttons(_modal_list)
		_enable_drag_scroll_content(_modal_list)
	if _modal_scroll != null:
		_fit_modal_scroll_height()
	if _modal_backdrop != null:
		_modal_backdrop.visible = true
	if _photo_mode:
		_photo_mode = false
		if _btn_photo_exit != null:
			_btn_photo_exit.visible = false
	_set_hud_focus_enabled(false)
	_refresh_courier_toast()
	call_deferred("_fit_modal_scroll_height")
	if _btn_modal_close != null and _btn_modal_close.visible:
		call_deferred("_defer_grab_focus", _btn_modal_close)
	elif _modal_list != null:
		var fb := _find_first_enabled_button(_modal_list)
		if fb != null:
			call_deferred("_defer_grab_focus", fb)
	if _btn_modal_close != null:
		_btn_modal_close.accessibility_name = _t("Tutup", "Close")
		_btn_modal_close.accessibility_description = _t("Menutup panel ini.", "Closes this panel.")
	if _modal_title != null:
		_modal_title.accessibility_name = _modal_title.text
		_speak_ui(_modal_title.text)
	_refresh_tutorial_banner()

func _refresh_call_banner() -> void:
	var active_call := _in_shift and bool(_call_state.get("active_call", false))
	var blocking_layer := (
		_practice_active
		or (_modal_backdrop != null and _modal_backdrop.visible)
		or (_phone_os_wrap != null and _phone_os_wrap.visible)
		or (_dialogue_bar != null and _dialogue_bar.visible)
		or (_title_wrap != null and _title_wrap.visible)
		or (_onboarding_wrap != null and _onboarding_wrap.visible)
	)
	_call_banner.visible = active_call and not blocking_layer
	if active_call and _toast_panel != null:
		_toast_panel.visible = false
	_refresh_tutorial_banner()
	if active_call:
		var pers := MajikanProfiles.get_personality(String(_call_state.get("personality", "ramah")))
		var pat := float(pers.get("call_patience_s", 12.0)) * float(_call_state.get("patience_mult", 1.0))
		var rem := maxf(0.0, pat - float(_call_state.get("call_elapsed_s", 0.0)))
		if _call_portrait != null:
			var prof_id := String(_save.get("active_profile_id", "ibu_kos_melati"))
			var active_prof := MajikanProfiles.get_profile(prof_id)
			var spk := String(active_prof.get("portrait_id", "ibu_melati"))
			_call_portrait.texture = Portraits.get_portrait(spk, "strict")
		_lbl_call_title.text = "%s: %s (%.0fs)" % [_t("MAJIKAN", "EMPLOYER"), String(_call_state.get("call_reason", "")), rem]
		_bar_call.max_value = pat
		_bar_call.value = rem
		_btn_answer.text = _t("Jawab Cepat!", "Answer Now!")

func _clear_modal() -> void:
	if _btn_modal_close != null:
		_btn_modal_close.visible = true
	if _modal_list != null:
		for c in _modal_list.get_children():
			_modal_list.remove_child(c)
			c.queue_free()
		_modal_list.size = Vector2.ZERO
	if _modal_scroll != null:
		_modal_scroll.size = Vector2.ZERO
	if _modal_card != null:
		_modal_card.size = Vector2.ZERO

func _open_career_modal() -> void:
	_clear_modal()
	_modal_title.text = _t("Lowongan & Tingkatan Karier", "Career Tiers & Job Board")
	var xp := int(_save.get("xp", 0))
	var xpp := Progression.get_xp_progress(xp)
	var rank_str := Economy.get_career_rank(xp, _loc())
	var bonus_pct := int(round(Progression.get_level_tip_bonus(xp) * 100.0))
	var sum_card := PanelContainer.new()
	sum_card.add_theme_stylebox_override("panel", _make_box(Color(1.0, 1.0, 1.0), Color(0.898, 0.831, 0.745), UiScale.RADIUS_MD, UiScale.SPACE_4, UiScale.SPACE_3))
	var sum_v := VBoxContainer.new()
	sum_v.add_theme_constant_override("separation", UiScale.SPACE_2)
	var rank_lbl := Label.new()
	rank_lbl.autowrap_mode = TextServer.AUTOWRAP_WORD_SMART
	rank_lbl.text = "%s · Lv.%d (%d/%d XP) · +%d%% %s" % [rank_str, int(xpp["level"]), int(xpp["xp_in_level"]), int(xpp["xp_needed"]), bonus_pct, _t("Kontrak", "Contract")]
	rank_lbl.add_theme_font_size_override("font_size", UiScale.TYPE_BODY)
	rank_lbl.add_theme_color_override("font_color", Color(0.129, 0.431, 0.263))
	sum_v.add_child(rank_lbl)
	var xp_bar := ProgressBar.new()
	xp_bar.custom_minimum_size = Vector2(0, 10)
	xp_bar.size_flags_horizontal = Control.SIZE_EXPAND_FILL
	xp_bar.max_value = int(xpp["xp_needed"])
	xp_bar.value = int(xpp["xp_in_level"])
	xp_bar.show_percentage = false
	_style_bar(xp_bar, Color(0.176, 0.478, 0.325), Color(0.925, 0.890, 0.835))
	sum_v.add_child(xp_bar)
	var sk: Dictionary = _save.get("skill_xp", {})
	var sk_lbl := Label.new()
	sk_lbl.autowrap_mode = TextServer.AUTOWRAP_WORD_SMART
	sk_lbl.text = "%s: %s Lv.%d · %s Lv.%d · %s Lv.%d · %s Lv.%d" % [
		_t("Keahlian", "Skills"),
		_t("Menyapu", "Sweep"), Progression.skill_level_from_xp(int(sk.get("sweeping", 0))),
		_t("Rapikan", "Tidy"), Progression.skill_level_from_xp(int(sk.get("tidiness", 0))),
		_t("Masak", "Cook"), Progression.skill_level_from_xp(int(sk.get("cooking", 0))),
		_t("Setrika", "Iron"), Progression.skill_level_from_xp(int(sk.get("laundry", 0))),
	]
	sk_lbl.add_theme_font_size_override("font_size", UiScale.TYPE_BODY)
	sk_lbl.add_theme_color_override("font_color", Color(0.541, 0.322, 0.118))
	sum_v.add_child(sk_lbl)
	var perk_lbl := Label.new()
	perk_lbl.autowrap_mode = TextServer.AUTOWRAP_WORD_SMART
	perk_lbl.text = _t(
		"Perk Lv.3: Sapu (+1 Boost) · Rapikan (0.85s Boost) · Masak (Bekal Gratis) · Setrika (+10% Tip)",
		"Lv.3 Perks: Sweep (+1 Boost) · Tidy (0.85s Boost) · Cook (Free Meal) · Iron (+10% Tip)"
	)
	perk_lbl.add_theme_font_size_override("font_size", UiScale.TYPE_CAPTION)
	perk_lbl.add_theme_color_override("font_color", Color(0.431, 0.337, 0.255))
	sum_v.add_child(perk_lbl)
	sum_card.add_child(sum_v)
	_modal_list.add_child(sum_card)

	var xp_cur_career := int(_save.get("xp", 0))
	var cur_id := String(_save.get("active_tier_id", "kamar_kos"))
	var grid := _build_cozy_grid()
	for t in CareerTiers.get_all_tiers():
		var tid := String(t["id"])
		var ch_info := CareerTiers.get_tier_challenge(tid)
		var ch_id := String(ch_info.get("challenge_id", "none"))
		var ch_met := CareerTiers.is_challenge_met(tid, _save)
		var ch_lbl := String(ch_info.get("label_en" if _loc() == "en" else "label_id", ""))
		var ch_tag := ""
		if ch_id != "none":
			ch_tag = (" · [✓ %s]" if ch_met else " · [★ %s]") % ch_lbl
		var xp_ok := xp_cur_career >= int(t["min_xp"])
		var unlocked := CareerTiers.can_promote_to_tier(tid, _save)
		var is_act := tid == cur_id
		var room_tag := _t(" + Kamar ART", " + Live-In Room") if bool(t["live_in_room_provided"]) else ""
		var h_name := String(t.get("house_type_en", t["house_type"]) if _loc() == "en" else t["house_type"])
		var badge_txt := "%d XP · %.1fx%s%s" % [int(t["min_xp"]), float(t["pay_multiplier"]), room_tag, ch_tag]
		var btn := Button.new()
		btn.set_meta("skip_auto_style", true)
		btn.set_meta("skip_autowrap", true)
		btn.custom_minimum_size = Vector2(88, UiScale.BUTTON_SM)
		btn.disabled = not unlocked
		if is_act:
			btn.text = _t("✓ Aktif", "✓ Active")
			_style_btn(btn, Color(0.910, 0.961, 0.925), Color(0.65, 0.84, 0.72), Color(0.129, 0.431, 0.263))
		elif unlocked:
			btn.text = _t("Pilih", "Select")
			_style_btn(btn, Color(0.176, 0.478, 0.325), Color(0.145, 0.396, 0.271), Color(1.0, 1.0, 1.0))
		elif xp_ok and not ch_met:
			btn.text = _t("Tantangan", "Challenge")
			_style_btn(btn, Color(0.96, 0.93, 0.85), Color(0.85, 0.75, 0.55), Color(0.55, 0.42, 0.18))
		else:
			btn.text = _t("Terkunci", "Locked")
			_style_btn(btn, Color(0.925, 0.894, 0.847), Color(0.82, 0.76, 0.68), Color(0.361, 0.263, 0.188))
		btn.pressed.connect(func():
			var res := Progression.select_job_tier(_save, tid, true)
			if res["ok"]:
				_save = res["save"]
				SaveStore.save_to_slot(_save, _active_slot)
				_modal_backdrop.visible = false
				if not _in_shift:
					_enter_home_mode()
				_refresh_hud()
				_maybe_show_chapter_modal(tid)
		)
		var b_bg := Color(0.910, 0.961, 0.925) if unlocked else Color(0.945, 0.918, 0.878)
		var b_fg := Color(0.129, 0.431, 0.263) if unlocked else Color(0.47, 0.39, 0.32)
		grid.add_child(_build_cozy_item_card(Portraits.get_ui_icon("icon_career"), h_name, badge_txt, b_bg, b_fg, btn, null, true))
	_modal_list.add_child(grid)
	_add_career_certifications()
	_add_employer_households()

	var row_extra := HBoxContainer.new()
	row_extra.add_theme_constant_override("separation", UiScale.SPACE_2)
	var btn_wish := Button.new()
	btn_wish.set_meta("skip_auto_style", true)
	btn_wish.text = _t("★ Impian (%d/4)" % (_save.get("unlocked_wishlist", []) as Array).size(), "★ Dreams (%d/4)" % (_save.get("unlocked_wishlist", []) as Array).size())
	btn_wish.size_flags_horizontal = Control.SIZE_EXPAND_FILL
	_style_btn(btn_wish, Color(0.176, 0.478, 0.325), Color(0.145, 0.396, 0.271), Color(1.0, 1.0, 1.0))
	btn_wish.pressed.connect(_open_wishlist_modal)
	var btn_book := Button.new()
	btn_book.set_meta("skip_auto_style", true)
	btn_book.text = _t("Buku Cerita", "Story Book")
	btn_book.size_flags_horizontal = Control.SIZE_EXPAND_FILL
	_style_btn(btn_book, Color(0.961, 0.910, 0.827), Color(0.84, 0.72, 0.56), Color(0.361, 0.263, 0.188))
	btn_book.pressed.connect(_open_storybook_modal)
	var btn_misi := Button.new()
	btn_misi.set_meta("skip_auto_style", true)
	btn_misi.text = _t("Misi & Papan Rezeki", "Missions & Blessing Board")
	btn_misi.size_flags_horizontal = Control.SIZE_EXPAND_FILL
	_style_btn(btn_misi, Color(0.902, 0.937, 0.969), Color(0.72, 0.81, 0.90), Color(0.141, 0.329, 0.490))
	btn_misi.pressed.connect(_open_retention_modal)
	row_extra.add_child(btn_wish)
	row_extra.add_child(btn_book)
	row_extra.add_child(btn_misi)
	_modal_list.add_child(row_extra)
	_show_modal()

func _add_career_certifications() -> void:
	var cert_status: Array = Certifications.get_all(_save)
	var claimed_n := 0
	for cert_row in cert_status:
		if bool(cert_row.get("claimed", false)):
			claimed_n += 1
	_add_modal_section(_t("SERTIFIKASI KARIER (%d/%d)" % [claimed_n, cert_status.size()], "CAREER CERTIFICATIONS (%d/%d)" % [claimed_n, cert_status.size()]))
	var hint := Label.new()
	hint.autowrap_mode = TextServer.AUTOWRAP_WORD_SMART
	hint.text = _t("Lima sertifikat ini melengkapi lima tingkatan karier menjadi sepuluh tonggak karier. Setiap sertifikat hanya dapat diklaim sekali.", "These five certifications complete the five career tiers as ten visible career milestones. Each certificate can be claimed once.")
	hint.add_theme_font_size_override("font_size", UiScale.TYPE_CAPTION)
	hint.add_theme_color_override("font_color", Color(0.431, 0.337, 0.255))
	_modal_list.add_child(hint)
	for cert in cert_status:
		var cert_id := String(cert["id"])
		var cert_claimed := bool(cert.get("claimed", false))
		var cert_claimable := bool(cert.get("can_claim", false))
		var cert_card := PanelContainer.new()
		var card_bg := Color(0.910, 0.961, 0.925) if cert_claimed else (Color(1.0, 0.973, 0.933) if cert_claimable else Color(1.0, 1.0, 1.0))
		var card_bd := Color(0.65, 0.84, 0.72) if cert_claimed else (Color(0.776, 0.612, 0.427) if cert_claimable else Color(0.898, 0.831, 0.745))
		cert_card.add_theme_stylebox_override("panel", _make_box(card_bg, card_bd, UiScale.RADIUS_MD, UiScale.SPACE_3, UiScale.SPACE_2))
		var cv := VBoxContainer.new()
		cv.add_theme_constant_override("separation", UiScale.SPACE_1)
		var ch_row := HBoxContainer.new()
		ch_row.add_theme_constant_override("separation", UiScale.SPACE_2)
		var title_lbl := Label.new()
		title_lbl.autowrap_mode = TextServer.AUTOWRAP_WORD_SMART
		title_lbl.size_flags_horizontal = Control.SIZE_EXPAND_FILL
		title_lbl.text = String(cert["title_en"] if _loc() == "en" else cert["title_id"])
		title_lbl.add_theme_font_size_override("font_size", UiScale.TYPE_BODY)
		title_lbl.add_theme_color_override("font_color", Color(0.176, 0.129, 0.094))
		ch_row.add_child(title_lbl)
		var status_lbl := Label.new()
		status_lbl.text = _t("✓ Dimiliki", "✓ Earned") if cert_claimed else (_t("Siap diklaim", "Ready") if cert_claimable else _t("Terkunci", "Locked"))
		status_lbl.add_theme_font_size_override("font_size", UiScale.TYPE_CAPTION)
		status_lbl.add_theme_color_override("font_color", Color(0.129, 0.431, 0.263) if (cert_claimed or cert_claimable) else Color(0.361, 0.263, 0.188))
		ch_row.add_child(status_lbl)
		cv.add_child(ch_row)
		var desc_lbl := Label.new()
		desc_lbl.autowrap_mode = TextServer.AUTOWRAP_WORD_SMART
		desc_lbl.text = String(cert["desc_en"] if _loc() == "en" else cert["desc_id"])
		desc_lbl.add_theme_font_size_override("font_size", UiScale.TYPE_CAPTION)
		desc_lbl.add_theme_color_override("font_color", Color(0.361, 0.263, 0.188))
		cv.add_child(desc_lbl)
		var req_parts: Array = []
		for req in cert.get("requirements", []):
			var mark := "✓" if bool(req.get("met", false)) else "○"
			req_parts.append("%s %s" % [mark, String(req["label_en"] if _loc() == "en" else req["label_id"])])
		var req_lbl := Label.new()
		req_lbl.autowrap_mode = TextServer.AUTOWRAP_WORD_SMART
		req_lbl.text = _t("Syarat: ", "Requirements: ") + " · ".join(req_parts)
		req_lbl.add_theme_font_size_override("font_size", UiScale.TYPE_CAPTION)
		req_lbl.add_theme_color_override("font_color", Color(0.176, 0.129, 0.094))
		cv.add_child(req_lbl)
		var reward_parts: Array = []
		if int(cert.get("reward_rp", 0)) > 0:
			reward_parts.append("+" + I18n.format_balance(int(cert["reward_rp"]), _loc()))
		if int(cert.get("reward_xp", 0)) > 0:
			reward_parts.append("+%d XP" % int(cert["reward_xp"]))
		if float(cert.get("tip_bonus_pct", 0.0)) > 0.0:
			reward_parts.append("+%d%% %s" % [int(round(float(cert["tip_bonus_pct"]) * 100.0)), _t("Tip", "Tips")])
		if int(cert.get("energy_bonus", 0)) > 0:
			reward_parts.append("+%d %s" % [int(cert["energy_bonus"]), _t("Energi", "Energy")])
		var reward_lbl := Label.new()
		reward_lbl.autowrap_mode = TextServer.AUTOWRAP_WORD_SMART
		reward_lbl.text = _t("Hadiah: ", "Reward: ") + " · ".join(reward_parts)
		reward_lbl.add_theme_font_size_override("font_size", UiScale.TYPE_CAPTION)
		reward_lbl.add_theme_color_override("font_color", Color(0.541, 0.322, 0.118))
		cv.add_child(reward_lbl)
		var claim_btn := Button.new()
		claim_btn.set_meta("skip_auto_style", true)
		claim_btn.custom_minimum_size = Vector2(0, UiScale.BUTTON_SM)
		claim_btn.size_flags_horizontal = Control.SIZE_EXPAND_FILL
		claim_btn.disabled = not cert_claimable
		if cert_claimed:
			claim_btn.text = _t("✓ Sertifikat Dimiliki", "✓ Certificate Earned")
			_style_btn(claim_btn, Color(0.925, 0.894, 0.847), Color(0.82, 0.76, 0.68), Color(0.361, 0.263, 0.188))
		elif cert_claimable:
			claim_btn.text = _t("Klaim Sertifikat", "Claim Certificate")
			_style_btn(claim_btn, Color(0.129, 0.431, 0.263), Color(0.10, 0.35, 0.20), Color(1.0, 1.0, 1.0))
			claim_btn.pressed.connect(_claim_certification.bind(cert_id))
		else:
			claim_btn.text = _t("Lengkapi Syarat", "Complete Requirements")
			_style_btn(claim_btn, Color(0.925, 0.894, 0.847), Color(0.82, 0.76, 0.68), Color(0.361, 0.263, 0.188))
		cv.add_child(claim_btn)
		cert_card.add_child(cv)
		_modal_list.add_child(cert_card)

func _claim_certification(cert_id: String) -> void:
	var res := Certifications.claim(_save, cert_id)
	if not bool(res.get("ok", false)):
		return
	_save = res["save"]
	_save = Settings.append_daily_log(_save, {
		"day": int(_save.get("day", 1)),
		"kind": "certification",
		"title_id": "Sertifikasi: " + cert_id,
		"title_en": "Certification: " + cert_id,
		"delta_rp": int(res.get("reward_rp", 0)),
	})
	SaveStore.save_to_slot(_save, _active_slot)
	_play_sfx(_wav_fanfare)
	_refresh_hud()
	call_deferred("_open_career_modal")

func _add_employer_households() -> void:
	var tier_id := String(_save.get("active_tier_id", "kamar_kos"))
	var profiles: Array = MajikanProfiles.get_profiles_for_tier(tier_id)
	if profiles.is_empty():
		return
	var active_id := String(_save.get("active_profile_id", ""))
	_add_modal_section(_t("KELUARGA MAJIKAN (%d)" % profiles.size(), "EMPLOYER HOUSEHOLDS (%d)" % profiles.size()))
	var hint := Label.new()
	hint.autowrap_mode = TextServer.AUTOWRAP_WORD_SMART
	hint.text = _t("Pilih keluarga untuk tingkatan aktif. Gaji, watak, jadwal, suasana rumah, dan cerita mereka berbeda.", "Choose a household for your active tier. Their pay, personality, schedule, home atmosphere and story differ.")
	hint.add_theme_font_size_override("font_size", UiScale.TYPE_CAPTION)
	hint.add_theme_color_override("font_color", Color(0.431, 0.337, 0.255))
	_modal_list.add_child(hint)
	for profile in profiles:
		var pid := String(profile["id"])
		var is_active := pid == active_id
		var pers: Dictionary = MajikanProfiles.get_personality(String(profile.get("personality", "ramah")))
		var card := PanelContainer.new()
		var card_bg := Color(0.910, 0.961, 0.925) if is_active else Color(1.0, 1.0, 1.0)
		var card_bd := Color(0.65, 0.84, 0.72) if is_active else Color(0.898, 0.831, 0.745)
		card.add_theme_stylebox_override("panel", _make_box(card_bg, card_bd, UiScale.RADIUS_MD, UiScale.SPACE_3, UiScale.SPACE_2))
		var row := HBoxContainer.new()
		row.add_theme_constant_override("separation", UiScale.SPACE_3)
		var portrait_frame := PanelContainer.new()
		portrait_frame.custom_minimum_size = Vector2(56, UiScale.BUTTON_LG)
		portrait_frame.size_flags_vertical = Control.SIZE_SHRINK_BEGIN
		portrait_frame.add_theme_stylebox_override("panel", _make_box(Color(0.965, 0.925, 0.867), Color(0.776, 0.612, 0.427), UiScale.RADIUS_SM, UiScale.SPACE_1, UiScale.SPACE_1))
		var portrait_rect := TextureRect.new()
		portrait_rect.texture = Portraits.get_portrait(String(profile.get("portrait_id", "ibu_melati")), "neutral")
		portrait_rect.custom_minimum_size = Vector2(50, 50)
		portrait_rect.expand_mode = TextureRect.EXPAND_IGNORE_SIZE
		portrait_rect.stretch_mode = TextureRect.STRETCH_KEEP_ASPECT_COVERED
		portrait_frame.add_child(portrait_rect)
		row.add_child(portrait_frame)
		var pv := VBoxContainer.new()
		pv.size_flags_horizontal = Control.SIZE_EXPAND_FILL
		pv.add_theme_constant_override("separation", UiScale.SPACE_1)
		var name_row := HBoxContainer.new()
		name_row.add_theme_constant_override("separation", UiScale.SPACE_2)
		var name_lbl := Label.new()
		name_lbl.autowrap_mode = TextServer.AUTOWRAP_WORD_SMART
		name_lbl.size_flags_horizontal = Control.SIZE_EXPAND_FILL
		name_lbl.text = String(profile.get("name", pid))
		name_lbl.add_theme_font_size_override("font_size", UiScale.TYPE_LABEL)
		name_lbl.add_theme_color_override("font_color", Color(0.176, 0.129, 0.094))
		name_row.add_child(name_lbl)
		var status_lbl := Label.new()
		status_lbl.text = _t("✓ Aktif", "✓ Active") if is_active else _t("Tersedia", "Available")
		status_lbl.add_theme_font_size_override("font_size", UiScale.TYPE_CAPTION)
		status_lbl.add_theme_color_override("font_color", Color(0.129, 0.431, 0.263) if is_active else Color(0.541, 0.322, 0.118))
		name_row.add_child(status_lbl)
		pv.add_child(name_row)
		var meta_lbl := Label.new()
		meta_lbl.autowrap_mode = TextServer.AUTOWRAP_WORD_SMART
		meta_lbl.text = _t("%s · Gaji kontrak %s" % [String(pers.get("label_id", "")), I18n.format_balance(int(profile.get("base_pay_rp", 0)), _loc())], "%s · Contract pay %s" % [String(pers.get("label_en", "")), I18n.format_balance(int(profile.get("base_pay_rp", 0)), _loc())])
		meta_lbl.add_theme_font_size_override("font_size", UiScale.TYPE_CAPTION)
		meta_lbl.add_theme_color_override("font_color", Color(0.361, 0.263, 0.188))
		pv.add_child(meta_lbl)
		var sched_lbl := Label.new()
		sched_lbl.autowrap_mode = TextServer.AUTOWRAP_WORD_SMART
		sched_lbl.text = _t("Jadwal: %s" % String(profile.get("schedule_en" if _loc() == "en" else "schedule_id", "")), "Schedule: %s" % String(profile.get("schedule_en" if _loc() == "en" else "schedule_id", "")))
		sched_lbl.add_theme_font_size_override("font_size", UiScale.TYPE_CAPTION)
		sched_lbl.add_theme_color_override("font_color", Color(0.361, 0.263, 0.188))
		pv.add_child(sched_lbl)
		var hook_lbl := Label.new()
		hook_lbl.autowrap_mode = TextServer.AUTOWRAP_WORD_SMART
		hook_lbl.text = _t("Cerita keluarga: %s" % String(profile.get("story_hook_en" if _loc() == "en" else "story_hook_id", "")), "Family story: %s" % String(profile.get("story_hook_en" if _loc() == "en" else "story_hook_id", "")))
		hook_lbl.add_theme_font_size_override("font_size", UiScale.TYPE_CAPTION)
		hook_lbl.add_theme_color_override("font_color", Color(0.541, 0.322, 0.118))
		pv.add_child(hook_lbl)
		var choose_btn := Button.new()
		choose_btn.set_meta("skip_auto_style", true)
		choose_btn.custom_minimum_size = Vector2(0, UiScale.BUTTON_SM)
		choose_btn.size_flags_horizontal = Control.SIZE_EXPAND_FILL
		if is_active:
			choose_btn.text = _t("✓ Sedang Bekerja di Sini", "✓ Currently Working Here")
			choose_btn.disabled = true
			_style_btn(choose_btn, Color(0.925, 0.894, 0.847), Color(0.82, 0.76, 0.68), Color(0.361, 0.263, 0.188))
		elif _in_shift:
			choose_btn.text = _t("Selesaikan Shift Dulu", "Finish the Shift First")
			choose_btn.disabled = true
			_style_btn(choose_btn, Color(0.925, 0.894, 0.847), Color(0.82, 0.76, 0.68), Color(0.361, 0.263, 0.188))
		else:
			choose_btn.text = _t("Pilih Keluarga", "Choose Household")
			_style_btn(choose_btn, Color(0.129, 0.431, 0.263), Color(0.10, 0.35, 0.20), Color(1.0, 1.0, 1.0))
			choose_btn.pressed.connect(_choose_employer_household.bind(pid))
		pv.add_child(choose_btn)
		row.add_child(pv)
		card.add_child(row)
		_modal_list.add_child(card)

func _choose_employer_household(profile_id: String) -> void:
	var res := Progression.select_employer_profile(_save, profile_id)
	if not bool(res.get("ok", false)):
		_show_toast(_t("Keluarga ini belum bisa dipilih sekarang.", "This household cannot be selected right now."))
		return
	_save = res["save"]
	SaveStore.save_to_slot(_save, _active_slot)
	_play_sfx(_wav_click)
	_refresh_hud()
	call_deferred("_open_career_modal")

func _claim_rezeki(track: String) -> void:
	var res := Retention.claim_board_reward(_save, _today_date_str(), track)
	if not bool(res.get("ok", false)):
		return
	_save = res["save"]
	SaveStore.save_to_slot(_save, _active_slot)
	var reward: Dictionary = res.get("reward", {})
	var toast_txt := ""
	if track == "hemat":
		toast_txt = _t("Papan Rezeki: +%s · +%d XP", "Blessing Board: +%s · +%d XP") % [I18n.format_balance(int(reward["rp"]), _loc()), int(reward["xp"])]
	else:
		toast_txt = _t("Papan Rezeki: +%d semangat · +%d energi", "Blessing Board: +%d mood · +%d energy") % [int(reward["mood"]), int(reward["energy"])]
	if bool(res.get("cycle_completed", false)):
		toast_txt += _t(" · siklus selesai!", " · cycle complete!")
	_play_sfx(_wav_fanfare if bool(res.get("cycle_completed", false)) else _wav_coin)
	_show_toast(toast_txt, "player", "happy")
	call_deferred("_open_retention_modal")
	_refresh_hud()

func _open_retention_modal() -> void:
	_clear_modal()
	var today_s := _today_date_str()
	_save = Retention.sync_daily_login(_save, today_s)["save"]
	_modal_title.text = _t("Papan Rezeki, Misi & Lencana", "Blessing Board, Missions & Badges")

	var board_state: Dictionary = Retention.get_board_state(_save, today_s)
	var board_day := int(board_state["day"])
	var board_can_claim := bool(board_state["can_claim"])
	var board_reason := String(board_state["reason"])
	_add_modal_section(_t("PAPAN REZEKI · 30 CAP", "BLESSING BOARD · 30 STAMPS"))
	var board_intro := Label.new()
	board_intro.autowrap_mode = TextServer.AUTOWRAP_WORD_SMART
	board_intro.add_theme_font_size_override("font_size", UiScale.TYPE_BODY)
	board_intro.add_theme_color_override("font_color", Color(0.361, 0.263, 0.188))
	board_intro.text = _t("Satu cap setiap hari. Pilih satu jalur: Hemat (uang & XP) atau Tenang (semangat & energi). Jalur lain hangus untuk hari itu.", "One stamp per day. Choose one track: Savings (money & XP) or Calm (mood & energy). The other track is forfeited for that day.")
	_modal_list.add_child(board_intro)
	var board_scene := RetentionBoardScene.new()
	_modal_list.add_child(board_scene)
	board_scene.configure(board_day, int(board_state["cycle"]), String(board_state["marks"]), board_can_claim, board_reason == "claimed_today")
	var board_status := Label.new()
	board_status.autowrap_mode = TextServer.AUTOWRAP_WORD_SMART
	board_status.add_theme_font_size_override("font_size", UiScale.TYPE_BODY)
	if board_can_claim:
		board_status.add_theme_color_override("font_color", Color(0.129, 0.431, 0.263))
		board_status.text = _t("Siklus %d · Cap %d/30 tersedia hari ini." % [int(board_state["cycle"]) + 1, board_day], "Cycle %d · Stamp %d/30 is available today." % [int(board_state["cycle"]) + 1, board_day])
	elif board_reason == "claimed_today":
		board_status.add_theme_color_override("font_color", Color(0.361, 0.263, 0.188))
		if board_day == 1 and int(board_state["cycle"]) > 0:
			board_status.text = _t("Siklus %d selesai! Siklus %d dimulai besok." % [int(board_state["cycle"]), int(board_state["cycle"]) + 1], "Cycle %d complete! Cycle %d starts tomorrow." % [int(board_state["cycle"]), int(board_state["cycle"]) + 1])
		else:
			board_status.text = _t("Siklus %d · Cap %d/30 sudah dicap hari ini; cap %d/30 berikutnya besok." % [int(board_state["cycle"]) + 1, board_day - 1, board_day], "Cycle %d · Stamp %d/30 stamped today; next stamp %d/30 tomorrow." % [int(board_state["cycle"]) + 1, board_day - 1, board_day])
	else:
		board_status.add_theme_color_override("font_color", Color(0.55, 0.20, 0.12))
		board_status.text = _t("Jam perangkat mundur — cap belum bisa diklaim.", "Device clock is behind — the stamp cannot be claimed yet.")
	_modal_list.add_child(board_status)
	var stamp_prefix := _t("Cap %d · ", "Stamp %d · ") % board_day
	if not board_can_claim:
		if board_reason == "claimed_today":
			stamp_prefix = _t("Besok · Cap %d · ", "Tomorrow · Stamp %d · ") % board_day
		else:
			stamp_prefix = _t("Terkunci · Cap %d · ", "Locked · Stamp %d · ") % board_day
	var board_hemat: Dictionary = Retention.get_board_reward(board_day, "hemat")
	var board_tenang: Dictionary = Retention.get_board_reward(board_day, "tenang")
	var btn_board_hemat := Button.new()
	btn_board_hemat.set_meta("skip_auto_style", true)
	btn_board_hemat.size_flags_horizontal = Control.SIZE_EXPAND_FILL
	btn_board_hemat.custom_minimum_size = Vector2(0, UiScale.BUTTON_MD)
	btn_board_hemat.text = stamp_prefix + _t("Hemat: +%s · +%d XP", "Savings: +%s · +%d XP") % [I18n.format_balance(int(board_hemat["rp"]), _loc()), int(board_hemat["xp"])]
	if board_can_claim:
		_style_btn(btn_board_hemat, Color(0.86, 0.66, 0.24), Color(0.74, 0.55, 0.17), Color(0.176, 0.129, 0.094))
	else:
		btn_board_hemat.disabled = true
		_style_btn(btn_board_hemat, Color(0.98, 0.94, 0.86), Color(0.84, 0.76, 0.60), Color(0.49, 0.38, 0.26))
	btn_board_hemat.pressed.connect(func(): _claim_rezeki("hemat"))
	_modal_list.add_child(btn_board_hemat)
	var btn_board_tenang := Button.new()
	btn_board_tenang.set_meta("skip_auto_style", true)
	btn_board_tenang.size_flags_horizontal = Control.SIZE_EXPAND_FILL
	btn_board_tenang.custom_minimum_size = Vector2(0, UiScale.BUTTON_MD)
	btn_board_tenang.text = stamp_prefix + _t("Tenang: +%d Semangat · +%d Energi", "Calm: +%d Mood · +%d Energy") % [int(board_tenang["mood"]), int(board_tenang["energy"])]
	if board_can_claim:
		_style_btn(btn_board_tenang, Color(0.176, 0.478, 0.325), Color(0.145, 0.396, 0.271), Color(1.0, 1.0, 1.0))
	else:
		btn_board_tenang.disabled = true
		_style_btn(btn_board_tenang, Color(0.910, 0.961, 0.925), Color(0.75, 0.86, 0.78), Color(0.24, 0.46, 0.32))
	btn_board_tenang.pressed.connect(func(): _claim_rezeki("tenang"))
	_modal_list.add_child(btn_board_tenang)
	_add_modal_section(_t("STREAK 7 HARI", "7-DAY STREAK"))

	var streak_day := clampi(int(_save.get("login_streak", 1)), 1, 7)
	var rw: Dictionary = Retention.STREAK_REWARDS[streak_day - 1]
	var can_claim := String(_save.get("streak_claimed_date", "")) != today_s
	var btn_streak := Button.new()
	btn_streak.set_meta("skip_auto_style", true)
	var rw_lbl := String(rw["label_en"] if _loc() == "en" else rw["label_id"])
	var rw_prefix := "Day %d: " % streak_day if _loc() == "en" else "Hari %d: " % streak_day
	if rw_lbl.begins_with(rw_prefix):
		rw_lbl = rw_lbl.substr(rw_prefix.length())
	if can_claim:
		btn_streak.text = _t("★ Klaim Streak Hari %d: %s (+%s, +%d XP)" % [streak_day, rw_lbl, I18n.format_balance(int(rw["rp"]), "id"), int(rw["xp"])], "★ Claim Day %d Streak: %s (+%s, +%d XP)" % [streak_day, rw_lbl, I18n.format_balance(int(rw["rp"]), "en"), int(rw["xp"])])
		_style_btn(btn_streak, Color(0.176, 0.478, 0.325), Color(0.145, 0.396, 0.271), Color(1.0, 1.0, 1.0))
	else:
		btn_streak.text = _t("✓ Streak Hari %d/7 Sudah Diklaim Hari Ini" % streak_day, "✓ Day %d/7 Streak Claimed Today" % streak_day)
		btn_streak.disabled = true
		_style_btn(btn_streak, Color(0.910, 0.961, 0.925), Color(0.75, 0.86, 0.78), Color(0.24, 0.46, 0.32))
	btn_streak.pressed.connect(func():
		var cl := Retention.claim_streak_reward(_save, _today_date_str())
		if cl["ok"]:
			_save = cl["save"]
			SaveStore.save_to_slot(_save, _active_slot)
			_play_sfx(_wav_fanfare)
			_show_toast(_t("Bonus Streak Hari %d diklaim!" % streak_day, "Day %d Streak bonus claimed!" % streak_day), "player", "happy")
			call_deferred("_open_retention_modal")
			_refresh_hud()
	)
	_modal_list.add_child(btn_streak)

	_add_modal_section(_t("MISI HARIAN", "DAILY MISSIONS"))
	for m in Retention.get_active_missions(_save, today_s, _loc()):
		var mid := String(m["id"])
		var btn_m := Button.new()
		btn_m.set_meta("skip_auto_style", true)
		if bool(m["claimed"]):
			btn_m.text = "✓ %s (%s)" % [String(m["label"]), _t("Selesai", "Claimed")]
			btn_m.disabled = true
			_style_btn(btn_m, Color(0.910, 0.961, 0.925), Color(0.78, 0.86, 0.80), Color(0.24, 0.46, 0.32))
		elif bool(m["done"]):
			btn_m.text = "★ %s (%d/%d) — %s +%s" % [String(m["label"]), int(m["current"]), int(m["target"]), _t("Klaim", "Claim"), I18n.format_balance(int(m["rp"]), _loc())]
			_style_btn(btn_m, Color(0.176, 0.478, 0.325), Color(0.145, 0.396, 0.271), Color(1.0, 1.0, 1.0))
		else:
			btn_m.text = "○ %s (%d/%d) · +%s" % [String(m["label"]), int(m["current"]), int(m["target"]), I18n.format_balance(int(m["rp"]), _loc())]
			btn_m.disabled = true
			_style_btn(btn_m, Color(1.0, 1.0, 1.0), Color(0.898, 0.831, 0.745), Color(0.431, 0.337, 0.255))
		btn_m.pressed.connect(func():
			var cm := Retention.claim_mission_reward(_save, mid, _today_date_str())
			if cm["ok"]:
				_save = cm["save"]
				SaveStore.save_to_slot(_save, _active_slot)
				_play_sfx(_wav_coin)
				call_deferred("_open_retention_modal")
				_refresh_hud()
		)
		_modal_list.add_child(btn_m)

	var unlocked_bd: Array = _save.get("unlocked_badges", [])
	var bd_card := PanelContainer.new()
	bd_card.add_theme_stylebox_override("panel", _make_box(Color(1.0, 1.0, 1.0), Color(0.898, 0.831, 0.745), UiScale.RADIUS_MD, UiScale.SPACE_3, UiScale.SPACE_3))
	var bd_v := VBoxContainer.new()
	bd_v.add_theme_constant_override("separation", UiScale.SPACE_1)
	var bd_lbl := Label.new()
	var bd_names: Array = []
	for raw_bid in unlocked_bd:
		var bid := String(raw_bid)
		if Retention.BADGES.has(bid):
			bd_names.append(String(Retention.BADGES[bid]["label_en" if _loc() == "en" else "label_id"]))
	bd_lbl.autowrap_mode = TextServer.AUTOWRAP_WORD_SMART
	bd_lbl.text = "★ %s (%d/%d): %s" % [_t("Lencana", "Badges"), unlocked_bd.size(), Retention.BADGES.size(), ", ".join(bd_names) if bd_names.size() > 0 else _t("Belum ada", "None yet")]
	bd_lbl.add_theme_font_size_override("font_size", UiScale.TYPE_BODY)
	bd_lbl.add_theme_color_override("font_color", Color(0.541, 0.322, 0.118))
	var bd_bar := ProgressBar.new()
	bd_bar.custom_minimum_size = Vector2(0, 8)
	bd_bar.max_value = maxi(1, Retention.BADGES.size())
	bd_bar.value = unlocked_bd.size()
	bd_bar.show_percentage = false
	_style_bar(bd_bar, Color(0.176, 0.478, 0.325), Color(0.925, 0.890, 0.835))
	bd_v.add_child(bd_lbl)
	bd_v.add_child(bd_bar)
	bd_card.add_child(bd_v)
	_modal_list.add_child(bd_card)
	_show_modal()

func _perform_sleep_recharge() -> void:
	if _is_sleeping:
		return
	_is_sleeping = true
	player.cancel_movement()
	player.movement_locked = true
	_reset_joystick()
	var prev_pos := player.position
	var prev_rot := player.rotation
	# Cozy bed-lay pose cleanly atop single bed mattress (Godot -1.62, 0.66, -1.32)
	var cs_p := player.find_child("_ContactShadow", false, false) as Node3D
	if cs_p != null:
		cs_p.visible = false
	player.position = Vector3(-1.62, 0.66, -1.32)
	player.rotation = Vector3(-PI * 0.50, 0.0, 0.0)
	_play_sfx(_wav_sleep)
	_spawn_float_popup(player.position + Vector3(0.0, 0.45, 0.0), "Zzz...", Color(0.68, 0.88, 1.0))
	await get_tree().create_timer(0.85).timeout
	player.rotation = prev_rot
	player.position = Vector3(-0.95, 0.0, -0.85) if _world_mode == "home" else prev_pos
	if cs_p != null:
		cs_p.visible = true
	player.movement_locked = false
	_is_sleeping = false

	var sl := LifeRhythm.sleep_in_bed(_save, _save.get("unlocked_kos_upgrades", []))
	_save = sl["save"]
	_save = Progression.tick_courier_orders(_save, 9999.0)
	var rem_chk := WishlistStory.check_remittance_deadline(_save)
	_save = rem_chk["save"]
	_last_prayer_id = ""
	SaveStore.save_to_slot(_save, _active_slot)
	_play_sfx(_wav_rooster)
	_play_sfx(_wav_fanfare)
	_refresh_atmosphere()
	_refresh_hud()
	if bool(rem_chk.get("penalty_applied", false)):
		_show_toast(_t("Batas kiriman kampung Hari 10 terlewat — semangat berkurang!", "Day-10 village remittance deadline missed — mood dropped!"), "ibu_kampung", "worried")
	var thr := int(sl.get("thr_bonus_rp", 0))
	var passive_inc := int(sl.get("passive_income_rp", 0))
	var season := String(sl.get("season", "biasa"))
	if thr > 0:
		_show_toast(_t("Selamat Lebaran! Dapat THR Majikan +%s & Energi 100%%!" % I18n.format_balance(thr, "id"), "Happy Eid! Employer THR +%s & Energy 100%%!" % I18n.format_balance(thr, "en")), "player", "happy")
	elif passive_inc > 0:
		_show_toast(_t("Selamat pagi Hari %d! Usaha milikmu menghasilkan +%s pasif!" % [int(sl["day"]), I18n.format_balance(passive_inc, "id")], "Morning Day %d! Your businesses earned +%s passive income!" % [int(sl["day"]), I18n.format_balance(passive_inc, "en")]), "player", "happy")
	elif season == "ramadhan":
		_show_toast(_t("Sahur & Tidur nyenyak! Bulan Ramadhan Hari %d — Energi 100%%." % int(sl["day"]), "Suhoor & rested! Ramadhan Day %d — Energy 100%%." % int(sl["day"])), "player", "happy")
	else:
		_show_toast(_t("Tidur nyenyak! Hari %d dimulai — Energi 100%% & Mood segar." % int(sl["day"]), "Well rested! Day %d begins — Energy 100%% & fresh Mood." % int(sl["day"])), "player", "happy")
	var sleep_tier := CareerTiers.get_tier(String(_save.get("active_tier_id", "kamar_kos")))
	if Progression.should_collect_weekly_rent(_save, sleep_tier):
		_open_rent_modal()

func _trigger_prayer_action() -> void:
	var cur_day := maxi(1, int(_save.get("day", 1)))
	var g_min := int(_save.get("game_minutes", 360))
	var pid := _last_prayer_id
	if pid == "":
		if g_min < 630:
			pid = "subuh"
		elif g_min < 870:
			pid = "dzuhur"
		elif g_min < 1080:
			pid = "ashar"
		elif g_min < 1155:
			pid = "maghrib"
		else:
			pid = "isya"
	var res := LifeRhythm.perform_prayer(_save, pid, cur_day)
	if not bool(res["ok"]):
		_show_toast(_t("Sudah sholat untuk waktu ini — tetap semangat ya!", "Already prayed for this time — stay blessed!"))
		return
	_save = res["save"]
	if _in_shift:
		_call_state["mood"] = clampi(int(_call_state.get("mood", 60)) + 12, 0, 100)
	SaveStore.save_to_slot(_save, _active_slot)
	_play_sfx(_wav_prayer)
	_refresh_hud()
	if bool(res.get("got_takjil", false)):
		_show_toast(_t("Alhamdulillah Sholat Maghrib & Buka Puasa! (+20 Energi, +27 Mood)", "Maghrib prayer & Iftar! (+20 Energy, +27 Mood)"), "player", "happy")
	elif _in_shift:
		_show_toast(_t("Majikan izin sholat sebentar! (+12 Mood, +5 XP)", "Employer gave prayer break! (+12 Mood, +5 XP)"), "player", "happy")
	else:
		_show_toast(_t("Hati tenang selesai sholat! (+12 Mood, +5 XP)", "Peaceful after prayer! (+12 Mood, +5 XP)"), "player", "happy")

func _trigger_rongsok_action() -> void:
	var chk := SideForaging.can_gather(_save, "rongsok")
	if not bool(chk.get("ok", false)):
		var reason := String(chk.get("reason", ""))
		if reason == "kurang_energi":
			_show_toast(_t("Energi kurang untuk pilah rongsok (butuh 4)", "Not enough energy to sort recyclables (needs 4)"), "player", "tired")
		elif reason == "sudah_ambil":
			_show_toast(_t("Sudah setor rongsok hari ini, cari lagi besok ya!", "Already sorted recyclables today, look again tomorrow!"), "player", "neutral")
		return
	var res := SideForaging.perform_gather(_save, "rongsok", _loc())
	if bool(res.get("ok", false)):
		_save = res["save"]
		var rew_rp := int(res.get("delta_rp", 0))
		_save = Settings.append_daily_log(_save, {
			"day": int(_save.get("day", 1)),
			"kind": "forage",
			"title_id": "Setor Rongsok Madura",
			"title_en": "Recyclables Drop-off",
			"delta_rp": rew_rp,
		})
		SaveStore.save_to_slot(_save, _active_slot)
		_play_sfx(_wav_coin)
		_spawn_float_popup(player.position + Vector3(0.0, 1.85, 0.0), "+%s  +8 XP" % I18n.format_balance(rew_rp, _loc()))
		_show_toast(_t("Setor rongsok ke loak Madura: +%s (+8 XP, -4 Energi)" % I18n.format_balance(rew_rp, _loc()), "Sold recyclables to junk dealer: +%s (+8 XP, -4 Energy)" % I18n.format_balance(rew_rp, _loc())), "player", "happy")
		_refresh_atmosphere()
		_refresh_hud()

func _trigger_herbal_action() -> void:
	var chk := SideForaging.can_gather(_save, "herbal")
	if not bool(chk.get("ok", false)):
		var reason := String(chk.get("reason", ""))
		if reason == "kurang_energi":
			_show_toast(_t("Energi kurang untuk seduh herbal (butuh 3)", "Not enough energy to brew herbs (needs 3)"), "player", "tired")
		elif reason == "sudah_ambil":
			_show_toast(_t("Sudah petik herbal hari ini, tunggu daun segar besok ya!", "Already picked herbs today, wait for fresh leaves tomorrow!"), "player", "neutral")
		return
	var res := SideForaging.perform_gather(_save, "herbal", _loc())
	if bool(res.get("ok", false)):
		_save = res["save"]
		_save = Settings.append_daily_log(_save, {
			"day": int(_save.get("day", 1)),
			"kind": "forage",
			"title_id": "Seduhan Herbal Pandan",
			"title_en": "Pandan Herbal Brew",
			"delta_rp": 0,
		})
		SaveStore.save_to_slot(_save, _active_slot)
		_play_sfx(_wav_fanfare)
		_spawn_float_popup(player.position + Vector3(0.0, 1.85, 0.0), "+14 Mood  +10 Energi")
		_show_toast(_t("Seduh teh pandan & jeruk purut hangat: +14 Semangat, +10 Energi (+6 XP)", "Brewed hot pandan & kaffir tea: +14 Mood, +10 Energy (+6 XP)"), "player", "happy")
		_refresh_atmosphere()
		_refresh_hud()

func _open_low_energy_modal(cur_e: int) -> void:
	_clear_modal()
	_modal_title.text = _t("Energi Menipis (%d%%)" % cur_e, "Low Energy (%d%%)" % cur_e)
	var lbl := Label.new()
	lbl.autowrap_mode = TextServer.AUTOWRAP_WORD_SMART
	lbl.add_theme_font_size_override("font_size", UiScale.TYPE_BODY)
	lbl.add_theme_color_override("font_color", Color(0.176, 0.129, 0.094))
	lbl.text = _t("Energi tinggal %d%%! Sebaiknya pulang ke kamar dan Tidur di Kasur (Gratis, 100%%) sebelum kerja shift baru." % cur_e, "Energy is at %d%%! Head to your room and sleep in bed (Free, 100%%) before starting a shift." % cur_e)
	_modal_list.add_child(lbl)
	var b_home := Button.new()
	b_home.set_meta("skip_auto_style", true)
	b_home.text = _t("Pulang ke Kamar untuk Tidur", "Go Back to Room to Sleep")
	_style_btn(b_home, Color(0.176, 0.478, 0.325), Color(0.145, 0.396, 0.271), Color(1.0, 1.0, 1.0))
	b_home.pressed.connect(func():
		_modal_backdrop.visible = false
		_enter_home_mode()
	)
	_modal_list.add_child(b_home)
	var b_go := Button.new()
	b_go.set_meta("skip_auto_style", true)
	b_go.text = _t("Tetap Mulai Shift Sekarang", "Start Shift Anyway")
	b_go.pressed.connect(func():
		_modal_backdrop.visible = false
		_start_shift(true)
	)
	_modal_list.add_child(b_go)
	_show_modal()

func _open_storybook_modal() -> void:
	_clear_modal()
	_modal_title.text = _t("Buku Cerita Perjalanan ART", "ART Journey Story Book")
	var sub := Label.new()
	sub.autowrap_mode = TextServer.AUTOWRAP_WORD_SMART
	sub.text = _t("Setiap langkah kariermu dari kamar kos hingga Cluster Elite tercatat di sini.", "Every milestone from your simple kos room to Cluster Elite is recorded here.")
	sub.add_theme_font_size_override("font_size", UiScale.TYPE_BODY)
	sub.add_theme_color_override("font_color", Color(0.431, 0.337, 0.255))
	_modal_list.add_child(sub)
	for entry in WishlistStory.get_storybook_entries(_save, _loc()):
		var btn := Button.new()
		btn.set_meta("skip_auto_style", true)
		var ok_u := bool(entry["unlocked"])
		if ok_u:
			btn.text = "★ %s — %s" % [String(entry["title"]), _t("Baca", "Read")]
			_style_btn(btn, Color(1.0, 1.0, 1.0), Color(0.84, 0.74, 0.62), Color(0.176, 0.129, 0.094))
			var ch_dict: Dictionary = entry["chapter"]
			btn.pressed.connect(func(): _open_chapter_modal(ch_dict))
		else:
			btn.text = "%s · %s %d XP" % [String(entry["title"]), _t("Buka di", "Unlocks at"), int(entry["min_xp"])]
			btn.disabled = true
			_style_btn(btn, Color(0.925, 0.894, 0.847), Color(0.82, 0.76, 0.68), Color(0.361, 0.263, 0.188))
		_modal_list.add_child(btn)
	var unlocked_cl: Array = _save.get("unlocked_clues", [])
	_add_modal_section(_t("JEJAK RUMAH & CERITA WARGA (%d/%d)" % [unlocked_cl.size(), HouseholdClues.CLUES.size()], "HOUSEHOLD CLUES & STORIES (%d/%d)" % [unlocked_cl.size(), HouseholdClues.CLUES.size()]))
	if unlocked_cl.is_empty():
		var empty_cl := Label.new()
		empty_cl.autowrap_mode = TextServer.AUTOWRAP_WORD_SMART
		empty_cl.text = _t("Cari kilauan emas saat shift untuk menemukan cerita hangat di balik rumah majikan.", "Inspect golden sparkles during shifts to uncover hidden stories inside each household.")
		empty_cl.add_theme_font_size_override("font_size", UiScale.TYPE_BODY)
		empty_cl.add_theme_color_override("font_color", Color(0.431, 0.337, 0.255))
		_modal_list.add_child(empty_cl)
	else:
		for raw_cid in unlocked_cl:
			var scid := String(raw_cid)
			if not HouseholdClues.CLUES.has(scid):
				continue
			var cl_d: Dictionary = HouseholdClues.CLUES[scid]
			var cl_card := PanelContainer.new()
			cl_card.add_theme_stylebox_override("panel", _make_box(Color(1.0, 1.0, 1.0), Color(0.898, 0.831, 0.745), UiScale.RADIUS_MD, UiScale.SPACE_3, UiScale.SPACE_3))
			var cl_v := VBoxContainer.new()
			cl_v.add_theme_constant_override("separation", UiScale.SPACE_1)
			var cl_t := Label.new()
			cl_t.text = "★ %s" % String(cl_d["title_en" if _loc() == "en" else "title_id"])
			cl_t.add_theme_font_size_override("font_size", UiScale.TYPE_BODY)
			cl_t.add_theme_color_override("font_color", Color(0.541, 0.322, 0.118))
			var cl_b := Label.new()
			cl_b.autowrap_mode = TextServer.AUTOWRAP_WORD_SMART
			cl_b.text = String(cl_d["story_en" if _loc() == "en" else "story_id"])
			cl_b.add_theme_font_size_override("font_size", UiScale.TYPE_CAPTION)
			cl_b.add_theme_color_override("font_color", Color(0.176, 0.129, 0.094))
			cl_v.add_child(cl_t)
			cl_v.add_child(cl_b)
			cl_card.add_child(cl_v)
			_modal_list.add_child(cl_card)
	var cult_btn := Button.new()
	cult_btn.set_meta("skip_auto_style", true)
	cult_btn.text = _t("Kamus Budaya Indonesia (Cultural Notes)", "Indonesian Cultural Notes (Glossary)")
	_style_btn(cult_btn, Color(0.902, 0.937, 0.969), Color(0.72, 0.81, 0.90), Color(0.141, 0.329, 0.490))
	cult_btn.pressed.connect(func(): call_deferred("_open_cultural_notes_modal"))
	_modal_list.add_child(cult_btn)
	_show_modal()

func _open_village_letters_modal(letter_id: String = "") -> void:
	var day := int(_save.get("day", 1))
	var seen := VillageLetters.mark_seen(_save, day)
	if bool(seen.get("changed", false)):
		_save = seen["save"]
		SaveStore.save_to_slot(_save, _active_slot)
	_clear_modal()
	_modal_title.text = _t("Surat dari Kampung", "Letters from Home")
	var board := VillageLettersBoardScene.new()
	_modal_list.add_child(board)
	board.setup(_save, _loc(), letter_id)
	board.reply_requested.connect(_reply_village_letter)
	_show_modal()

func _reply_village_letter(letter_id: String, reply_index: int) -> void:
	var res := VillageLetters.reply(_save, letter_id, reply_index, int(_save.get("day", 1)))
	if not bool(res.get("ok", false)):
		match String(res.get("reason", "")):
			"already_replied":
				_show_toast(_t("Surat ini sudah kamu balas.", "You have already replied to this letter."))
			"letter_locked":
				_show_toast(_t("Surat ini belum terbuka.", "This letter has not opened yet."))
			_:
				_show_toast(_t("Balasan belum bisa dikirim.", "The reply could not be sent."))
		return
	_save = res["save"]
	_play_sfx(_wav_click)
	var mood_gain := int(res.get("mood_gain", 0))
	_show_toast(_t(
		"Balasanmu dikirim ke kampung. +%d semangat." % mood_gain,
		"Your reply is on its way home. +%d mood." % mood_gain
	), "player", "happy")
	SaveStore.save_to_slot(_save, _active_slot)
	_open_village_letters_modal(letter_id)
	_refresh_hud()

func _open_dilemma_modal(dilemma: Dictionary) -> void:
	if dilemma.is_empty():
		return
	_clear_modal()
	if _btn_modal_close != null:
		_btn_modal_close.visible = false
	var did := String(dilemma.get("id", ""))
	_modal_title.text = String(dilemma["title_en" if _loc() == "en" else "title_id"])
	var card := PanelContainer.new()
	card.add_theme_stylebox_override("panel", _make_box(Color(1.0, 1.0, 1.0), Color(0.898, 0.831, 0.745), UiScale.RADIUS_MD, UiScale.SPACE_4, UiScale.SPACE_3))
	var row := HBoxContainer.new()
	row.add_theme_constant_override("separation", UiScale.SPACE_3)
	var p_frame := PanelContainer.new()
	p_frame.custom_minimum_size = Vector2(68, UiScale.BUTTON_PRIMARY)
	p_frame.size_flags_vertical = Control.SIZE_SHRINK_BEGIN
	p_frame.add_theme_stylebox_override("panel", _make_box(Color(0.965, 0.925, 0.867), Color(0.776, 0.612, 0.427), UiScale.RADIUS_MD, UiScale.SPACE_1, UiScale.SPACE_1))
	var p_rect := TextureRect.new()
	p_rect.texture = Portraits.get_portrait(String(dilemma.get("speaker_id", "player")), "neutral")
	p_rect.custom_minimum_size = Vector2(62, UiScale.BUTTON_PRIMARY)
	p_rect.expand_mode = TextureRect.EXPAND_IGNORE_SIZE
	p_rect.stretch_mode = TextureRect.STRETCH_KEEP_ASPECT_COVERED
	p_frame.add_child(p_rect)
	row.add_child(p_frame)
	var body := Label.new()
	body.autowrap_mode = TextServer.AUTOWRAP_WORD_SMART
	body.size_flags_horizontal = Control.SIZE_EXPAND_FILL
	body.text = String(dilemma["prompt_en" if _loc() == "en" else "prompt_id"])
	body.add_theme_font_size_override("font_size", UiScale.TYPE_BODY)
	body.add_theme_color_override("font_color", Color(0.176, 0.129, 0.094))
	row.add_child(body)
	card.add_child(row)
	_modal_list.add_child(card)
	var choices: Array = dilemma.get("choices", [])
	for ci in range(choices.size()):
		var ch: Dictionary = choices[ci]
		var cbtn := Button.new()
		cbtn.set_meta("skip_auto_style", true)
		var req_up := String(ch.get("required_upgrade", ""))
		var has_up := req_up.is_empty() or (req_up in (_save.get("unlocked_kos_upgrades", []) as Array))
		var base_txt := String(ch["label_en" if _loc() == "en" else "label_id"])
		if not req_up.is_empty():
			if has_up:
				cbtn.text = "★ " + base_txt
				_style_btn(cbtn, Color(0.129, 0.431, 0.263), Color(0.10, 0.35, 0.20), Color(1.0, 1.0, 1.0))
			else:
				var up_cfg: Dictionary = Progression.KOS_UPGRADES.get(req_up, {})
				var up_name := String(up_cfg.get("label_en" if _loc() == "en" else "label_id", req_up)).split("(", false, 1)[0].strip_edges()
				cbtn.text = _t("[Terkunci: Butuh %s] %s" % [up_name, base_txt], "[Locked: Needs %s] %s" % [up_name, base_txt])
				cbtn.disabled = true
				_style_btn(cbtn, Color(0.93, 0.90, 0.86), Color(0.82, 0.76, 0.70), Color(0.55, 0.45, 0.35))
		elif ci == 0:
			cbtn.text = base_txt
			_style_btn(cbtn, Color(0.176, 0.478, 0.325), Color(0.145, 0.396, 0.271), Color(1.0, 1.0, 1.0))
		else:
			cbtn.text = base_txt
			_style_btn(cbtn, Color(1.0, 1.0, 1.0), Color(0.84, 0.74, 0.62), Color(0.176, 0.129, 0.094))
		cbtn.pressed.connect(func():
			var res := HouseholdDilemmas.resolve_choice(_save, _call_state, _shift, did, ci)
			if bool(res["ok"]):
				_save = res["save"]
				_call_state = res["call_state"]
				_shift = res["shift"]
				if int(res["delta_rp"]) != 0:
					_save = Settings.append_daily_log(_save, {
						"day": int(_save.get("day", 1)),
						"kind": "dilemma",
						"title_id": String(dilemma["title_id"]),
						"title_en": String(dilemma["title_en"]),
						"delta_rp": int(res["delta_rp"]),
					})
				SaveStore.save_to_slot(_save, _active_slot)
				_modal_backdrop.visible = false
				_play_sfx(_wav_coin)
				_show_toast(String(res["outcome_en" if _loc() == "en" else "outcome_id"]), String(res.get("speaker_id", "player")), "happy")
				_refresh_hud()
		)
		_modal_list.add_child(cbtn)
	_show_modal()

func _open_neighbor_quest_modal(quest: Dictionary, npc: Dictionary) -> void:
	_clear_modal()
	var nid := String(npc.get("id", "pak_rt"))
	var q_title := String(quest.get("title_en" if _loc() == "en" else "title_id", ""))
	_modal_title.text = "%s · %s" % [String(npc.get("label_en" if _loc() == "en" else "label_id")), q_title]

	var card := PanelContainer.new()
	card.add_theme_stylebox_override("panel", _make_box(Color(1.0, 1.0, 1.0), Color(0.898, 0.831, 0.745), UiScale.RADIUS_MD, UiScale.SPACE_3, UiScale.SPACE_3))
	var row := HBoxContainer.new()
	row.add_theme_constant_override("separation", UiScale.SPACE_3)
	var prt := TextureRect.new()
	prt.custom_minimum_size = Vector2(56, UiScale.BUTTON_LG)
	prt.expand_mode = TextureRect.EXPAND_IGNORE_SIZE
	prt.stretch_mode = TextureRect.STRETCH_KEEP_ASPECT_CENTERED
	prt.texture = Portraits.get_portrait(nid, "neutral")
	row.add_child(prt)

	var v := VBoxContainer.new()
	v.size_flags_horizontal = Control.SIZE_EXPAND_FILL
	v.add_theme_constant_override("separation", UiScale.SPACE_1)

	var prompt := Label.new()
	prompt.autowrap_mode = TextServer.AUTOWRAP_WORD_SMART
	prompt.size_flags_horizontal = Control.SIZE_EXPAND_FILL
	prompt.text = String(quest.get("prompt_en" if _loc() == "en" else "prompt_id", ""))
	prompt.add_theme_font_size_override("font_size", UiScale.TYPE_BODY)
	prompt.add_theme_color_override("font_color", Color(0.176, 0.129, 0.094))
	v.add_child(prompt)

	var cost_e := int(quest.get("energy_cost", 0))
	var rew_xp := int(quest.get("reward_xp", 0))
	var rew_rp := int(quest.get("reward_rp", 0))
	var stat_info := Label.new()
	var stat_txt := _t("Biaya: %d Energi · Hadiah: +%d XP" % [cost_e, rew_xp], "Cost: %d Energy · Reward: +%d XP" % [cost_e, rew_xp])
	if rew_rp > 0:
		stat_txt += " · +%s" % I18n.format_balance(rew_rp, _loc())
	stat_info.text = stat_txt
	stat_info.add_theme_font_size_override("font_size", UiScale.TYPE_CAPTION)
	stat_info.add_theme_color_override("font_color", Color(0.541, 0.322, 0.118))
	v.add_child(stat_info)

	row.add_child(v)
	card.add_child(row)
	_modal_list.add_child(card)

	var cur_e := int(_save.get("energy", 100))
	var has_energy := cur_e >= cost_e

	var btn_help := Button.new()
	btn_help.set_meta("skip_auto_style", true)
	if has_energy:
		btn_help.text = _t("Tolong Sekarang (-%d Energi)" % cost_e, "Help Now (-%d Energy)" % cost_e)
		_style_btn(btn_help, Color(0.129, 0.431, 0.263), Color(0.10, 0.35, 0.20), Color(1.0, 1.0, 1.0))
		btn_help.pressed.connect(func():
			var qid := String(quest.get("id", ""))
			var res := NeighborQuests.resolve_quest(_save, qid, 0)
			if bool(res.get("ok", false)):
				_save = res["save"]
				SaveStore.save_to_slot(_save, _active_slot)
				_modal_backdrop.visible = false
				_play_sfx(_wav_coin)
				_show_toast(String(res["outcome_en" if _loc() == "en" else "outcome_id"]), nid, "happy")
				_refresh_hud()
		)
	else:
		btn_help.text = _t("[Energi Kurang] Butuh %d Energi" % cost_e, "[Low Energy] Needs %d Energy" % cost_e)
		btn_help.disabled = true
		_style_btn(btn_help, Color(0.92, 0.88, 0.84), Color(0.80, 0.74, 0.68), Color(0.55, 0.45, 0.35))
	_modal_list.add_child(btn_help)

	var btn_later := Button.new()
	btn_later.set_meta("skip_auto_style", true)
	btn_later.text = _t("Nanti Saja", "Maybe Later")
	_style_btn(btn_later, Color(1.0, 1.0, 1.0), Color(0.84, 0.74, 0.62), Color(0.176, 0.129, 0.094))
	btn_later.pressed.connect(func():
		_modal_backdrop.visible = false
	)
	_modal_list.add_child(btn_later)

	_show_modal()

func _open_street_incident_modal(inc: Dictionary) -> void:
	_clear_modal()
	var inc_name := String(inc.get("name_en" if _loc() == "en" else "name_id", ""))
	_modal_title.text = "★ %s" % inc_name

	var card := PanelContainer.new()
	card.add_theme_stylebox_override("panel", _make_box(Color(1.0, 1.0, 1.0), Color(0.898, 0.831, 0.745), UiScale.RADIUS_MD, UiScale.SPACE_3, UiScale.SPACE_3))
	var v := VBoxContainer.new()
	v.add_theme_constant_override("separation", UiScale.SPACE_2)

	var desc := Label.new()
	desc.autowrap_mode = TextServer.AUTOWRAP_WORD_SMART
	desc.size_flags_horizontal = Control.SIZE_EXPAND_FILL
	desc.text = String(inc.get("desc_en" if _loc() == "en" else "desc_id", ""))
	desc.add_theme_font_size_override("font_size", UiScale.TYPE_BODY)
	desc.add_theme_color_override("font_color", Color(0.176, 0.129, 0.094))
	v.add_child(desc)
	card.add_child(v)
	_modal_list.add_child(card)

	var cur_day := int(_save.get("day", 1))
	var cur_e := int(_save.get("energy", 0))
	for ch in inc.get("choices", []):
		var ch_id := String(ch.get("id", ""))
		var cbtn := Button.new()
		cbtn.set_meta("skip_auto_style", true)
		cbtn.custom_minimum_size = Vector2(0, UiScale.BUTTON_SM)
		cbtn.text = String(ch.get("label_en" if _loc() == "en" else "label_id", ""))
		var e_cost := int(ch.get("energy_cost", 0))
		var rew_cost := int(ch.get("reward_rp", 0))
		var cur_bal := int(_save.get("balance_rp", 0))
		if (e_cost > 0 and cur_e < e_cost) or (rew_cost < 0 and cur_bal < abs(rew_cost)):
			cbtn.disabled = true
			_style_btn(cbtn, Color(0.92, 0.88, 0.84), Color(0.80, 0.74, 0.68), Color(0.55, 0.45, 0.35))
		else:
			_style_btn(cbtn, Color(0.176, 0.478, 0.325), Color(0.145, 0.396, 0.271), Color(1.0, 1.0, 1.0))
			cbtn.pressed.connect(func():
				_play_sfx(_wav_click)
				var r := StreetIncidents.resolve_choice(_save, String(inc.get("id", "")), ch_id, cur_day)
				if r.get("ok", false):
					_save = r.get("save", _save)
					SaveStore.save_to_slot(_save, _active_slot)
					_refresh_hud()
					_btn_modal_close.emit_signal("pressed")
					_show_toast(_t("Kejadian selesai dicatat!", "Incident resolved!"))
			)
		_modal_list.add_child(cbtn)
	_show_modal()

func _open_share_card_modal() -> void:
	_clear_modal()
	_modal_title.text = _t("Kartu Warga Teladan RT 04", "RT 04 Citizen Merit Card")

	var card_img: Image = ShareCard.generate_card_image(_save, _loc())
	var card_tex := ImageTexture.create_from_image(card_img)

	var prev_rect := TextureRect.new()
	prev_rect.custom_minimum_size = Vector2(256, 320)
	prev_rect.expand_mode = TextureRect.EXPAND_IGNORE_SIZE
	prev_rect.stretch_mode = TextureRect.STRETCH_KEEP_ASPECT_CENTERED
	prev_rect.texture = card_tex
	_modal_list.add_child(prev_rect)

	var btn_dl := Button.new()
	btn_dl.set_meta("skip_auto_style", true)
	btn_dl.text = _t("Unduh Kartu Rapor (PNG)", "Download Report Card (PNG)")
	_style_btn(btn_dl, Color(0.129, 0.431, 0.263), Color(0.10, 0.35, 0.20), Color(1.0, 1.0, 1.0))
	btn_dl.pressed.connect(func():
		var png_buf: PackedByteArray = ShareCard.export_png_buffer(_save, _loc())
		if OS.has_feature("web"):
			JavaScriptBridge.download_buffer(png_buf, "kartu_rapor_sari.png", "image/png")
		else:
			var fa := FileAccess.open("user://kartu_rapor_sari.png", FileAccess.WRITE)
			if fa != null:
				fa.store_buffer(png_buf)
				fa.close()
			_show_toast(_t("Kartu disimpan di user://kartu_rapor_sari.png!", "Card saved to user://kartu_rapor_sari.png!"), "player", "happy")
	)
	_modal_list.add_child(btn_dl)

	var btn_close := Button.new()
	btn_close.set_meta("skip_auto_style", true)
	btn_close.text = _t("Tutup", "Close")
	_style_btn(btn_close, Color(1.0, 1.0, 1.0), Color(0.84, 0.74, 0.62), Color(0.176, 0.129, 0.094))
	btn_close.pressed.connect(func():
		_modal_backdrop.visible = false
	)
	_modal_list.add_child(btn_close)

	_show_modal()

func _open_cultural_notes_modal() -> void:
	_clear_modal()
	_modal_title.text = _t("Catatan Budaya Indonesia", "Indonesian Cultural Notes")
	var sub := Label.new()
	sub.autowrap_mode = TextServer.AUTOWRAP_WORD_SMART
	sub.text = _t("Mengenal istilah khas kehidupan perantau & rumah tangga Indonesia.", "A warm guide to authentic Indonesian daily life & household traditions in Cozy Homekeeper.")
	sub.add_theme_font_size_override("font_size", UiScale.TYPE_BODY)
	sub.add_theme_color_override("font_color", Color(0.431, 0.337, 0.255))
	_modal_list.add_child(sub)
	for note in CulturalNotes.get_notes(_loc()):
		var nc := PanelContainer.new()
		nc.add_theme_stylebox_override("panel", _make_box(Color(1.0, 1.0, 1.0), Color(0.898, 0.831, 0.745), UiScale.RADIUS_MD, UiScale.SPACE_3, UiScale.SPACE_3))
		var nv := VBoxContainer.new()
		nv.add_theme_constant_override("separation", UiScale.SPACE_1)
		var nt := Label.new()
		nt.text = "★ %s" % String(note["title"])
		nt.add_theme_font_size_override("font_size", UiScale.TYPE_BODY)
		nt.add_theme_color_override("font_color", Color(0.541, 0.322, 0.118))
		var nb := Label.new()
		nb.autowrap_mode = TextServer.AUTOWRAP_WORD_SMART
		nb.text = String(note["body"])
		nb.add_theme_font_size_override("font_size", UiScale.TYPE_CAPTION)
		nb.add_theme_color_override("font_color", Color(0.176, 0.129, 0.094))
		nv.add_child(nt)
		nv.add_child(nb)
		nc.add_child(nv)
		_modal_list.add_child(nc)
	_show_modal()

func _maybe_show_chapter_modal(tier_id: String) -> void:
	if _smoke_mode or _capture_path != "" or not bool(_save.get("onboarding_done", false)):
		return
	var ch := WishlistStory.get_unseen_chapter(_save, tier_id)
	if ch.is_empty():
		return
	_open_chapter_modal(ch)

func _open_chapter_modal(ch: Dictionary) -> void:
	_clear_modal()
	_save = WishlistStory.mark_chapter_seen(_save, String(ch.get("id", "")))
	SaveStore.save_to_slot(_save, _active_slot)
	_modal_title.text = String(ch["title_en"] if _loc() == "en" else ch["title_id"])
	var story_card := PanelContainer.new()
	story_card.add_theme_stylebox_override("panel", _make_box(Color(1.0, 1.0, 1.0), Color(0.898, 0.831, 0.745), UiScale.RADIUS_MD, UiScale.SPACE_4, UiScale.SPACE_3))
	var hdr_row := HBoxContainer.new()
	hdr_row.add_theme_constant_override("separation", UiScale.SPACE_3)
	var p_frame := PanelContainer.new()
	p_frame.custom_minimum_size = Vector2(72, 72)
	p_frame.size_flags_vertical = Control.SIZE_SHRINK_BEGIN
	p_frame.add_theme_stylebox_override("panel", _make_box(Color(0.965, 0.925, 0.867), Color(0.776, 0.612, 0.427), UiScale.RADIUS_MD, UiScale.SPACE_1, UiScale.SPACE_1))
	var p_rect := TextureRect.new()
	p_rect.texture = _get_player_portrait_tex("happy")
	p_rect.custom_minimum_size = Vector2(66, 66)
	p_rect.expand_mode = TextureRect.EXPAND_IGNORE_SIZE
	p_rect.stretch_mode = TextureRect.STRETCH_KEEP_ASPECT_COVERED
	p_frame.add_child(p_rect)
	hdr_row.add_child(p_frame)
	var body := Label.new()
	body.autowrap_mode = TextServer.AUTOWRAP_WORD_SMART
	body.size_flags_horizontal = Control.SIZE_EXPAND_FILL
	body.text = String(ch["body_en"] if _loc() == "en" else ch["body_id"])
	body.add_theme_font_size_override("font_size", UiScale.TYPE_BODY)
	body.add_theme_color_override("font_color", Color(0.176, 0.129, 0.094))
	hdr_row.add_child(body)
	story_card.add_child(hdr_row)
	_modal_list.add_child(story_card)
	var ch_tier := String(ch.get("tier_id", "kamar_kos"))
	var q_txt := WishlistStory.get_tier_milestone_quote(ch_tier, _loc())
	if q_txt != "":
		var q_card := PanelContainer.new()
		q_card.add_theme_stylebox_override("panel", _make_box(Color(0.961, 0.910, 0.827), Color(0.84, 0.72, 0.56), UiScale.RADIUS_MD, UiScale.SPACE_3, UiScale.SPACE_2))
		var qlbl := Label.new()
		qlbl.autowrap_mode = TextServer.AUTOWRAP_WORD_SMART
		qlbl.size_flags_horizontal = Control.SIZE_EXPAND_FILL
		qlbl.text = q_txt
		qlbl.add_theme_font_size_override("font_size", UiScale.TYPE_BODY)
		qlbl.add_theme_color_override("font_color", Color(0.541, 0.322, 0.118))
		q_card.add_child(qlbl)
		_modal_list.add_child(q_card)
	var ch_id := String(ch.get("id", ""))
	var chapter_choices: Array = WishlistStory.get_chapter_choices(ch_id)
	if not chapter_choices.is_empty():
		var chosen_map: Dictionary = _save.get("chapter_choices", {})
		if chosen_map.has(ch_id):
			var chosen_id := String(chosen_map[ch_id])
			var chosen_choice: Dictionary = {}
			for chapter_choice in chapter_choices:
				if String(chapter_choice.get("id", "")) == chosen_id:
					chosen_choice = chapter_choice
					break
			if not chosen_choice.is_empty():
				var outcome_card := PanelContainer.new()
				outcome_card.add_theme_stylebox_override("panel", _make_box(Color(0.910, 0.961, 0.925), Color(0.65, 0.84, 0.72), UiScale.RADIUS_MD, UiScale.SPACE_4, UiScale.SPACE_3))
				var outcome_v := VBoxContainer.new()
				outcome_v.add_theme_constant_override("separation", UiScale.SPACE_1)
				var chosen_lbl := Label.new()
				chosen_lbl.autowrap_mode = TextServer.AUTOWRAP_WORD_SMART
				chosen_lbl.text = _t("PILIHANMU: %s" % String(chosen_choice["label_id"]), "YOUR CHOICE: %s" % String(chosen_choice["label_en"]))
				chosen_lbl.add_theme_font_size_override("font_size", UiScale.TYPE_BODY)
				chosen_lbl.add_theme_color_override("font_color", Color(0.129, 0.431, 0.263))
				outcome_v.add_child(chosen_lbl)
				var outcome_lbl := Label.new()
				outcome_lbl.autowrap_mode = TextServer.AUTOWRAP_WORD_SMART
				outcome_lbl.text = String(chosen_choice["outcome_en"] if _loc() == "en" else chosen_choice["outcome_id"])
				outcome_lbl.add_theme_font_size_override("font_size", UiScale.TYPE_BODY)
				outcome_lbl.add_theme_color_override("font_color", Color(0.176, 0.129, 0.094))
				outcome_v.add_child(outcome_lbl)
				outcome_card.add_child(outcome_v)
				_modal_list.add_child(outcome_card)
		else:
			var choice_prompt := Label.new()
			choice_prompt.autowrap_mode = TextServer.AUTOWRAP_WORD_SMART
			choice_prompt.text = _t("Apa yang Sari lakukan?", "What does Sari do?")
			choice_prompt.add_theme_font_size_override("font_size", UiScale.TYPE_BODY)
			choice_prompt.add_theme_color_override("font_color", Color(0.541, 0.322, 0.118))
			_modal_list.add_child(choice_prompt)
			for chapter_choice_idx in range(chapter_choices.size()):
				var chapter_choice: Dictionary = chapter_choices[chapter_choice_idx]
				var reward_parts: Array = []
				if int(chapter_choice.get("xp", 0)) > 0:
					reward_parts.append("+%d XP" % int(chapter_choice.get("xp", 0)))
				if int(chapter_choice.get("mood", 0)) > 0:
					reward_parts.append("+%d %s" % [int(chapter_choice.get("mood", 0)), _t("Semangat", "Mood")])
				var reward_suffix := ("  ·  " + " / ".join(reward_parts)) if not reward_parts.is_empty() else ""
				var choice_btn := Button.new()
				choice_btn.set_meta("skip_auto_style", true)
				choice_btn.size_flags_horizontal = Control.SIZE_EXPAND_FILL
				choice_btn.custom_minimum_size = Vector2(0, UiScale.BUTTON_SM)
				choice_btn.text = String(chapter_choice["label_en" if _loc() == "en" else "label_id"]) + reward_suffix
				_style_btn(choice_btn, Color(1.0, 1.0, 1.0), Color(0.84, 0.74, 0.62), Color(0.176, 0.129, 0.094))
				choice_btn.pressed.connect(_choose_chapter_choice.bind(ch_id, chapter_choice_idx, ch))
				_modal_list.add_child(choice_btn)
	_show_modal()

func _choose_chapter_choice(chapter_id: String, choice_idx: int, ch: Dictionary) -> void:
	var res := WishlistStory.resolve_chapter_choice(_save, chapter_id, choice_idx)
	if not bool(res.get("ok", false)):
		return
	_save = res["save"]
	_save = Settings.append_daily_log(_save, {
		"day": int(_save.get("day", 1)),
		"kind": "story",
		"title_id": "Pilihan cerita: " + String((res.get("outcome_id", "") as String)).left(48),
		"title_en": "Story choice: " + String((res.get("outcome_en", "") as String)).left(48),
		"delta_rp": 0,
	})
	SaveStore.save_to_slot(_save, _active_slot)
	_play_sfx(_wav_coin)
	_refresh_hud()
	_open_chapter_modal(ch)

func _open_wishlist_modal(tab: String = "dreams") -> void:
	_clear_modal()
	_modal_title.text = _t("Impian ART & Target Tabungan", "ART Dreams & Milestone Goals")
	var bal_now_w := int(_save.get("balance_rp", 0))
	var top_pills := HBoxContainer.new()
	top_pills.add_theme_constant_override("separation", UiScale.SPACE_2)
	_add_cozy_pill(top_pills, "%s: %s" % [_t("Dompet", "Wallet"), I18n.format_balance(bal_now_w, _loc())], Color(0.894, 0.957, 0.906), Color(0.118, 0.420, 0.231))
	_add_cozy_pill(top_pills, _t("%d/4 Impian" % (_save.get("unlocked_wishlist", []) as Array).size(), "%d/4 Dreams" % (_save.get("unlocked_wishlist", []) as Array).size()), Color(0.961, 0.910, 0.827), Color(0.541, 0.322, 0.118))
	_modal_list.add_child(top_pills)

	var ep_ready := WishlistStory.is_epilogue_unlocked(_save)
	var active_tab := tab if (ep_ready and tab == "agency") else "dreams"
	if ep_ready:
		_add_segmented_tabs([
			{"id": "dreams", "label": _t("Impian ART (4)", "ART Dreams (4)")},
			{"id": "agency", "label": _t("Usaha & Agensi", "Business & Agency")},
		], active_tab, func(new_tab: String): _open_wishlist_modal(new_tab))

	if active_tab == "dreams":
		var unlocked: Array = _save.get("unlocked_wishlist", [])
		var grid := _build_cozy_grid()
		for raw_wid in WishlistStory.WISHLIST_ITEMS.keys():
			var wid := String(raw_wid)
			var item: Dictionary = WishlistStory.WISHLIST_ITEMS[wid]
			var is_done := wid in unlocked
			var cost_w := int(item["cost_rp"])
			var can_buy_w := (not is_done) and bal_now_w >= cost_w
			var title := String(item["label_en"] if _loc() == "en" else item["label_id"])
			var desc := String(item["desc_en"] if _loc() == "en" else item["desc_id"])
			var badge_txt := _t("✓ Tercapai", "✓ Achieved") if is_done else "+%d XP · +%d%% %s" % [int(item["xp_bonus"]), int(item["mood_bonus"]), _t("Mood", "Mood")]
			var cta := Button.new()
			cta.set_meta("skip_auto_style", true)
			cta.set_meta("skip_autowrap", true)
			cta.custom_minimum_size = Vector2(96, UiScale.BUTTON_SM)
			cta.disabled = is_done or not can_buy_w
			if is_done:
				cta.text = _t("✓ Selesai", "✓ Done")
				_style_btn(cta, Color(0.910, 0.961, 0.925), Color(0.65, 0.84, 0.72), Color(0.129, 0.431, 0.263))
			elif can_buy_w:
				cta.text = _t("Wujudkan", "Fulfill")
				_style_btn(cta, Color(0.176, 0.478, 0.325), Color(0.145, 0.396, 0.271), Color(1.0, 1.0, 1.0))
			else:
				cta.text = I18n.format_price(cost_w, _loc())
				_style_btn(cta, Color(0.925, 0.894, 0.847), Color(0.82, 0.76, 0.68), Color(0.361, 0.263, 0.188))
			cta.pressed.connect(func():
				var res := WishlistStory.buy_wishlist_item(_save, wid)
				if res["ok"]:
					_save = res["save"]
					_save = Settings.append_daily_log(_save, {
						"day": int(_save.get("day", 1)),
						"kind": "wishlist",
						"title_id": "Impian: %s" % String(item["label_id"]),
						"title_en": "Dream: %s" % String(item["label_en"]),
						"delta_rp": -cost_w,
					})
					SaveStore.save_to_slot(_save, _active_slot)
					_play_sfx(_wav_fanfare)
					_show_toast(_t("Impian tercapai: %s! (+%d XP)" % [title, int(item["xp_bonus"])], "Dream achieved: %s! (+%d XP)" % [title, int(item["xp_bonus"])]), "player", "happy")
					var ep := WishlistStory.get_unseen_epilogue(_save)
					if not ep.is_empty():
						call_deferred("_open_chapter_modal", ep)
					else:
						call_deferred("_open_wishlist_modal", "dreams")
					_refresh_hud()
			)
			var bot := VBoxContainer.new()
			bot.add_theme_constant_override("separation", UiScale.SPACE_1)
			var dl := Label.new()
			dl.text = desc
			dl.autowrap_mode = TextServer.AUTOWRAP_WORD_SMART
			dl.add_theme_font_size_override("font_size", UiScale.TYPE_CAPTION)
			dl.add_theme_color_override("font_color", Color(0.431, 0.337, 0.255))
			bot.add_child(dl)
			if not is_done:
				var wp := ProgressBar.new()
				wp.custom_minimum_size = Vector2(0, 6)
				wp.max_value = maxi(1, cost_w)
				wp.value = mini(bal_now_w, cost_w)
				wp.show_percentage = false
				_style_bar(wp, Color(0.176, 0.478, 0.325) if can_buy_w else Color(0.776, 0.565, 0.247), Color(0.925, 0.890, 0.835))
				bot.add_child(wp)
			grid.add_child(_build_cozy_item_card(Portraits.get_ui_icon("app_dreams"), title, badge_txt, Color(0.910, 0.961, 0.925), Color(0.129, 0.431, 0.263), cta, bot))
		_modal_list.add_child(grid)
	else:
		_add_modal_section(_t("PROYEK USAHA MANDIRI", "PASSIVE INCOME BUSINESSES"))
		var inv_owned: Array = _save.get("unlocked_investments", [])
		var inv_grid := _build_cozy_grid()
		for raw_iid in WishlistStory.FUTURE_INVESTMENTS.keys():
			var iid := String(raw_iid)
			var inv_item: Dictionary = WishlistStory.FUTURE_INVESTMENTS[iid]
			var owned_flag := iid in inv_owned
			var icost := int(inv_item["cost_rp"])
			var can_inv := (not owned_flag) and bal_now_w >= icost
			var ititle := String(inv_item["label_en"] if _loc() == "en" else inv_item["label_id"])
			var idesc := String(inv_item["desc_en"] if _loc() == "en" else inv_item["desc_id"])
			var badge_i := _t("+%s/hari" % I18n.format_price(int(inv_item["daily_income_rp"]), "id"), "+%s/day" % I18n.format_price(int(inv_item["daily_income_rp"]), "en"))
			var ibtn := Button.new()
			ibtn.set_meta("skip_auto_style", true)
			ibtn.set_meta("skip_autowrap", true)
			ibtn.custom_minimum_size = Vector2(96, UiScale.BUTTON_SM)
			ibtn.disabled = owned_flag or not can_inv
			if owned_flag:
				ibtn.text = _t("✓ Aktif", "✓ Active")
				_style_btn(ibtn, Color(0.910, 0.961, 0.925), Color(0.65, 0.84, 0.72), Color(0.129, 0.431, 0.263))
			elif can_inv:
				ibtn.text = I18n.format_price(icost, _loc())
				_style_btn(ibtn, Color(0.176, 0.478, 0.325), Color(0.145, 0.396, 0.271), Color(1.0, 1.0, 1.0))
			else:
				ibtn.text = I18n.format_price(icost, _loc())
				_style_btn(ibtn, Color(0.925, 0.894, 0.847), Color(0.82, 0.76, 0.68), Color(0.361, 0.263, 0.188))
			ibtn.pressed.connect(func():
				var ires := WishlistStory.buy_investment(_save, iid)
				if bool(ires["ok"]):
					_save = ires["save"]
					SaveStore.save_to_slot(_save, _active_slot)
					_play_sfx(_wav_fanfare)
					_show_toast(_t("Usaha dibuka: %s!" % ititle, "Business opened: %s!" % ititle), "player", "happy")
					call_deferred("_open_wishlist_modal", "agency")
					_refresh_hud()
			)
			var il := Label.new()
			il.text = idesc
			il.autowrap_mode = TextServer.AUTOWRAP_WORD_SMART
			il.add_theme_font_size_override("font_size", UiScale.TYPE_CAPTION)
			il.add_theme_color_override("font_color", Color(0.431, 0.337, 0.255))
			inv_grid.add_child(_build_cozy_item_card(Portraits.get_ui_icon("icon_upgrade"), ititle, badge_i, Color(0.961, 0.910, 0.827), Color(0.541, 0.322, 0.118), ibtn, il))
		_modal_list.add_child(inv_grid)

		_add_modal_section(_t("AGENSI ART MANDIRI (KELOLA TIM)", "ART AGENCY ENDGAME (HIRE STAFF)"))
		var hired_ag: Array = _save.get("hired_agency_arts", [])
		var ag_grid := _build_cozy_grid()
		for raw_rid in AgencyOps.ROOKIE_POOL.keys():
			var rid := String(raw_rid)
			var rk: Dictionary = AgencyOps.ROOKIE_POOL[rid]
			var rk_hired := rid in hired_ag
			var rcost := int(rk["cost_rp"])
			var can_hire := (not rk_hired) and bal_now_w >= rcost
			var rtitle := String(rk["label_en"] if _loc() == "en" else rk["label_id"])
			var rdesc := String(rk["desc_en"] if _loc() == "en" else rk["desc_id"])
			var badge_r := _t("+%s/hari" % I18n.format_price(int(rk["daily_income_rp"]), "id"), "+%s/day" % I18n.format_price(int(rk["daily_income_rp"]), "en"))
			var rbtn := Button.new()
			rbtn.set_meta("skip_auto_style", true)
			rbtn.set_meta("skip_autowrap", true)
			rbtn.custom_minimum_size = Vector2(96, UiScale.BUTTON_SM)
			rbtn.disabled = rk_hired or not can_hire
			if rk_hired:
				rbtn.text = _t("✓ Aktif", "✓ Hired")
				_style_btn(rbtn, Color(0.910, 0.961, 0.925), Color(0.65, 0.84, 0.72), Color(0.129, 0.431, 0.263))
			elif can_hire:
				rbtn.text = I18n.format_price(rcost, _loc())
				_style_btn(rbtn, Color(0.176, 0.478, 0.325), Color(0.145, 0.396, 0.271), Color(1.0, 1.0, 1.0))
			else:
				rbtn.text = I18n.format_price(rcost, _loc())
				_style_btn(rbtn, Color(0.925, 0.894, 0.847), Color(0.82, 0.76, 0.68), Color(0.361, 0.263, 0.188))
			rbtn.pressed.connect(func():
				var hres := AgencyOps.hire_rookie(_save, rid)
				if bool(hres["ok"]):
					_save = hres["save"]
					_save = Settings.append_daily_log(_save, {
						"day": int(_save.get("day", 1)),
						"kind": "agency",
						"title_id": "Rekrut %s" % String(rk["label_id"]),
						"title_en": "Hired %s" % String(rk["label_en"]),
						"delta_rp": -rcost,
					})
					SaveStore.save_to_slot(_save, _active_slot)
					_play_sfx(_wav_fanfare)
					_show_toast(_t("Rekrut baru bergabung: %s!" % rtitle, "New agency staff hired: %s!" % rtitle), "player", "happy")
					call_deferred("_open_wishlist_modal", "agency")
					_refresh_hud()
			)
			var rl := Label.new()
			rl.text = rdesc
			rl.autowrap_mode = TextServer.AUTOWRAP_WORD_SMART
			rl.add_theme_font_size_override("font_size", UiScale.TYPE_CAPTION)
			rl.add_theme_color_override("font_color", Color(0.431, 0.337, 0.255))
			ag_grid.add_child(_build_cozy_item_card(Portraits.get_ui_icon("icon_career"), rtitle, badge_r, Color(0.902, 0.937, 0.969), Color(0.141, 0.329, 0.490), rbtn, rl))
		_modal_list.add_child(ag_grid)
	_show_modal()

func _open_wardrobe_modal() -> void:
	_clear_modal()
	_modal_title.text = _t("Lemari Seragam & Kustomisasi Warna", "Wardrobe & Color Customization")
	var xp := int(_save.get("xp", 0))
	var cur_oid := String(_save.get("equipped_outfit_id", "starter_kasual"))
	var cur_col := String(_save.get("outfit_color_hex", "#4E7D63"))
	var pv_card := PanelContainer.new()
	pv_card.add_theme_stylebox_override("panel", _make_box(Color(1.0, 1.0, 1.0), Color(0.898, 0.831, 0.745), UiScale.RADIUS_MD, UiScale.SPACE_3, UiScale.SPACE_3))
	var pv_row := HBoxContainer.new()
	pv_row.add_theme_constant_override("separation", UiScale.SPACE_3)
	var pv_frame := PanelContainer.new()
	pv_frame.custom_minimum_size = Vector2(56, UiScale.BUTTON_LG)
	pv_frame.add_theme_stylebox_override("panel", _make_box(Color(0.965, 0.925, 0.867), Color(0.776, 0.612, 0.427), UiScale.RADIUS_MD, UiScale.SPACE_1, UiScale.SPACE_1))
	var pv_tex := TextureRect.new()
	pv_tex.texture = _get_player_portrait_tex("happy")
	pv_tex.custom_minimum_size = Vector2(50, 50)
	pv_tex.expand_mode = TextureRect.EXPAND_IGNORE_SIZE
	pv_tex.stretch_mode = TextureRect.STRETCH_KEEP_ASPECT_COVERED
	pv_frame.add_child(pv_tex)
	var pv_lbl := Label.new()
	pv_lbl.size_flags_horizontal = Control.SIZE_EXPAND_FILL
	pv_lbl.autowrap_mode = TextServer.AUTOWRAP_WORD_SMART
	var cur_o_lbl := cur_oid
	for ot in CareerTiers.OUTFIT_TIERS:
		if String(ot.get("id", "")) == cur_oid:
			cur_o_lbl = String(ot.get("label_en" if _loc() == "en" else "label_id", cur_oid))
			break
	pv_lbl.text = _t("Seragam Aktif: %s · Warna: %s" % [cur_o_lbl, Progression.get_color_label(cur_col, "id")], "Active Uniform: %s · Color: %s" % [cur_o_lbl, Progression.get_color_label(cur_col, "en")])
	pv_lbl.add_theme_font_size_override("font_size", UiScale.TYPE_BODY)
	pv_lbl.add_theme_color_override("font_color", Color(0.176, 0.129, 0.094))
	pv_row.add_child(pv_frame)
	pv_row.add_child(pv_lbl)
	pv_card.add_child(pv_row)
	_modal_list.add_child(pv_card)
	for o in CareerTiers.OUTFIT_TIERS:
		var oid := String(o["id"])
		var unlocked := CareerTiers.can_equip_outfit(oid, xp)
		var o_card := PanelContainer.new()
		o_card.add_theme_stylebox_override("panel", _make_box(Color(1.0, 1.0, 1.0), Color(0.898, 0.831, 0.745), UiScale.RADIUS_MD, UiScale.SPACE_3, UiScale.SPACE_3))
		var o_v := VBoxContainer.new()
		o_v.add_theme_constant_override("separation", UiScale.SPACE_2)
		var o_hdr := HBoxContainer.new()
		o_hdr.add_theme_constant_override("separation", UiScale.SPACE_2)
		var lbl := Label.new()
		var name_txt := String(o["label_en"] if _loc() == "en" else o["label_id"])
		lbl.size_flags_horizontal = Control.SIZE_EXPAND_FILL
		lbl.autowrap_mode = TextServer.AUTOWRAP_WORD_SMART
		lbl.text = name_txt
		lbl.add_theme_font_size_override("font_size", UiScale.TYPE_BODY)
		lbl.add_theme_color_override("font_color", Color(0.129, 0.431, 0.263) if oid == cur_oid else (Color(0.176, 0.129, 0.094) if unlocked else Color(0.420, 0.355, 0.295)))
		o_hdr.add_child(lbl)
		var pill_txt := _t("✓ Dipakai", "✓ Equipped") if oid == cur_oid else (_t("Terbuka", "Unlocked") if unlocked else _t("Terkunci · %d XP" % int(o["min_xp"]), "Locked · %d XP" % int(o["min_xp"])))
		var pill_bg := Color(0.910, 0.961, 0.925) if oid == cur_oid else (Color(0.961, 0.910, 0.827) if unlocked else Color(0.945, 0.918, 0.878))
		var pill_fg := Color(0.129, 0.431, 0.263) if oid == cur_oid else (Color(0.541, 0.322, 0.118) if unlocked else Color(0.361, 0.263, 0.188))
		_add_cozy_pill(o_hdr, pill_txt, pill_bg, pill_fg)
		o_v.add_child(o_hdr)
		var hbox := HBoxContainer.new()
		hbox.add_theme_constant_override("separation", UiScale.SPACE_2)
		for hex in o["customizable_colors"]:
			var ch := String(hex)
			var col_val := Color.html(ch)
			var is_light := col_val.get_luminance() > 0.52
			var b := Button.new()
			b.set_meta("skip_auto_style", true)
			b.custom_minimum_size = Vector2(0, UiScale.BUTTON_SM)
			b.size_flags_horizontal = Control.SIZE_EXPAND_FILL
			b.add_theme_font_size_override("font_size", UiScale.TYPE_CAPTION)
			var is_cur_swatch := (oid == cur_oid and ch.to_upper() == cur_col.to_upper())
			b.text = ("✓ " if is_cur_swatch else "") + Progression.get_color_label(ch, _loc())
			b.disabled = not unlocked
			_style_btn(b, col_val, Color(0.176, 0.478, 0.325) if is_cur_swatch else Color(0.776, 0.612, 0.427), Color(0.10, 0.08, 0.06) if is_light else Color(1.0, 1.0, 1.0))
			b.pressed.connect(func():
				var res := Progression.equip_outfit(_save, oid, ch)
				if res["ok"]:
					_save = res["save"]
					SaveStore.save_to_slot(_save, _active_slot)
					_sync_player_outfit()
					_modal_backdrop.visible = false
					_refresh_hud()
			)
			hbox.add_child(b)
		o_v.add_child(hbox)
		o_card.add_child(o_v)
		_modal_list.add_child(o_card)
	_show_modal()

func _open_kos_modal(tab: String = "facilities") -> void:
	_clear_modal()
	var tier := CareerTiers.get_tier(String(_save.get("active_tier_id", "kamar_kos")))
	_modal_title.text = Progression.get_room_upgrade_title(tier, _loc())
	var bal_now_k := int(_save.get("balance_rp", 0))
	var top_pills := HBoxContainer.new()
	top_pills.add_theme_constant_override("separation", UiScale.SPACE_2)
	_add_cozy_pill(top_pills, I18n.format_balance(bal_now_k, _loc()), Color(0.894, 0.957, 0.906), Color(0.118, 0.420, 0.231))
	_add_cozy_pill(top_pills, _t("Maks %d Energi" % int(Progression.get_max_energy(_save)), "Max %d Energy" % int(Progression.get_max_energy(_save))), Color(0.961, 0.910, 0.827), Color(0.541, 0.322, 0.118))
	_modal_list.add_child(top_pills)

	var active_tab := "decor" if tab == "decor" else "facilities"
	_add_segmented_tabs([
		{"id": "facilities", "label": _t("Fasilitas Kamar (%d)" % Progression.KOS_UPGRADES.size(), "Room Facilities (%d)" % Progression.KOS_UPGRADES.size())},
		{"id": "decor", "label": _t("Dekorasi & Peliharaan (%d)" % KosDecor.DECOR_ITEMS.size(), "Decor & Pets (%d)" % KosDecor.DECOR_ITEMS.size())},
	], active_tab, func(new_tab: String): _open_kos_modal(new_tab))

	var grid := _build_cozy_grid()
	if active_tab == "facilities":
		var owned: Array = _save.get("unlocked_kos_upgrades", [])
		var up_icons := ["icon_upgrade", "icon_door", "icon_broom", "icon_phone", "icon_upgrade"]
		var u_idx := 0
		for raw_uid in Progression.KOS_UPGRADES.keys():
			var uid := String(raw_uid)
			var u: Dictionary = Progression.KOS_UPGRADES[uid]
			var is_owned: bool = uid in owned
			var cost_u := int(u["cost_rp"])
			var can_buy_u := (not is_owned) and bal_now_k >= cost_u
			var lbl := String(u["label_en"] if _loc() == "en" else u["label_id"])
			var badge_u := ""
			var parts := lbl.split("(", false, 1)
			var clean_title := parts[0].strip_edges()
			if parts.size() > 1:
				badge_u = parts[1].trim_suffix(")").strip_edges()
			if badge_u == "":
				badge_u = _t("Fasilitas Kos", "Room Perk")
			var cta := Button.new()
			cta.set_meta("skip_auto_style", true)
			cta.set_meta("skip_autowrap", true)
			cta.custom_minimum_size = Vector2(96, UiScale.BUTTON_SM)
			cta.disabled = is_owned or not can_buy_u
			if is_owned:
				cta.text = _t("✓ Terpasang", "✓ Installed")
				_style_btn(cta, Color(0.910, 0.961, 0.925), Color(0.65, 0.84, 0.72), Color(0.129, 0.431, 0.263))
			elif can_buy_u:
				cta.text = I18n.format_price(cost_u, _loc())
				_style_btn(cta, Color(0.176, 0.478, 0.325), Color(0.145, 0.396, 0.271), Color(1.0, 1.0, 1.0))
			else:
				cta.text = I18n.format_price(cost_u, _loc())
				_style_btn(cta, Color(0.925, 0.894, 0.847), Color(0.82, 0.76, 0.68), Color(0.361, 0.263, 0.188))
			cta.pressed.connect(func():
				_open_confirm_purchase_modal(
					clean_title,
					cost_u,
					func():
						var res := Progression.buy_kos_upgrade(_save, uid)
						if res["ok"]:
							_save = res["save"]
							_save = Settings.append_daily_log(_save, {
								"day": int(_save.get("day", 1)),
								"kind": "upgrade",
								"title_id": "Beli %s" % String(u["label_id"]),
								"title_en": "Bought %s" % String(u["label_en"]),
								"delta_rp": -cost_u,
							})
							SaveStore.save_to_slot(_save, _active_slot)
							if _world_mode == "home" and stage_root.get_child_count() > 0:
								Atmosphere.apply_kos_upgrades_visual(stage_root.get_child(0), _save.get("unlocked_kos_upgrades", []))
							_play_sfx(_wav_coin)
							call_deferred("_open_kos_modal", "facilities")
							_refresh_hud()
				)
			)
			var ic_name: String = up_icons[u_idx % up_icons.size()]
			u_idx += 1
			grid.add_child(_build_cozy_item_card(Portraits.get_ui_icon(ic_name), clean_title, badge_u, Color(0.910, 0.961, 0.925), Color(0.129, 0.431, 0.263), cta))
	else:
		var dec_owned: Array = _save.get("unlocked_decor", [])
		var dec_layout: Dictionary = _save.get("kos_decor_layout", {})
		for raw_did in KosDecor.DECOR_ITEMS.keys():
			var did := String(raw_did)
			var di: Dictionary = KosDecor.DECOR_ITEMS[did]
			var dlbl := String(di["label_en"] if _loc() == "en" else di["label_id"])
			var dcost := int(di["cost_rp"])
			var d_is_owned := did in dec_owned
			if d_is_owned:
				var d_entry: Dictionary = dec_layout.get(did, {"slot": int(di["default_slot"]), "rot_deg": 0})
				var badge_d := _t("Spot %d · %d°" % [int(d_entry.get("slot", 0)) + 1, int(d_entry.get("rot_deg", 0))], "Spot %d · %d°" % [int(d_entry.get("slot", 0)) + 1, int(d_entry.get("rot_deg", 0))])
				var d_row := HBoxContainer.new()
				d_row.add_theme_constant_override("separation", UiScale.SPACE_2)
				var b_mv := Button.new()
				b_mv.set_meta("skip_auto_style", true)
				b_mv.size_flags_horizontal = Control.SIZE_EXPAND_FILL
				b_mv.custom_minimum_size = Vector2(90, UiScale.BUTTON_SM)
				b_mv.text = _t("Geser Posisi", "Move Spot")
				_style_btn(b_mv, Color(0.902, 0.937, 0.969), Color(0.72, 0.81, 0.90), Color(0.141, 0.329, 0.490))
				b_mv.pressed.connect(func():
					var mr := KosDecor.move_decor_next_slot(_save, did)
					if bool(mr["ok"]):
						_save = mr["save"]
						SaveStore.save_to_slot(_save, _active_slot)
						if _world_mode == "home" and stage_root.get_child_count() > 0:
							KosDecor.spawn_decor_nodes(stage_root, _save)
						_play_sfx(_wav_click)
						call_deferred("_open_kos_modal", "decor")
				)
				var b_rt := Button.new()
				b_rt.set_meta("skip_auto_style", true)
				b_rt.size_flags_horizontal = Control.SIZE_EXPAND_FILL
				b_rt.custom_minimum_size = Vector2(90, UiScale.BUTTON_SM)
				b_rt.text = _t("Putar 45°", "Rotate 45°")
				_style_btn(b_rt, Color(0.961, 0.910, 0.827), Color(0.84, 0.72, 0.56), Color(0.486, 0.310, 0.125))
				b_rt.pressed.connect(func():
					var rr := KosDecor.rotate_decor(_save, did)
					if bool(rr["ok"]):
						_save = rr["save"]
						SaveStore.save_to_slot(_save, _active_slot)
						if _world_mode == "home" and stage_root.get_child_count() > 0:
							KosDecor.spawn_decor_nodes(stage_root, _save)
						_play_sfx(_wav_click)
						call_deferred("_open_kos_modal", "decor")
				)
				d_row.add_child(b_mv)
				d_row.add_child(b_rt)
				grid.add_child(_build_cozy_item_card(Portraits.get_ui_icon("icon_upgrade"), dlbl, badge_d, Color(0.910, 0.961, 0.925), Color(0.129, 0.431, 0.263), null, d_row))
			else:
				var can_buy_d := bal_now_k >= dcost
				var dbtn := Button.new()
				dbtn.set_meta("skip_auto_style", true)
				dbtn.set_meta("skip_autowrap", true)
				dbtn.custom_minimum_size = Vector2(96, UiScale.BUTTON_SM)
				dbtn.text = I18n.format_price(dcost, _loc())
				dbtn.disabled = not can_buy_d
				if can_buy_d:
					_style_btn(dbtn, Color(0.176, 0.478, 0.325), Color(0.145, 0.396, 0.271), Color(1.0, 1.0, 1.0))
				else:
					_style_btn(dbtn, Color(0.925, 0.894, 0.847), Color(0.82, 0.76, 0.68), Color(0.361, 0.263, 0.188))
				dbtn.pressed.connect(func():
					var bres := KosDecor.buy_decor(_save, did)
					if bool(bres["ok"]):
						_save = bres["save"]
						_save = Settings.append_daily_log(_save, {
							"day": int(_save.get("day", 1)),
							"kind": "decor",
							"title_id": "Dekorasi %s" % String(di["label_id"]),
							"title_en": "Decor %s" % String(di["label_en"]),
							"delta_rp": -dcost,
						})
						SaveStore.save_to_slot(_save, _active_slot)
						if _world_mode == "home" and stage_root.get_child_count() > 0:
							KosDecor.spawn_decor_nodes(stage_root, _save)
						_play_sfx(_wav_coin)
						call_deferred("_open_kos_modal", "decor")
						_refresh_hud()
				)
				grid.add_child(_build_cozy_item_card(Portraits.get_ui_icon("icon_upgrade"), dlbl, _t("Dekorasi Kos", "Kos Decor"), Color(0.961, 0.910, 0.827), Color(0.541, 0.322, 0.118), dbtn))
	_modal_list.add_child(grid)
	_show_modal()

func _open_summary_modal(res: Dictionary) -> void:
	_clear_modal()
	_modal_title.text = _t("Ringkasan Shift Selesai", "Shift Summary")
	var sum_card := PanelContainer.new()
	sum_card.add_theme_stylebox_override("panel", _make_box(Color(1.0, 1.0, 1.0), Color(0.898, 0.831, 0.745), UiScale.RADIUS_MD, UiScale.SPACE_4, UiScale.SPACE_3))
	var sv := VBoxContainer.new()
	sv.add_theme_constant_override("separation", UiScale.SPACE_2)
	var l1 := Label.new()
	l1.autowrap_mode = TextServer.AUTOWRAP_WORD_SMART
	l1.text = "%s: %s" % [_t("Total Pendapatan", "Total Earned"), I18n.format_balance(int(res["payout_rp"]), _loc())]
	l1.add_theme_font_size_override("font_size", UiScale.TYPE_LABEL)
	l1.add_theme_color_override("font_color", Color(0.129, 0.431, 0.263))
	var l2 := Label.new()
	l2.autowrap_mode = TextServer.AUTOWRAP_WORD_SMART
	l2.text = "+%d XP (Lv.%d)" % [int(res["xp_gained"]), Progression.level_from_xp(int(_save.get("xp", 0)))]
	l2.add_theme_font_size_override("font_size", UiScale.TYPE_BODY)
	l2.add_theme_color_override("font_color", Color(0.541, 0.322, 0.118))
	var l3 := Label.new()
	l3.autowrap_mode = TextServer.AUTOWRAP_WORD_SMART
	l3.text = _t("Status: Dipecat (gaji kontrak hangus)" if bool(res["fired"]) else "Status: Shift Bagus!", "Status: Fired (contract forfeited)" if bool(res["fired"]) else "Status: Great Shift!")
	l3.add_theme_font_size_override("font_size", UiScale.TYPE_BODY)
	l3.add_theme_color_override("font_color", Color(0.690, 0.243, 0.165) if bool(res["fired"]) else Color(0.176, 0.129, 0.094))
	sv.add_child(l1)
	sv.add_child(l2)
	sv.add_child(l3)
	var clean_sum := int(res.get("clean_pct", 100))
	var l_clean := Label.new()
	l_clean.autowrap_mode = TextServer.AUTOWRAP_WORD_SMART
	l_clean.text = _t("★ Kebersihan Rumah: 0%% → %d%% %s" % [clean_sum, "BERKILAU!" if clean_sum >= 100 else ""], "★ Room Cleanliness: 0%% → %d%% %s" % [clean_sum, "SPARKLING!" if clean_sum >= 100 else ""])
	l_clean.add_theme_font_size_override("font_size", UiScale.TYPE_BODY)
	l_clean.add_theme_color_override("font_color", Color(0.141, 0.329, 0.490))
	sv.add_child(l_clean)
	var meal_rp := int(res.get("meal_cost_rp", 0))
	if meal_rp > 0:
		var l_meal := Label.new()
		l_meal.autowrap_mode = TextServer.AUTOWRAP_WORD_SMART
		l_meal.text = _t("Uang Makan & Transport: -%s" % I18n.format_balance(meal_rp, "id"), "Daily Meal & Commute: -%s" % I18n.format_balance(meal_rp, "en"))
		l_meal.add_theme_font_size_override("font_size", UiScale.TYPE_BODY)
		l_meal.add_theme_color_override("font_color", Color(0.690, 0.243, 0.165))
		sv.add_child(l_meal)
	var btn_ok := Button.new()
	btn_ok.text = _t("Kembali ke Kos", "Return to Kos")
	btn_ok.custom_minimum_size = Vector2(0, UiScale.BUTTON_SM)
	_style_btn(btn_ok, Color(0.176, 0.478, 0.325), Color(0.145, 0.396, 0.271), Color(1.0, 1.0, 1.0))
	btn_ok.pressed.connect(func():
		_btn_modal_close.emit_signal("pressed")
	)
	sv.add_child(btn_ok)
	sum_card.add_child(sv)
	_modal_list.add_child(sum_card)
	_show_modal()

func _open_levelup_modal(new_lv: int, res: Dictionary) -> void:
	_clear_modal()
	_modal_title.text = _t("Selamat! Naik ke Level %d" % new_lv, "Level Up! Now Level %d" % new_lv)
	var lv_card := PanelContainer.new()
	lv_card.add_theme_stylebox_override("panel", _make_box(Color(1.0, 1.0, 1.0), Color(0.898, 0.831, 0.745), UiScale.RADIUS_MD, UiScale.SPACE_4, UiScale.SPACE_3))
	var lv_v := VBoxContainer.new()
	lv_v.add_theme_constant_override("separation", UiScale.SPACE_2)
	var sub := Label.new()
	sub.autowrap_mode = TextServer.AUTOWRAP_WORD_SMART
	sub.text = _t("Majikan makin menghargai kerja keras %s." % String(_save.get("player_name", "Mbak Sari")), "Employers appreciate %s's hard work!" % String(_save.get("player_name", "Mbak Sari")))
	sub.add_theme_font_size_override("font_size", UiScale.TYPE_BODY)
	sub.add_theme_color_override("font_color", Color(0.176, 0.129, 0.094))
	var pay_lbl := Label.new()
	var st_txt := _t("Dipecat" if bool(res.get("fired", false)) else "Shift Bagus!", "Fired" if bool(res.get("fired", false)) else "Great Shift!")
	pay_lbl.text = "%s: %s · +%d XP (%s)" % [_t("Pendapatan Shift", "Shift Earnings"), I18n.format_balance(int(res.get("payout_rp", 0)), _loc()), int(res.get("xp_gained", 0)), st_txt]
	pay_lbl.add_theme_font_size_override("font_size", UiScale.TYPE_BODY)
	pay_lbl.add_theme_color_override("font_color", Color(0.129, 0.431, 0.263))
	lv_v.add_child(sub)
	lv_v.add_child(pay_lbl)
	for ul in _pending_level_unlocks:
		var ul_lbl := Label.new()
		ul_lbl.autowrap_mode = TextServer.AUTOWRAP_WORD_SMART
		ul_lbl.text = "★ %s" % String(ul)
		ul_lbl.add_theme_font_size_override("font_size", UiScale.TYPE_BODY)
		ul_lbl.add_theme_color_override("font_color", Color(0.541, 0.322, 0.118))
		lv_v.add_child(ul_lbl)
	var btn_lv_ok := Button.new()
	btn_lv_ok.text = _t("Lanjut Bekerja", "Continue")
	btn_lv_ok.custom_minimum_size = Vector2(0, UiScale.BUTTON_SM)
	_style_btn(btn_lv_ok, Color(0.176, 0.478, 0.325), Color(0.145, 0.396, 0.271), Color(1.0, 1.0, 1.0))
	btn_lv_ok.pressed.connect(func():
		_btn_modal_close.emit_signal("pressed")
	)
	lv_v.add_child(btn_lv_ok)
	lv_card.add_child(lv_v)
	_modal_list.add_child(lv_card)
	_pending_level_unlocks = []
	_show_modal()

func _open_rent_modal(res: Dictionary = {}, leveled_up_to: int = 0) -> void:
	_clear_modal()
	_modal_title.text = _t("Ibu Melati Menagih Sewa Kos", "Ibu Melati: Weekly Kos Rent")
	var hdr_card := PanelContainer.new()
	hdr_card.add_theme_stylebox_override("panel", _make_box(Color(1.0, 1.0, 1.0), Color(0.898, 0.831, 0.745), UiScale.RADIUS_MD, UiScale.SPACE_3, UiScale.SPACE_3))
	var hdr_row := HBoxContainer.new()
	hdr_row.add_theme_constant_override("separation", UiScale.SPACE_3)
	var p_frame := PanelContainer.new()
	p_frame.custom_minimum_size = Vector2(68, UiScale.BUTTON_PRIMARY)
	p_frame.add_theme_stylebox_override("panel", _make_box(Color(0.965, 0.925, 0.867), Color(0.776, 0.612, 0.427), UiScale.RADIUS_MD, UiScale.SPACE_1, UiScale.SPACE_1))
	var p_rect := TextureRect.new()
	p_rect.texture = Portraits.get_portrait("ibu_melati", "strict")
	p_rect.custom_minimum_size = Vector2(62, UiScale.BUTTON_PRIMARY)
	p_rect.expand_mode = TextureRect.EXPAND_IGNORE_SIZE
	p_rect.stretch_mode = TextureRect.STRETCH_KEEP_ASPECT_COVERED
	p_frame.add_child(p_rect)
	hdr_row.add_child(p_frame)
	var quote_lbl := Label.new()
	quote_lbl.autowrap_mode = TextServer.AUTOWRAP_WORD_SMART
	quote_lbl.size_flags_horizontal = Control.SIZE_EXPAND_FILL
	quote_lbl.text = _t("\"Waktunya bayar sewa kamar mingguan ya, Neng.\"", "\"Time for your weekly kos room rent.\"")
	quote_lbl.add_theme_font_size_override("font_size", UiScale.TYPE_BODY)
	quote_lbl.add_theme_color_override("font_color", Color(0.176, 0.129, 0.094))
	hdr_row.add_child(quote_lbl)
	hdr_card.add_child(hdr_row)
	_modal_list.add_child(hdr_card)
	if leveled_up_to > 0:
		var lv_lbl := Label.new()
		lv_lbl.autowrap_mode = TextServer.AUTOWRAP_WORD_SMART
		lv_lbl.text = _t("★ Naik ke Level %d!" % leveled_up_to, "★ Level Up to %d!" % leveled_up_to)
		lv_lbl.add_theme_font_size_override("font_size", UiScale.TYPE_BODY)
		lv_lbl.add_theme_color_override("font_color", Color(0.541, 0.322, 0.118))
		_modal_list.add_child(lv_lbl)
		for ul in _pending_level_unlocks:
			var ul_lbl := Label.new()
			ul_lbl.autowrap_mode = TextServer.AUTOWRAP_WORD_SMART
			ul_lbl.text = "• %s" % String(ul)
			ul_lbl.add_theme_font_size_override("font_size", UiScale.TYPE_BODY)
			ul_lbl.add_theme_color_override("font_color", Color(0.129, 0.431, 0.263))
			_modal_list.add_child(ul_lbl)
		_pending_level_unlocks = []
	if not res.is_empty():
		var sum_lbl := Label.new()
		sum_lbl.autowrap_mode = TextServer.AUTOWRAP_WORD_SMART
		var st_txt := _t("Dipecat" if bool(res.get("fired", false)) else "Shift Bagus", "Fired" if bool(res.get("fired", false)) else "Great Shift")
		sum_lbl.text = "%s: +%s · +%d XP (%s)" % [_t("Hasil Shift", "Shift Result"), I18n.format_balance(int(res.get("payout_rp", 0)), _loc()), int(res.get("xp_gained", 0)), st_txt]
		sum_lbl.add_theme_font_size_override("font_size", UiScale.TYPE_BODY)
		sum_lbl.add_theme_color_override("font_color", Color(0.129, 0.431, 0.263))
		_modal_list.add_child(sum_lbl)
	var pending := int(_save.get("pending_rent_rp", 0))
	var rent_rp := pending if pending > 0 else 120000
	var bal := int(_save.get("balance_rp", 0))
	var info := Label.new()
	info.autowrap_mode = TextServer.AUTOWRAP_WORD_SMART
	info.size_flags_horizontal = Control.SIZE_EXPAND_FILL
	info.text = _t(
		"Tagihan sewa kamar kos: %s\nSaldo dompetmu: %s" % [I18n.format_balance(rent_rp, "id"), I18n.format_balance(bal, "id")],
		"Kos room rent due: %s\nYour wallet: %s" % [I18n.format_balance(rent_rp, "en"), I18n.format_balance(bal, "en")]
	)
	info.add_theme_font_size_override("font_size", UiScale.TYPE_BODY)
	info.add_theme_color_override("font_color", Color(0.176, 0.129, 0.094))
	_modal_list.add_child(info)

	var btn_pay := Button.new()
	btn_pay.set_meta("skip_auto_style", true)
	btn_pay.text = _t("Bayar Sekarang (%s)" % I18n.format_balance(rent_rp, "id"), "Pay Now (%s)" % I18n.format_balance(rent_rp, "en"))
	btn_pay.disabled = bal < rent_rp
	_style_btn(btn_pay, Color(0.176, 0.478, 0.325), Color(0.145, 0.396, 0.271), Color(1.0, 1.0, 1.0))
	btn_pay.pressed.connect(func():
		var pr := Progression.pay_weekly_rent(_save, true, 120000)
		if pr["ok"]:
			_save = pr["save"]
			_save = Settings.append_daily_log(_save, {
				"day": int(_save.get("day", 1)),
				"kind": "rent",
				"title_id": "Bayar Sewa Kos",
				"title_en": "Paid Kos Rent",
				"delta_rp": -rent_rp,
			})
			SaveStore.save_to_slot(_save, _active_slot)
			_play_sfx(_wav_coin)
			_modal_backdrop.visible = false
			_refresh_hud()
	)
	var btn_later := Button.new()
	btn_later.set_meta("skip_auto_style", true)
	btn_later.text = _t("Bayar Nanti (+Denda %s)" % I18n.format_balance(15000, "id"), "Pay Later (+%s Fee)" % I18n.format_balance(15000, "en"))
	_style_btn(btn_later, Color(1.0, 1.0, 1.0), Color(0.84, 0.74, 0.62), Color(0.431, 0.337, 0.255))
	btn_later.pressed.connect(func():
		var pr := Progression.pay_weekly_rent(_save, false, 120000)
		_save = pr["save"]
		_save = Settings.append_daily_log(_save, {
			"day": int(_save.get("day", 1)),
			"kind": "rent_late",
			"title_id": "Tunda Sewa (+Denda)",
			"title_en": "Deferred Rent (+Fee)",
			"delta_rp": 0,
		})
		SaveStore.save_to_slot(_save, _active_slot)
		_modal_backdrop.visible = false
		_refresh_hud()
	)
	_modal_list.add_child(btn_pay)
	_modal_list.add_child(btn_later)
	if _btn_modal_close != null:
		_btn_modal_close.visible = false
	_show_modal()
	call_deferred("_defer_grab_focus", btn_later if btn_pay.disabled else btn_pay)

func _open_market_modal(vendor: Dictionary = {}) -> void:
	_clear_modal()
	var vendor_name := String(vendor.get("label_en" if _loc() == "en" else "label_id", ""))
	if vendor_name == "":
		_modal_title.text = _t("Pasar Pagi · Semua Lapak", "Pasar Pagi · All Stalls")
	else:
		_modal_title.text = _t("Pasar Pagi · %s" % vendor_name, "Pasar Pagi · %s" % vendor_name)
	var board := MarketBoardScene.new()
	_modal_list.add_child(board)
	board.setup(int(_save.get("day", 1)), _save, _loc(), String(vendor.get("id", "")))
	board.buy_requested.connect(_buy_market_offer)
	_show_modal()

func _buy_market_offer(vendor_id: String, item_id: String) -> void:
	var res := PasarPagi.buy_offer(_save, vendor_id, item_id)
	if not bool(res.get("ok", false)):
		match String(res.get("reason", "")):
			"insufficient_funds":
				_show_toast(_t("Saldo belum cukup untuk menu ini.", "Not enough balance for this item."))
			"sold_out":
				_show_toast(_t("Lapak ini sudah habis untuk hari ini.", "This stall is sold out for today."))
			_:
				_show_toast(_t("Lapak sedang sibuk. Coba lagi.", "The stall is busy. Try again."))
		return
	_save = res["save"]
	var item: Dictionary = Progression.SUPPLY_SHOP_ITEMS.get(item_id, {})
	var title_id := String(item.get("label_id", item_id))
	var title_en := String(item.get("label_en", item_id))
	_save = Settings.append_daily_log(_save, {
		"day": int(_save.get("day", 1)),
		"kind": "market",
		"title_id": "Pasar Pagi · %s" % title_id,
		"title_en": "Pasar Pagi · %s" % title_en,
		"delta_rp": -int(res.get("price_rp", 0)),
	})
	SaveStore.save_to_slot(_save, _active_slot)
	_play_sfx(_wav_coin)
	var e_gain := int(res.get("energy_after", 0)) - int(res.get("energy_before", 0))
	var m_gain := int(res.get("mood_after", 0)) - int(res.get("mood_before", 0))
	var bought_name := title_en if _loc() == "en" else title_id
	_show_toast(_t("%s dibeli — +%d energi, +%d semangat.", "%s bought — +%d energy, +%d mood.") % [bought_name, e_gain, m_gain])
	_open_market_modal(PasarPagi.get_vendor(vendor_id))
	_refresh_hud()

func _open_hall_modal() -> void:
	_clear_modal()
	_modal_title.text = _t("Papan Warga · Balai RT 04", "Community Board · RT 04 Hall")
	var board := BalaiBoardScene.new()
	_modal_list.add_child(board)
	board.setup(int(_save.get("day", 1)), _save, _loc())
	board.notice_claim_requested.connect(_claim_hall_notice)
	board.donate_requested.connect(_donate_hall_fund)
	board.seasonal_event_requested.connect(_claim_seasonal_event)
	_show_modal()

func _claim_hall_notice() -> void:
	var day := int(_save.get("day", 1))
	var res := BalaiWarga.claim_notice(_save, day)
	if not bool(res.get("ok", false)):
		return
	_save = res["save"]
	_save = Settings.append_daily_log(_save, {
		"day": day,
		"kind": "community",
		"title_id": "Baca Papan Warga",
		"title_en": "Read Community Board",
		"delta_rp": 0,
	})
	SaveStore.save_to_slot(_save, _active_slot)
	_play_sfx(_wav_click)
	var mood_gain := int(res.get("mood_after", 0)) - int(res.get("mood_before", 0))
	_show_toast(_t("Warta dibaca — +%d semangat, +%d XP.", "Notice read — +%d mood, +%d XP.") % [mood_gain, int(res.get("xp_gain", 0))], "pak_rt", "happy")
	_open_hall_modal()
	_refresh_hud()

func _donate_hall_fund(amount_rp: int) -> void:
	var day := int(_save.get("day", 1))
	var res := BalaiWarga.donate(_save, amount_rp, day)
	if not bool(res.get("ok", false)):
		match String(res.get("reason", "")):
			"insufficient_funds":
				_show_toast(_t("Saldo belum cukup untuk iuran ini.", "Not enough balance for this contribution."))
			"already_donated":
				_show_toast(_t("Iuran hari ini sudah masuk. Kembali besok, ya.", "Today's contribution is already in. Come back tomorrow."))
			"fund_complete":
				_show_toast(_t("Kas warga sudah lengkap.", "The community fund is already complete."))
			"amount_exceeds_remaining":
				_show_toast(_t("Nominal itu melebihi sisa kas warga.", "That amount is more than the fund still needs."))
			_:
				_show_toast(_t("Iuran belum bisa dicatat. Coba lagi.", "The contribution could not be recorded. Try again."))
		return
	_save = res["save"]
	_save = Settings.append_daily_log(_save, {
		"day": day,
		"kind": "community",
		"title_id": "Iuran Kas Warga",
		"title_en": "Community Fund Contribution",
		"delta_rp": -amount_rp,
	})
	SaveStore.save_to_slot(_save, _active_slot)
	_play_sfx(_wav_coin)
	var mood_gain := int(res.get("mood_after", 0)) - int(res.get("mood_before", 0))
	var xp_gain := int(res.get("xp_gain", 0))
	var rp_txt := I18n.format_balance(amount_rp, "id")
	var message := _t("Iuran %s dicatat — +%d XP, +%d semangat." % [rp_txt, xp_gain, mood_gain], "Contribution %s recorded — +%d XP, +%d mood." % [rp_txt, xp_gain, mood_gain])
	if bool(res.get("tier_unlocked", false)):
		var tier_cfg := BalaiWarga.tier_config(int(res.get("tier_after", 0)))
		if not tier_cfg.is_empty():
			message = _t("Tahap balai terbuka: %s!" % String(tier_cfg["label_id"]), "Hall tier unlocked: %s!" % String(tier_cfg["label_en"]))
			_refresh_hall_props()
			_burst_chore_sparkles(player.position)
	elif bool(res.get("fund_complete", false)):
		message = _t("Kas warga lengkap — terima kasih, warga!", "The community fund is complete — thank you, neighbors!")
	_show_toast(message, "pak_rt", "happy")
	_open_hall_modal()
	_refresh_hud()

func _claim_seasonal_event() -> void:
	var day := int(_save.get("day", 1))
	var res := SeasonalEvents.claim(_save, day)
	if not bool(res.get("ok", false)):
		match String(res.get("reason", "")):
			"already_claimed":
				_show_toast(_t("Agenda hari ini sudah kamu ikuti.", "You've already joined today's event."))
			"insufficient_funds":
				_show_toast(_t("Saldo belum cukup untuk patungan ini.", "Not enough balance to chip in."))
			_:
				_show_toast(_t("Hari ini tidak ada agenda musiman.", "There is no seasonal event today."))
		return
	_save = res["save"]
	var event: Dictionary = res.get("event", {})
	var cost_rp := int(res.get("cost_rp", 0))
	var xp_gain := int(res.get("xp_gain", 0))
	var mood_gain := int(res.get("mood_after", 0)) - int(res.get("mood_before", 0))
	var event_id := String(res.get("event_id", ""))
	_save = Settings.append_daily_log(_save, {
		"day": day,
		"kind": "seasonal",
		"title_id": String(event.get("title_id", "Agenda Warga")),
		"title_en": String(event.get("title_en", "Community Event")),
		"delta_rp": -cost_rp,
	})
	if not _smoke_mode:
		SaveStore.save_to_slot(_save, _active_slot)
	_play_sfx(_wav_fanfare if event_id == "lebaran_open_house" else _wav_click)
	var message := ""
	if cost_rp > 0:
		message = _t(
			"%s — patungan %s, +%d semangat, +%d XP." % [String(event.get("title_id", "")), I18n.format_balance(cost_rp, "id"), mood_gain, xp_gain],
			"%s — chipped in %s, +%d mood, +%d XP." % [String(event.get("title_en", "")), I18n.format_balance(cost_rp, "en"), mood_gain, xp_gain]
		)
	else:
		message = _t(
			"%s — +%d semangat, +%d XP." % [String(event.get("title_id", "")), mood_gain, xp_gain],
			"%s — +%d mood, +%d XP." % [String(event.get("title_en", "")), mood_gain, xp_gain]
		)
	_show_toast(message, "pak_rt", "happy")
	_open_hall_modal()
	_refresh_hud()

func _open_warung_modal() -> void:
	_clear_modal()
	_modal_title.text = _t("Buku Warung · Warung Bu Tini", "Warung Ledger · Bu Tini's Shop")
	var board := WarungBuTiniBoardScene.new()
	_modal_list.add_child(board)
	board.setup(int(_save.get("day", 1)), _save, _loc())
	board.buy_requested.connect(_buy_warung_item)
	board.kasbon_requested.connect(_take_warung_kasbon)
	board.pay_requested.connect(_pay_warung_debt)
	board.loan_requested.connect(_borrow_warung_loan)
	_show_modal()

func _buy_warung_item(item_id: String) -> void:
	var res := WarungBuTini.buy_cash(_save, item_id)
	if not bool(res.get("ok", false)):
		if String(res.get("reason", "")) == "insufficient_funds":
			_show_toast(_t("Saldo belum cukup untuk barang ini.", "Not enough balance for this item."))
		else:
			_show_toast(_t("Barang ini belum tersedia.", "This item is not available."))
		return
	_save = res["save"]
	var item: Dictionary = res.get("item", {})
	var cost_rp := int(res.get("cost_rp", 0))
	var title_id := String(item.get("label_id", item_id))
	var title_en := String(item.get("label_en", item_id))
	_save = Settings.append_daily_log(_save, {
		"day": int(_save.get("day", 1)),
		"kind": "warung",
		"title_id": "Warung Bu Tini · %s" % title_id,
		"title_en": "Warung Bu Tini · %s" % title_en,
		"delta_rp": -cost_rp,
	})
	SaveStore.save_to_slot(_save, _active_slot)
	_play_sfx(_wav_coin)
	var e_gain := int(res.get("energy_after", 0)) - int(res.get("energy_before", 0))
	var m_gain := int(res.get("mood_after", 0)) - int(res.get("mood_before", 0))
	var bought_name := title_en if _loc() == "en" else title_id
	_show_toast(_t("%s dibeli — +%d energi, +%d semangat.", "%s bought — +%d energy, +%d mood.") % [bought_name, e_gain, m_gain], "ibu_tini", "happy")
	_open_warung_modal()
	_refresh_hud()

func _take_warung_kasbon() -> void:
	var day := int(_save.get("day", 1))
	var res := WarungBuTini.take_kasbon(_save, day)
	if not bool(res.get("ok", false)):
		match String(res.get("reason", "")):
			"already_claimed":
				_show_toast(_t("Kasbon hari ini sudah diambil. Kembali besok, ya.", "Today's credit is already taken. Come back tomorrow."))
			"debt_cap_exceeded":
				_show_toast(_t("Batas kasbon tercapai. Lunasi sebagian dulu, ya.", "The credit limit is full. Settle some of it first."))
			_:
				_show_toast(_t("Kasbon belum bisa dicatat.", "The credit could not be recorded."))
		return
	_save = res["save"]
	var debt_added := int(res.get("debt_added_rp", 0))
	_save = Settings.append_daily_log(_save, {
		"day": day,
		"kind": "kasbon",
		"title_id": "Kasbon · Nasi Bungkus Bu Tini",
		"title_en": "On Credit · Bu Tini's Rice Pack",
		"delta_rp": 0,
	})
	SaveStore.save_to_slot(_save, _active_slot)
	_play_sfx(_wav_click)
	var e_gain := int(res.get("energy_after", 0)) - int(res.get("energy_before", 0))
	var m_gain := int(res.get("mood_after", 0)) - int(res.get("mood_before", 0))
	var amount_text := I18n.format_balance(debt_added, "id")
	_show_toast(_t("Nasi bungkus dikasbon %s — +%d energi, +%d semangat. Bayar lewat Buku Kasbon.", "Rice pack on credit for %s — +%d energy, +%d mood. Pay later through the ledger.") % [amount_text, e_gain, m_gain], "ibu_tini", "happy")
	_open_warung_modal()
	_refresh_hud()

func _pay_warung_debt(debt_id: String) -> void:
	var pk := Progression.pay_kasbon(_save, debt_id)
	if not bool(pk.get("ok", false)):
		match String(pk.get("reason", "")):
			"insufficient_funds":
				_show_toast(_t("Saldo belum cukup untuk melunasi kasbon ini.", "Not enough balance to pay off this credit."))
			"already_paid":
				_show_toast(_t("Kasbon ini sudah lunas.", "This credit is already paid off."))
			_:
				_show_toast(_t("Catatan kasbon tidak ditemukan.", "The credit record was not found."))
		return
	_save = pk["save"]
	var amount := int(pk.get("amount_rp", 0))
	_save = Settings.append_daily_log(_save, {
		"day": int(_save.get("day", 1)),
		"kind": "kasbon",
		"title_id": "Lunasi Kasbon Warung",
		"title_en": "Settle Warung Credit",
		"delta_rp": -amount,
	})
	SaveStore.save_to_slot(_save, _active_slot)
	_play_sfx(_wav_coin)
	var xp_gain := int(pk.get("xp_gained", 0))
	var msg := _t("Kasbon %s lunas — +%d XP." % [I18n.format_balance(amount, "id"), xp_gain], "Credit of %s paid off — +%d XP." % [I18n.format_balance(amount, "id"), xp_gain])
	if xp_gain <= 0:
		msg = _t("Kasbon %s lunas. Terima kasih, ya!" % I18n.format_balance(amount, "id"), "Credit of %s paid off. Thank you!" % I18n.format_balance(amount, "id"))
	_show_toast(msg, "ibu_tini", "happy")
	_open_warung_modal()
	_refresh_hud()

func _borrow_warung_loan() -> void:
	var res := Progression.record_kasbon(_save, "Warung Bu Tini", WarungBuTini.EMERGENCY_LOAN_RP)
	if not bool(res.get("ok", false)):
		if String(res.get("reason", "")) == "debt_cap_exceeded":
			_show_toast(_t("Batas kasbon tercapai. Lunasi sebagian dulu, ya.", "The credit limit is full. Settle some of it first."))
		else:
			_show_toast(_t("Pinjaman darurat belum bisa dicatat.", "The emergency loan could not be recorded."))
		return
	_save = res["save"]
	_save = Settings.append_daily_log(_save, {
		"day": int(_save.get("day", 1)),
		"kind": "kasbon",
		"title_id": "Pinjam Darurat · Warung Bu Tini",
		"title_en": "Emergency Loan · Bu Tini's Shop",
		"delta_rp": 0,
	})
	SaveStore.save_to_slot(_save, _active_slot)
	_play_sfx(_wav_coin)
	var amount_text := I18n.format_balance(WarungBuTini.EMERGENCY_LOAN_RP, "id")
	_show_toast(_t("Pinjam darurat %s dicatat di Buku Kasbon. Tidak ada bunga." % amount_text, "Emergency loan of %s recorded in the ledger. No interest." % amount_text), "ibu_tini", "neutral")
	_open_warung_modal()
	_refresh_hud()

func _open_garden_modal() -> void:
	_clear_modal()
	_modal_title.text = _t("Papan Taman · Taman Bibit RT 04", "Garden Board · RT 04 Seed Garden")
	var board := TamanBibitBoardScene.new()
	_modal_list.add_child(board)
	board.setup(int(_save.get("day", 1)), _save, _loc())
	board.tend_requested.connect(_tend_garden_plot)
	_show_modal()

func _tend_garden_plot(plot_index: int) -> void:
	var day := int(_save.get("day", 1))
	var res := TamanBibit.tend(_save, plot_index, day)
	if not bool(res.get("ok", false)):
		match String(res.get("reason", "")):
			"insufficient_funds":
				_show_toast(_t("Saldo belum cukup untuk bibit ini.", "Not enough balance for these seeds."))
			"already_watered":
				_show_toast(_t("Bed ini sudah disiram hari ini.", "This bed was already watered today."))
			_:
				_show_toast(_t("Bed ini belum bisa dirawat.", "This bed cannot be tended right now."))
		return
	_save = res["save"]
	var bed := TamanBibit.get_bed(plot_index)
	var crop_id := String(bed.get("label_id", ""))
	var crop_en := String(bed.get("label_en", ""))
	var action := String(res.get("action", ""))
	var message := ""
	if action == "planted":
		_save = Settings.append_daily_log(_save, {
			"day": day,
			"kind": "garden",
			"title_id": "Tanam %s" % crop_id,
			"title_en": "Plant %s" % crop_en,
			"delta_rp": -int(res.get("cost_rp", 0)),
		})
		_play_sfx(_wav_click)
		message = _t("Bibit %s ditanam. Siram sekali sehari." % crop_id, "%s seedlings planted. Water once a day." % crop_en)
	elif action == "harvested":
		_save = Settings.append_daily_log(_save, {
			"day": day,
			"kind": "garden",
			"title_id": "Panen %s" % crop_id,
			"title_en": "Harvest %s" % crop_en,
			"delta_rp": int(res.get("reward_rp", 0)),
		})
		_play_sfx(_wav_coin)
		if player != null:
			_burst_chore_sparkles(player.position)
		var mood_gain := int(res.get("mood_after", 0)) - int(res.get("mood_before", 0))
		message = _t(
			"Panen %s! +%s, +%d XP, +%d semangat." % [crop_id, I18n.format_balance(int(res.get("reward_rp", 0)), "id"), int(res.get("xp_gain", 0)), mood_gain],
			"Harvested %s! +%s, +%d XP, +%d mood." % [crop_en, I18n.format_balance(int(res.get("reward_rp", 0)), "id"), int(res.get("xp_gain", 0)), mood_gain]
		)
	else:
		_play_sfx(_wav_click)
		message = _t(
			"%s disiram (%d/%d)." % [crop_id, int(res.get("water", 0)), int(res.get("water_need", 0))],
			"%s watered (%d/%d)." % [crop_en, int(res.get("water", 0)), int(res.get("water_need", 0))]
		)
	SaveStore.save_to_slot(_save, _active_slot)
	_show_toast(message)
	_refresh_garden_props()
	_open_garden_modal()
	_refresh_hud()

func _open_office_modal() -> void:
	_clear_modal()
	_modal_title.text = _t("Papan Karier · Kantor Agensi ART", "Career Board · ART Agency Office")
	var board := CareerOfficeBoardScene.new()
	_modal_list.add_child(board)
	board.setup(int(_save.get("day", 1)), _save, _loc())
	board.consult_requested.connect(_consult_office)
	_show_modal()

func _consult_office() -> void:
	var day := int(_save.get("day", 1))
	var res := CareerOffice.consult(_save, day)
	if not bool(res.get("ok", false)):
		_show_toast(_t("Kamu sudah konsultasi hari ini. Kembali besok ya.", "You already consulted today. Come back tomorrow."))
		return
	_save = res["save"]
	_save = Settings.append_daily_log(_save, {
		"day": day,
		"kind": "career",
		"title_id": "Konsultasi Karier di Kantor Agensi",
		"title_en": "Career consultation at the Agency Office",
		"delta_rp": 0,
	})
	_play_sfx(_wav_click)
	_show_toast(_t(
		"Konsultasi karier: +%d XP, +%d semangat." % [int(res.get("xp_gain", 0)), int(res.get("mood_gain", 0))],
		"Career consultation: +%d XP, +%d mood." % [int(res.get("xp_gain", 0)), int(res.get("mood_gain", 0))]
	), "player", "happy")
	SaveStore.save_to_slot(_save, _active_slot)
	_open_office_modal()
	_refresh_hud()

func _open_posyandu_modal(feedback: Dictionary = {}) -> void:
	var day := int(_save.get("day", 1))
	if int(_posyandu_feedback.get("day", 0)) != day:
		_posyandu_feedback = {}
	var board_feedback: Dictionary = feedback if not feedback.is_empty() else _posyandu_feedback
	_clear_modal()
	_modal_title.text = _t("Papan Tumbuh · Posyandu Melati", "Growth Board · Posyandu Melati")
	var board := PosyanduBoardScene.new()
	_modal_list.add_child(board)
	board.setup(day, _save, _loc(), board_feedback)
	board.record_requested.connect(_record_posyandu)
	_show_modal()

func _record_posyandu(answers: Array) -> void:
	var day := int(_save.get("day", 1))
	var res := Posyandu.record(_save, day, answers)
	if not bool(res.get("ok", false)):
		if String(res.get("reason", "")) == "already_recorded":
			_show_toast(_t("Catatan Posyandu hari ini sudah tersimpan.", "Today's Posyandu notes are already saved."))
		else:
			_show_toast(_t("Pilih status untuk ketiga anak terlebih dahulu.", "Choose a trend for all three children first."))
		return
	_save = res["save"]
	res["day"] = day
	_posyandu_feedback = res
	_save = Settings.append_daily_log(_save, {
		"day": day,
		"kind": "community",
		"title_id": "Mencatat Tumbuh Kembang di Posyandu",
		"title_en": "Recording child growth at Posyandu",
		"delta_rp": 0,
	})
	_play_sfx(_wav_click)
	_show_toast(_t(
		"Catatan Posyandu: tepat %d dari %d, +%d XP, +%d semangat." % [int(res.get("correct", 0)), int(res.get("total", 0)), int(res.get("xp_gain", 0)), int(res.get("mood_gain", 0))],
		"Posyandu records: %d of %d correct, +%d XP, +%d mood." % [int(res.get("correct", 0)), int(res.get("total", 0)), int(res.get("xp_gain", 0)), int(res.get("mood_gain", 0))]
	), "player", "happy")
	SaveStore.save_to_slot(_save, _active_slot)
	_open_posyandu_modal(res)
	_refresh_hud()

func _open_map_modal() -> void:
	if _is_sleeping:
		return
	_clear_modal()
	_modal_title.text = _t("Peta Lingkungan & Wilayah Kerja", "Neighborhood & District Map")
	var nodes := Portraits.get_map_destinations(_save, _world_mode)
	_add_modal_section(_t("LOKASI SAAT INI (KETUK UNTUK PINDAH)", "NEARBY PLACES (TAP TO TRAVEL)"))
	var narrow_places := get_viewport() != null and get_viewport().get_visible_rect().size.x < 720.0
	var place_row := GridContainer.new()
	place_row.columns = 2 if narrow_places else 4
	place_row.size_flags_horizontal = Control.SIZE_EXPAND_FILL
	place_row.add_theme_constant_override("h_separation", UiScale.SPACE_2)
	place_row.add_theme_constant_override("v_separation", UiScale.SPACE_2)
	for node in nodes:
		if String(node.get("kind", "")) != "place":
			continue
		var act := String(node.get("action", "kos"))
		var is_act := bool(node.get("active", false))
		var b := Button.new()
		b.set_meta("skip_auto_style", true)
		b.size_flags_horizontal = Control.SIZE_EXPAND_FILL
		var lbl := String(node["label_en"] if _loc() == "en" else node["label_id"])
		b.text = ("%s ✓" if is_act else "%s") % lbl
		if is_act:
			_style_btn(b, Color(0.176, 0.478, 0.325), Color(0.145, 0.396, 0.271), Color(1.0, 1.0, 1.0))
		else:
			_style_btn(b, Color(1.0, 1.0, 1.0), Color(0.84, 0.74, 0.62), Color(0.176, 0.129, 0.094))
		b.disabled = _in_shift and act != "shift"
		b.pressed.connect(func():
			_modal_backdrop.visible = false
			if act == "kos" and not _in_shift:
				_enter_home_mode()
			elif act == "street" and not _in_shift:
				_enter_street_mode(_world_mode)
			elif act == "market" and not _in_shift:
				_enter_market_mode()
			elif act == "hall" and not _in_shift:
				_enter_hall_mode()
			elif act == "garden" and not _in_shift:
				_enter_garden_mode()
			elif act == "warung" and not _in_shift:
				_enter_warung_mode()
			elif act == "office" and not _in_shift:
				_enter_office_mode()
			elif act == "posyandu" and not _in_shift:
				_enter_posyandu_mode()
			elif act == "shift" and not _in_shift:
				_start_shift()
		)
		place_row.add_child(b)
	_modal_list.add_child(place_row)

	_add_modal_section(_t("PETA DISTRIK KARIER", "CAREER DISTRICT MAP"))
	for node in nodes:
		if String(node.get("kind", "")) != "district":
			continue
		var tid := String(node.get("tier_id", "kamar_kos"))
		var unl := bool(node.get("unlocked", false))
		var is_act := bool(node.get("active", false))
		var lbl := String(node["label_en"] if _loc() == "en" else node["label_id"])
		var b := Button.new()
		b.set_meta("skip_auto_style", true)
		b.text = "%s%s (%d XP)%s" % ["● " if is_act else ("• " if unl else ""), lbl, int(node["min_xp"]), _t(" · ✓ Aktif", " · ✓ Active") if is_act else ("" if unl else _t(" · Terkunci", " · Locked"))]
		b.disabled = (not unl) or _in_shift
		if is_act:
			_style_btn(b, Color(0.910, 0.961, 0.925), Color(0.65, 0.84, 0.72), Color(0.129, 0.431, 0.263))
		elif unl:
			_style_btn(b, Color(1.0, 1.0, 1.0), Color(0.84, 0.74, 0.62), Color(0.176, 0.129, 0.094))
		else:
			_style_btn(b, Color(0.925, 0.894, 0.847), Color(0.82, 0.76, 0.68), Color(0.361, 0.263, 0.188))
		b.pressed.connect(func():
			var res := Progression.select_job_tier(_save, tid)
			if res["ok"]:
				_save = res["save"]
				SaveStore.save_to_slot(_save, _active_slot)
				_modal_backdrop.visible = false
				if _world_mode == "street":
					_enter_street_mode("home")
				else:
					_enter_home_mode()
				_refresh_hud()
				_maybe_show_chapter_modal(tid)
		)
		_modal_list.add_child(b)
	_show_modal()

func _open_log_modal() -> void:
	_clear_modal()
	_modal_title.text = _t("Catatan Harian ART", "Daily ART Activity Log")
	var entries := Settings.get_daily_log(_save)
	if entries.is_empty():
		var empty_lbl := Label.new()
		empty_lbl.autowrap_mode = TextServer.AUTOWRAP_WORD_SMART
		empty_lbl.text = _t("Belum ada catatan hari ini. Sapa tetangga atau mulai shift!", "No activity logged yet. Chat with neighbors or start a shift!")
		empty_lbl.add_theme_font_size_override("font_size", UiScale.TYPE_BODY)
		empty_lbl.add_theme_color_override("font_color", Color(0.431, 0.337, 0.255))
		_modal_list.add_child(empty_lbl)
	else:
		var log_card := PanelContainer.new()
		log_card.add_theme_stylebox_override("panel", _make_box(Color(1.0, 1.0, 1.0), Color(0.898, 0.831, 0.745), UiScale.RADIUS_MD, UiScale.SPACE_3, UiScale.SPACE_3))
		var lv_log := VBoxContainer.new()
		lv_log.add_theme_constant_override("separation", UiScale.SPACE_1)
		for idx in range(entries.size() - 1, -1, -1):
			var e: Dictionary = entries[idx]
			var row := Label.new()
			row.autowrap_mode = TextServer.AUTOWRAP_WORD_SMART
			var title := String(e["title_en"] if _loc() == "en" else e["title_id"])
			var drp := int(e.get("delta_rp", 0))
			var rp_txt := ""
			if drp > 0:
				rp_txt = "  +%s" % I18n.format_balance(drp, _loc())
			elif drp < 0:
				rp_txt = "  -%s" % I18n.format_balance(absi(drp), _loc())
			row.text = "%s %d · %s%s" % [_t("Hari", "Day"), int(e["day"]), title, rp_txt]
			row.add_theme_font_size_override("font_size", UiScale.TYPE_BODY)
			row.add_theme_color_override("font_color", Color(0.129, 0.431, 0.263) if drp > 0 else (Color(0.690, 0.243, 0.165) if drp < 0 else Color(0.176, 0.129, 0.094)))
			lv_log.add_child(row)
		log_card.add_child(lv_log)
		_modal_list.add_child(log_card)
	var btn_back := Button.new()
	btn_back.set_meta("skip_auto_style", true)
	btn_back.text = _t("Kembali ke Menu", "Back to Menu")
	_style_btn(btn_back, Color(0.961, 0.910, 0.827), Color(0.84, 0.72, 0.56), Color(0.361, 0.263, 0.188))
	btn_back.pressed.connect(_open_settings_modal)
	_modal_list.add_child(btn_back)
	_show_modal()

func _add_modal_section(title_txt: String) -> void:
	var sec := Label.new()
	sec.text = title_txt
	sec.add_theme_font_size_override("font_size", UiScale.TYPE_CAPTION)
	sec.add_theme_color_override("font_color", Color(0.541, 0.322, 0.118))
	_modal_list.add_child(sec)

func _open_settings_modal() -> void:
	if _is_sleeping:
		return
	_refresh_system_accessibility()
	_title_was_active_before_modal = (_title_wrap != null and _title_wrap.visible)
	if _title_wrap != null:
		_title_wrap.visible = false
	_clear_modal()
	_reset_confirm = false
	_modal_title.text = _t("Menu, Pengaturan & Catatan", "Menu, Settings & Log")
	_add_modal_section(_t("AKUN & PROGRES", "ACCOUNT & PROGRESS"))

	var btn_prof := Button.new()
	btn_prof.text = _t("Edit Profil & Karakter ART", "Edit ART Profile & Look")
	btn_prof.icon = Portraits.get_ui_icon("icon_wardrobe")
	btn_prof.expand_icon = true
	btn_prof.add_theme_constant_override("icon_max_width", UiScale.ICON_MD)
	btn_prof.disabled = _in_shift
	btn_prof.pressed.connect(func():
		_modal_backdrop.visible = false
		_open_onboarding()
		_refresh_hud()
	)
	_modal_list.add_child(btn_prof)

	var btn_live := Button.new()
	var live_name := String(_live_ops.user.get("display_name", "")) if _live_ops != null and _live_ops.is_authenticated() else ""
	btn_live.text = _t("Akun & Cloud: %s" % live_name, "Account & Cloud: %s" % live_name) if not live_name.is_empty() else _t("Akun & Cloud: Belum Masuk", "Account & Cloud: Not Signed In")
	btn_live.icon = Portraits.get_ui_icon("app_profile")
	btn_live.expand_icon = true
	btn_live.add_theme_constant_override("icon_max_width", UiScale.ICON_MD)
	btn_live.pressed.connect(_open_live_ops_modal)
	_modal_list.add_child(btn_live)

	var btn_privacy := Button.new()
	btn_privacy.text = _t("Pusat Privasi & Data", "Privacy & Data Center")
	btn_privacy.icon = Portraits.get_ui_icon("app_settings")
	btn_privacy.expand_icon = true
	btn_privacy.add_theme_constant_override("icon_max_width", UiScale.ICON_MD)
	btn_privacy.pressed.connect(_open_privacy_center_modal)
	_modal_list.add_child(btn_privacy)

	var btn_log := Button.new()
	btn_log.text = _t("Catatan Harian ART (%d)" % Settings.get_daily_log(_save).size(), "Daily ART Log (%d)" % Settings.get_daily_log(_save).size())
	btn_log.icon = Portraits.get_ui_icon("app_debt")
	btn_log.expand_icon = true
	btn_log.add_theme_constant_override("icon_max_width", UiScale.ICON_MD)
	btn_log.pressed.connect(_open_log_modal)
	_modal_list.add_child(btn_log)

	var btn_wish := Button.new()
	btn_wish.text = _t("Impian ART (%d/4)" % (_save.get("unlocked_wishlist", []) as Array).size(), "ART Dreams (%d/4)" % (_save.get("unlocked_wishlist", []) as Array).size())
	btn_wish.icon = Portraits.get_ui_icon("app_dreams")
	btn_wish.expand_icon = true
	btn_wish.add_theme_constant_override("icon_max_width", UiScale.ICON_MD)
	btn_wish.pressed.connect(_open_wishlist_modal)
	_modal_list.add_child(btn_wish)

	var btn_book := Button.new()
	btn_book.text = _t("Buku Cerita ART", "ART Story Book")
	btn_book.icon = Portraits.get_ui_icon("app_story")
	btn_book.expand_icon = true
	btn_book.add_theme_constant_override("icon_max_width", UiScale.ICON_MD)
	btn_book.pressed.connect(_open_storybook_modal)
	_modal_list.add_child(btn_book)

	var btn_ret := Button.new()
	btn_ret.text = _t("★ Papan Rezeki, Misi & Lencana" if Retention.has_unclaimed_daily_reward(_save, _today_date_str()) else "Papan Rezeki, Misi & Lencana", "★ Blessing Board, Missions & Badges" if Retention.has_unclaimed_daily_reward(_save, _today_date_str()) else "Blessing Board, Missions & Badges")
	btn_ret.icon = Portraits.get_ui_icon("app_missions")
	btn_ret.expand_icon = true
	btn_ret.add_theme_constant_override("icon_max_width", UiScale.ICON_MD)
	btn_ret.pressed.connect(_open_retention_modal)
	_modal_list.add_child(btn_ret)

	_add_modal_section(_t("AKTIVITAS & IBADAH", "ACTIVITIES & REMINDERS"))
	var pray_on := bool(_save.get("prayer_reminders", true))
	if pray_on:
		var btn_pray_now := Button.new()
		btn_pray_now.text = _t("Sholat / Doa (+12 Semangat)" + (" & Buka Puasa" if LifeRhythm.get_season(int(_save.get("day", 1))) == "ramadhan" else ""), "Pray (+12 Mood)" + (" & Break Fast" if LifeRhythm.get_season(int(_save.get("day", 1))) == "ramadhan" else ""))
		btn_pray_now.icon = Portraits.get_ui_icon("star_filled")
		btn_pray_now.expand_icon = true
		btn_pray_now.add_theme_constant_override("icon_max_width", UiScale.ICON_MD)
		btn_pray_now.pressed.connect(func():
			_modal_backdrop.visible = false
			_trigger_prayer_action()
		)
		_modal_list.add_child(btn_pray_now)

	var btn_pr_tog := Button.new()
	btn_pr_tog.text = _t("Pengingat Waktu Sholat: Aktif" if pray_on else "Pengingat Waktu Sholat: Mati", "Prayer Reminders: On" if pray_on else "Prayer Reminders: Off")
	btn_pr_tog.icon = Portraits.get_ui_icon("app_guide")
	btn_pr_tog.expand_icon = true
	btn_pr_tog.add_theme_constant_override("icon_max_width", UiScale.ICON_MD)
	btn_pr_tog.pressed.connect(func():
		_save["prayer_reminders"] = not pray_on
		SaveStore.save_to_slot(_save, _active_slot)
		if _world_mode == "home":
			_enter_home_mode()
		_open_settings_modal()
	)
	_modal_list.add_child(btn_pr_tog)

	_add_modal_section(_t("PENGATURAN SISTEM", "SYSTEM SETTINGS"))
	var btn_lang := Button.new()
	btn_lang.text = _t("Bahasa: Indonesia (Ubah ke EN)", "Language: English (Switch to ID)")
	btn_lang.icon = Portraits.get_ui_icon("app_map")
	btn_lang.expand_icon = true
	btn_lang.add_theme_constant_override("icon_max_width", UiScale.ICON_MD)
	btn_lang.pressed.connect(func():
		_play_sfx(_wav_click)
		_save["locale"] = "en" if _loc() == "id" else "id"
		SaveStore.save_to_slot(_save, _active_slot)
		_refresh_hud()
		_open_settings_modal()
	)
	_modal_list.add_child(btn_lang)

	var ui_scale_cur := Settings.sanitize_ui_scale(_save.get("ui_scale", "100"))
	var btn_ui_scale := Button.new()
	btn_ui_scale.text = _t("Ukuran Teks & UI: %s%%" % ui_scale_cur, "Text & UI Size: %s%%" % ui_scale_cur)
	btn_ui_scale.icon = Portraits.get_ui_icon("app_settings")
	btn_ui_scale.expand_icon = true
	btn_ui_scale.add_theme_constant_override("icon_max_width", UiScale.ICON_MD)
	btn_ui_scale.pressed.connect(func():
		_play_sfx(_wav_click)
		_save["ui_scale"] = Settings.next_ui_scale(_save.get("ui_scale", "100"))
		SaveStore.save_to_slot(_save, _active_slot)
		_apply_ui_scale()
		_open_settings_modal()
	)
	_modal_list.add_child(btn_ui_scale)

	var rm_manual := bool(_save.get("reduce_motion", false))
	var rm_system := bool(_system_accessibility.get("reduce_motion", false))
	var rm_on := rm_manual or rm_system
	var btn_motion := Button.new()
	if rm_system:
		btn_motion.text = _t("Kurangi Gerakan Kamera: Aktif (Sistem)", "Reduce Camera Motion: On (System)")
	else:
		btn_motion.text = _t("Kurangi Gerakan Kamera: Aktif" if rm_on else "Kurangi Gerakan Kamera: Mati", "Reduce Camera Motion: On" if rm_on else "Reduce Camera Motion: Off")
	btn_motion.icon = Portraits.get_ui_icon("app_guide")
	btn_motion.expand_icon = true
	btn_motion.add_theme_constant_override("icon_max_width", UiScale.ICON_MD)
	btn_motion.disabled = rm_system
	if rm_system:
		btn_motion.tooltip_text = _t("Mengikuti pengaturan aksesibilitas sistem.", "Following the system accessibility setting.")
	btn_motion.pressed.connect(func():
		_play_sfx(_wav_click)
		var turning_on := not rm_manual
		_save["reduce_motion"] = turning_on
		SaveStore.save_to_slot(_save, _active_slot)
		if turning_on:
			_home_idle_seconds = 0.0
			_home_hero_blend = 0.0
			_cam_punch = 0.0
		_open_settings_modal()
	)
	_modal_list.add_child(btn_motion)

	var read_aloud_on := bool(_save.get("read_aloud", false))
	var voice_available := ArtAccessibility.speech_available(_loc())
	var btn_read_aloud := Button.new()
	if voice_available:
		btn_read_aloud.text = _t("Bacakan UI: Aktif" if read_aloud_on else "Bacakan UI: Mati", "Read UI Aloud: On" if read_aloud_on else "Read UI Aloud: Off")
	else:
		btn_read_aloud.text = _t("Bacakan UI: Suara sistem tidak tersedia", "Read UI Aloud: No system voice")
		btn_read_aloud.disabled = true
	btn_read_aloud.icon = Portraits.get_ui_icon("app_chat")
	btn_read_aloud.expand_icon = true
	btn_read_aloud.add_theme_constant_override("icon_max_width", UiScale.ICON_MD)
	btn_read_aloud.tooltip_text = _t("Membacakan judul layar, dialog, notifikasi dan kontrol yang sedang fokus.", "Reads screen titles, dialogue, notifications and the focused control aloud.")
	btn_read_aloud.pressed.connect(func():
		_play_sfx(_wav_click)
		var turning_on := not bool(_save.get("read_aloud", false))
		_save["read_aloud"] = turning_on
		SaveStore.save_to_slot(_save, _active_slot)
		if not turning_on:
			ArtAccessibility.stop_speech()
		_open_settings_modal()
	)
	_modal_list.add_child(btn_read_aloud)

	var btn_sfx := Button.new()
	btn_sfx.text = _t("Efek Suara: Mati" if _muted else "Efek Suara: Aktif", "Sound SFX: Off" if _muted else "Sound SFX: On")
	btn_sfx.icon = Portraits.get_ui_icon("icon_phone")
	btn_sfx.expand_icon = true
	btn_sfx.add_theme_constant_override("icon_max_width", UiScale.ICON_MD)
	btn_sfx.pressed.connect(func():
		_muted = not _muted
		_save["muted"] = _muted
		SaveStore.save_to_slot(_save, _active_slot)
		_sync_ambient_audio()
		_open_settings_modal()
	)
	_modal_list.add_child(btn_sfx)

	var bgm_on := bool(_save.get("bgm_enabled", true))
	var btn_bgm := Button.new()
	btn_bgm.text = _t("Musik Latar (BGM): Aktif" if bgm_on else "Musik Latar (BGM): Mati", "Background Music: On" if bgm_on else "Background Music: Off")
	btn_bgm.icon = Portraits.get_ui_icon("app_chat")
	btn_bgm.expand_icon = true
	btn_bgm.add_theme_constant_override("icon_max_width", UiScale.ICON_MD)
	btn_bgm.pressed.connect(func():
		_play_sfx(_wav_click)
		_save["bgm_enabled"] = not bgm_on
		SaveStore.save_to_slot(_save, _active_slot)
		_sync_ambient_audio()
		_open_settings_modal()
	)
	_modal_list.add_child(btn_bgm)

	var q_cur := String(_save.get("gfx_quality", "high"))
	var btn_gfx := Button.new()
	btn_gfx.text = _t("Grafis: Ringan (HP)" if q_cur == "low" else "Grafis: Tinggi (Bayangan)", "Graphics: Low (Mobile)" if q_cur == "low" else "Graphics: High (Shadows)")
	btn_gfx.pressed.connect(func():
		_play_sfx(_wav_click)
		var nxt_q := "low" if q_cur == "high" else "high"
		_save["gfx_quality"] = nxt_q
		SaveStore.save_to_slot(_save, _active_slot)
		Settings.apply_graphics_quality(sun_light, world_env.environment if world_env != null else null, nxt_q)
		_open_settings_modal()
	)
	_modal_list.add_child(btn_gfx)

	var w_on := bool(_save.get("weather_fx", true))
	var btn_wfx := Button.new()
	btn_wfx.text = _t("Cuaca Hujan: Aktif" if w_on else "Cuaca Hujan: Cerah Saja", "Rain Weather: On" if w_on else "Rain Weather: Always Clear")
	btn_wfx.pressed.connect(func():
		_save["weather_fx"] = not w_on
		SaveStore.save_to_slot(_save, _active_slot)
		_refresh_atmosphere()
		_refresh_hud()
		_open_settings_modal()
	)
	_modal_list.add_child(btn_wfx)

	_add_modal_section(_t("KONTROL", "CONTROLS"))
	var controls_help := Label.new()
	controls_help.autowrap_mode = TextServer.AUTOWRAP_WORD_SMART
	controls_help.size_flags_horizontal = Control.SIZE_EXPAND_FILL
	controls_help.add_theme_font_size_override("font_size", UiScale.TYPE_BODY)
	controls_help.add_theme_color_override("font_color", Color(0.361, 0.263, 0.188))
	controls_help.text = _t(
		"Papan ketik: WASD / panah · E / Spasi: aksi · Q: gerakan · Esc: kembali\nSentuh: joystick & ketuk\nGamepad: stik kiri / D-pad · A: aksi & konfirmasi · B: kembali · Y: gerakan",
		"Keyboard: WASD / arrows · E / Space: act · Q: emotes · Esc: back\nTouch: joystick & tap\nGamepad: left stick / D-pad · A: act & confirm · B: back · Y: emotes"
	)
	_modal_list.add_child(controls_help)

	var btn_rst := Button.new()
	btn_rst.set_meta("skip_auto_style", true)
	btn_rst.text = _t("Mulai Ulang Karier (Reset Save)", "Reset Career Save")
	btn_rst.disabled = _in_shift
	_style_btn(btn_rst, Color(0.76, 0.24, 0.20), Color(0.64, 0.18, 0.15), Color(1.0, 1.0, 1.0))
	btn_rst.pressed.connect(func():
		if _in_shift:
			return
		if not _reset_confirm:
			_reset_confirm = true
			btn_rst.text = _t("Ketuk Sekali Lagi untuk KONFIRMASI RESET", "Tap Again to CONFIRM RESET")
			return
		_save = Progression.create_player_save()
		_muted = bool(_save.get("muted", false))
		_shift = {}
		_call_state = {}
		_active_chore_id = ""
		_shift_elapsed_s = 0.0
		_in_shift = false
		SaveStore.save_to_slot(_save, _active_slot)
		Settings.apply_graphics_quality(sun_light, world_env.environment if world_env != null else null, String(_save.get("gfx_quality", "high")))
		_apply_ui_scale()
		_modal_backdrop.visible = false
		_enter_home_mode()
		_sync_player_outfit()
		_open_onboarding()
		_refresh_hud()
	)
	_modal_list.add_child(btn_rst)
	for ch in _modal_list.get_children():
		if ch is Button:
			var sb := ch as Button
			if sb.icon != null:
				sb.alignment = HORIZONTAL_ALIGNMENT_LEFT
				sb.add_theme_constant_override("h_separation", UiScale.SPACE_3)
	_show_modal()

func _open_privacy_center_modal() -> void:
	if _is_sleeping:
		return
	_title_was_active_before_modal = (_title_wrap != null and _title_wrap.visible)
	if _title_wrap != null:
		_title_wrap.visible = false
	_clear_modal()
	_modal_title.text = _t("Pusat Privasi & Data", "Privacy & Data Center")
	var intro := Label.new()
	intro.autowrap_mode = TextServer.AUTOWRAP_WORD_SMART
	intro.text = _t(
		"Ringkasan ini menjelaskan cara kerja build saat ini. Data tidak dikirim ke layanan daring kecuali kamu memilih masuk dan memakai fitur daring.",
		"This summary explains how the current build works. Data is not sent to an online service unless you choose to sign in and use online features."
	)
	intro.add_theme_font_size_override("font_size", UiScale.TYPE_BODY)
	intro.add_theme_color_override("font_color", Color(0.361, 0.263, 0.188))
	_modal_list.add_child(intro)
	for raw_section in PrivacyCenter.SECTIONS:
		var section: Dictionary = raw_section
		var card := PanelContainer.new()
		card.add_theme_stylebox_override("panel", _make_box(Color(1.0, 1.0, 1.0), Color(0.898, 0.831, 0.745), UiScale.RADIUS_MD, UiScale.SPACE_3, UiScale.SPACE_2))
		var v := VBoxContainer.new()
		v.add_theme_constant_override("separation", UiScale.SPACE_1)
		var title_lbl := Label.new()
		title_lbl.text = String(section.get("title_en" if _loc() == "en" else "title_id", ""))
		title_lbl.add_theme_font_size_override("font_size", UiScale.TYPE_BODY)
		title_lbl.add_theme_color_override("font_color", Color(0.129, 0.431, 0.263))
		v.add_child(title_lbl)
		var body_lbl := Label.new()
		body_lbl.autowrap_mode = TextServer.AUTOWRAP_WORD_SMART
		body_lbl.text = String(section.get("body_en" if _loc() == "en" else "body_id", ""))
		body_lbl.add_theme_font_size_override("font_size", UiScale.TYPE_BODY)
		body_lbl.add_theme_color_override("font_color", Color(0.176, 0.129, 0.094))
		v.add_child(body_lbl)
		card.add_child(v)
		_modal_list.add_child(card)
	_add_modal_section(_t("KENDALI DATA", "DATA CONTROLS"))
	var btn_account := Button.new()
	btn_account.set_meta("skip_auto_style", true)
	btn_account.size_flags_horizontal = Control.SIZE_EXPAND_FILL
	btn_account.text = _t("Buka Akun & Cloud", "Open Account & Cloud")
	_style_btn(btn_account, Color(0.129, 0.431, 0.263), Color(0.10, 0.35, 0.20), Color(1.0, 1.0, 1.0))
	btn_account.pressed.connect(_open_live_ops_modal)
	_modal_list.add_child(btn_account)
	var btn_back := Button.new()
	btn_back.set_meta("skip_auto_style", true)
	btn_back.size_flags_horizontal = Control.SIZE_EXPAND_FILL
	btn_back.text = _t("Kembali ke Menu", "Back to Menu")
	_style_btn(btn_back, Color(0.961, 0.910, 0.827), Color(0.84, 0.72, 0.56), Color(0.361, 0.263, 0.188))
	btn_back.pressed.connect(_open_settings_modal)
	_modal_list.add_child(btn_back)
	_show_modal()

func _open_live_ops_modal() -> void:
	if _is_sleeping or _live_ops == null:
		return
	_clear_modal()
	_live_msg_label = null
	_live_url_edit = null
	_live_email_edit = null
	_live_name_edit = null
	_live_password_edit = null
	_live_delete_password = null
	_modal_title.text = _t("Akun & Simpanan Daring ART", "ART Account & Online Save")
	_live_msg_label = Label.new()
	_live_msg_label.visible = false
	_live_msg_label.autowrap_mode = TextServer.AUTOWRAP_WORD_SMART
	_live_msg_label.add_theme_font_size_override("font_size", UiScale.TYPE_BODY)
	_live_msg_label.add_theme_color_override("font_color", Color(0.129, 0.431, 0.263))
	_modal_list.add_child(_live_msg_label)
	if _live_ops.is_authenticated():
		_build_live_account_signed_in()
	else:
		_build_live_account_signed_out()
	_show_modal()

func _live_field_label(text: String) -> Label:
	var lbl := Label.new()
	lbl.text = text
	lbl.autowrap_mode = TextServer.AUTOWRAP_WORD_SMART
	lbl.add_theme_font_size_override("font_size", UiScale.TYPE_BODY)
	lbl.add_theme_color_override("font_color", Color(0.541, 0.322, 0.118))
	return lbl

func _live_make_input(placeholder: String, value: String = "", secret: bool = false, max_length: int = 128) -> LineEdit:
	var edit := LineEdit.new()
	edit.placeholder_text = placeholder
	edit.text = value
	edit.secret = secret
	edit.max_length = max_length
	edit.custom_minimum_size = Vector2(0, UiScale.BUTTON_SM)
	edit.size_flags_horizontal = Control.SIZE_EXPAND_FILL
	edit.add_theme_font_size_override("font_size", UiScale.TYPE_BODY)
	edit.add_theme_color_override("font_color", Color(0.176, 0.129, 0.094))
	edit.add_theme_color_override("font_placeholder_color", Color(0.47, 0.39, 0.32))
	edit.add_theme_stylebox_override("normal", _make_box(Color(1.0, 1.0, 1.0), Color(0.776, 0.612, 0.427, 0.92), UiScale.RADIUS_MD, UiScale.SPACE_4, UiScale.SPACE_2))
	edit.add_theme_stylebox_override("focus", _make_box(Color(1.0, 1.0, 1.0), Color(0.176, 0.478, 0.325), UiScale.RADIUS_MD, UiScale.SPACE_4, UiScale.SPACE_2))
	return edit

func _build_live_account_signed_out() -> void:
	var intro := Label.new()
	intro.autowrap_mode = TextServer.AUTOWRAP_WORD_SMART
	intro.text = _t("Akun bersifat opsional. Kamu tetap bisa bermain dan menyimpan progres secara lokal tanpa masuk. Masuk untuk menyimpan progres di layanan daring, bergabung di papan peringkat, dan mengelola izin analitik.", "An account is optional. You can keep playing and saving locally without signing in. Sign in to keep progress in the online service, join the leaderboard and manage analytics consent.")
	intro.add_theme_font_size_override("font_size", UiScale.TYPE_BODY)
	intro.add_theme_color_override("font_color", Color(0.361, 0.263, 0.188))
	_modal_list.add_child(intro)

	_add_modal_section(_t("MASUK ATAU DAFTAR", "SIGN IN OR REGISTER"))
	_modal_list.add_child(_live_field_label(_t("Alamat layanan", "Service address")))
	_live_url_edit = _live_make_input(_t("https://layanan-art.example", "https://art-service.example"), _live_ops.base_url, false, 256)
	_modal_list.add_child(_live_url_edit)
	_modal_list.add_child(_live_field_label(_t("Email", "Email")))
	_live_email_edit = _live_make_input(_t("nama@contoh.id", "name@example.com"), "", false, 254)
	_modal_list.add_child(_live_email_edit)
	_modal_list.add_child(_live_field_label(_t("Nama panggilan (untuk pendaftaran)", "Display name (for registration)")))
	_live_name_edit = _live_make_input(_t("Mbak Sari", "Mbak Sari"), String(_save.get("player_name", "Mbak Sari")), false, 32)
	_modal_list.add_child(_live_name_edit)
	_modal_list.add_child(_live_field_label(_t("Kata sandi (minimal 8 karakter)", "Password (at least 8 characters)")))
	_live_password_edit = _live_make_input(_t("Kata sandi", "Password"), "", true, 128)
	_modal_list.add_child(_live_password_edit)

	var action_row := HBoxContainer.new()
	action_row.add_theme_constant_override("separation", UiScale.SPACE_2)
	var login_btn := Button.new()
	login_btn.set_meta("skip_auto_style", true)
	login_btn.size_flags_horizontal = Control.SIZE_EXPAND_FILL
	login_btn.custom_minimum_size = Vector2(0, UiScale.BUTTON_SM)
	login_btn.text = _t("Masuk", "Sign In")
	_style_btn(login_btn, Color(0.129, 0.431, 0.263), Color(0.10, 0.35, 0.20), Color(1.0, 1.0, 1.0))
	login_btn.pressed.connect(_live_login_requested)
	action_row.add_child(login_btn)
	var register_btn := Button.new()
	register_btn.set_meta("skip_auto_style", true)
	register_btn.size_flags_horizontal = Control.SIZE_EXPAND_FILL
	register_btn.custom_minimum_size = Vector2(0, UiScale.BUTTON_SM)
	register_btn.text = _t("Daftar Akun Baru", "Create New Account")
	_style_btn(register_btn, Color(1.0, 1.0, 1.0), Color(0.84, 0.74, 0.62), Color(0.176, 0.129, 0.094))
	register_btn.pressed.connect(_live_register_requested)
	action_row.add_child(register_btn)
	_modal_list.add_child(action_row)

	var note := Label.new()
	note.autowrap_mode = TextServer.AUTOWRAP_WORD_SMART
	note.text = _t("Saat mendaftar, data akun dikirim ke alamat layanan di atas. Progres lokal tidak diunggah otomatis. Gunakan alamat HTTPS untuk layanan produksi.", "When registering, account data is sent to the service address above. Local progress is not uploaded automatically. Use an HTTPS address for a production service.")
	note.add_theme_font_size_override("font_size", UiScale.TYPE_CAPTION)
	note.add_theme_color_override("font_color", Color(0.431, 0.337, 0.255))
	_modal_list.add_child(note)

func _build_live_account_signed_in() -> void:
	var info_card := PanelContainer.new()
	info_card.add_theme_stylebox_override("panel", _make_box(Color(1.0, 1.0, 1.0), Color(0.898, 0.831, 0.745), UiScale.RADIUS_MD, UiScale.SPACE_4, UiScale.SPACE_3))
	var iv := VBoxContainer.new()
	iv.add_theme_constant_override("separation", UiScale.SPACE_1)
	var who := Label.new()
	who.autowrap_mode = TextServer.AUTOWRAP_WORD_SMART
	who.text = _t("Masuk sebagai %s" % String(_live_ops.user.get("display_name", "")), "Signed in as %s" % String(_live_ops.user.get("display_name", "")))
	who.add_theme_font_size_override("font_size", UiScale.TYPE_LABEL)
	who.add_theme_color_override("font_color", Color(0.129, 0.431, 0.263))
	iv.add_child(who)
	var email_lbl := Label.new()
	email_lbl.autowrap_mode = TextServer.AUTOWRAP_WORD_SMART
	email_lbl.text = "%s: %s" % [_t("Email", "Email"), String(_live_ops.user.get("email", ""))]
	email_lbl.add_theme_font_size_override("font_size", UiScale.TYPE_BODY)
	email_lbl.add_theme_color_override("font_color", Color(0.361, 0.263, 0.188))
	iv.add_child(email_lbl)
	var server_lbl := Label.new()
	server_lbl.autowrap_mode = TextServer.AUTOWRAP_WORD_SMART
	server_lbl.text = "%s: %s" % [_t("Layanan", "Service"), _live_ops.base_url]
	server_lbl.add_theme_font_size_override("font_size", UiScale.TYPE_CAPTION)
	server_lbl.add_theme_color_override("font_color", Color(0.431, 0.337, 0.255))
	iv.add_child(server_lbl)
	var consent_on := bool(_live_ops.user.get("analytics_consent", false))
	var meta_lbl := Label.new()
	meta_lbl.autowrap_mode = TextServer.AUTOWRAP_WORD_SMART
	meta_lbl.text = _t("Izin analitik: %s · Revisi daring terakhir: %d" % [_t("Aktif", "On") if consent_on else _t("Nonaktif", "Off"), _live_ops.last_revision], "Analytics consent: %s · Last known online revision: %d" % [_t("Aktif", "On") if consent_on else _t("Nonaktif", "Off"), _live_ops.last_revision])
	meta_lbl.add_theme_font_size_override("font_size", UiScale.TYPE_CAPTION)
	meta_lbl.add_theme_color_override("font_color", Color(0.541, 0.322, 0.118))
	iv.add_child(meta_lbl)
	if _live_ops.remote_config_loaded:
		var cfg_lbl := Label.new()
		cfg_lbl.autowrap_mode = TextServer.AUTOWRAP_WORD_SMART
		cfg_lbl.text = _t(
			"Info layanan: papan peringkat hingga %d · hadiah iklan %d/hari" % [_live_ops.leaderboard_max_entries(), int((_live_ops.remote_config.get("ads", {}) as Dictionary).get("rewarded_energy_daily", 0))],
			"Service info: leaderboard up to %d · rewarded ads %d/day" % [_live_ops.leaderboard_max_entries(), int((_live_ops.remote_config.get("ads", {}) as Dictionary).get("rewarded_energy_daily", 0))]
		)
		cfg_lbl.add_theme_font_size_override("font_size", UiScale.TYPE_CAPTION)
		cfg_lbl.add_theme_color_override("font_color", Color(0.431, 0.337, 0.255))
		iv.add_child(cfg_lbl)
		var promo := _live_ops.promo_banner()
		if not promo.is_empty():
			var promo_lbl := Label.new()
			promo_lbl.autowrap_mode = TextServer.AUTOWRAP_WORD_SMART
			promo_lbl.text = promo
			promo_lbl.add_theme_font_size_override("font_size", UiScale.TYPE_CAPTION)
			promo_lbl.add_theme_color_override("font_color", Color(0.541, 0.322, 0.118))
			iv.add_child(promo_lbl)
	info_card.add_child(iv)
	_modal_list.add_child(info_card)

	_add_modal_section(_t("SIMPANAN DARING", "ONLINE SAVE"))
	var cloud_row := HBoxContainer.new()
	cloud_row.add_theme_constant_override("separation", UiScale.SPACE_2)
	var upload_btn := Button.new()
	upload_btn.set_meta("skip_auto_style", true)
	upload_btn.size_flags_horizontal = Control.SIZE_EXPAND_FILL
	upload_btn.custom_minimum_size = Vector2(0, UiScale.BUTTON_SM)
	upload_btn.text = _t("Unggah Simpanan", "Upload Save")
	_style_btn(upload_btn, Color(0.129, 0.431, 0.263), Color(0.10, 0.35, 0.20), Color(1.0, 1.0, 1.0))
	upload_btn.disabled = _in_shift
	upload_btn.pressed.connect(_live_upload_requested)
	cloud_row.add_child(upload_btn)
	var download_btn := Button.new()
	download_btn.set_meta("skip_auto_style", true)
	download_btn.size_flags_horizontal = Control.SIZE_EXPAND_FILL
	download_btn.custom_minimum_size = Vector2(0, UiScale.BUTTON_SM)
	download_btn.text = _t("Unduh Simpanan", "Download Save")
	_style_btn(download_btn, Color(0.937, 0.890, 0.824), Color(0.84, 0.74, 0.62), Color(0.176, 0.129, 0.094))
	download_btn.disabled = _in_shift
	download_btn.pressed.connect(_live_download_requested)
	cloud_row.add_child(download_btn)
	_modal_list.add_child(cloud_row)
	var shift_note := Label.new()
	shift_note.autowrap_mode = TextServer.AUTOWRAP_WORD_SMART
	shift_note.text = _t("Progres daring selalu diminta persetujuan sebelum menimpa simpanan lokal atau daring.", "Online progress always asks for confirmation before replacing a local or online save.")
	shift_note.add_theme_font_size_override("font_size", UiScale.TYPE_CAPTION)
	shift_note.add_theme_color_override("font_color", Color(0.431, 0.337, 0.255))
	_modal_list.add_child(shift_note)
	var refresh_cfg_btn := Button.new()
	refresh_cfg_btn.set_meta("skip_auto_style", true)
	refresh_cfg_btn.size_flags_horizontal = Control.SIZE_EXPAND_FILL
	refresh_cfg_btn.text = _t("Muat Info Layanan", "Load Service Info")
	_style_btn(refresh_cfg_btn, Color(1.0, 1.0, 1.0), Color(0.84, 0.74, 0.62), Color(0.176, 0.129, 0.094))
	refresh_cfg_btn.pressed.connect(_live_refresh_config_requested)
	_modal_list.add_child(refresh_cfg_btn)

	_add_modal_section(_t("PRIVASI & AKUN", "PRIVACY & ACCOUNT"))
	var export_btn := Button.new()
	export_btn.set_meta("skip_auto_style", true)
	export_btn.size_flags_horizontal = Control.SIZE_EXPAND_FILL
	export_btn.text = _t("Ekspor Data Akun", "Export Account Data")
	_style_btn(export_btn, Color(0.937, 0.890, 0.824), Color(0.84, 0.74, 0.62), Color(0.176, 0.129, 0.094))
	export_btn.pressed.connect(_live_export_requested)
	_modal_list.add_child(export_btn)
	var flush_btn := Button.new()
	flush_btn.set_meta("skip_auto_style", true)
	flush_btn.size_flags_horizontal = Control.SIZE_EXPAND_FILL
	flush_btn.text = _t("Kirim Analitik (%d)" % _live_ops.analytics_queue_size(), "Send Analytics (%d)" % _live_ops.analytics_queue_size())
	flush_btn.disabled = not _live_ops.analytics_enabled() or _live_ops.analytics_queue_size() == 0
	_style_btn(flush_btn, Color(0.937, 0.890, 0.824), Color(0.84, 0.74, 0.62), Color(0.176, 0.129, 0.094))
	flush_btn.pressed.connect(_live_flush_requested)
	_modal_list.add_child(flush_btn)
	var consent_btn := Button.new()
	consent_btn.set_meta("skip_auto_style", true)
	consent_btn.size_flags_horizontal = Control.SIZE_EXPAND_FILL
	consent_btn.text = _t("Matikan Izin Analitik" if consent_on else "Aktifkan Izin Analitik", "Turn Analytics Consent Off" if consent_on else "Turn Analytics Consent On")
	_style_btn(consent_btn, Color(1.0, 1.0, 1.0), Color(0.84, 0.74, 0.62), Color(0.176, 0.129, 0.094))
	consent_btn.pressed.connect(_live_toggle_consent_requested)
	_modal_list.add_child(consent_btn)
	var logout_btn := Button.new()
	logout_btn.set_meta("skip_auto_style", true)
	logout_btn.size_flags_horizontal = Control.SIZE_EXPAND_FILL
	logout_btn.text = _t("Keluar dari Akun", "Sign Out")
	_style_btn(logout_btn, Color(1.0, 1.0, 1.0), Color(0.84, 0.74, 0.62), Color(0.176, 0.129, 0.094))
	logout_btn.pressed.connect(_live_logout_requested)
	_modal_list.add_child(logout_btn)

	_add_modal_section(_t("ZONA BERBAHAYA", "DANGER ZONE"))
	var danger_note := Label.new()
	danger_note.autowrap_mode = TextServer.AUTOWRAP_WORD_SMART
	danger_note.text = _t("Menghapus akun daring akan menghapus simpanan daring, data analitik akun, dan data pembelian dari layanan. Simpanan lokal di perangkat ini tetap ada.", "Deleting the online account removes the online save, account analytics and purchase records from the service. The local save on this device remains.")
	danger_note.add_theme_font_size_override("font_size", UiScale.TYPE_CAPTION)
	danger_note.add_theme_color_override("font_color", Color(0.431, 0.337, 0.255))
	_modal_list.add_child(danger_note)
	_live_delete_password = _live_make_input(_t("Kata sandi akun", "Account password"), "", true, 128)
	_modal_list.add_child(_live_delete_password)
	var delete_btn := Button.new()
	delete_btn.set_meta("skip_auto_style", true)
	delete_btn.size_flags_horizontal = Control.SIZE_EXPAND_FILL
	delete_btn.text = _t("Hapus Akun Daring", "Delete Online Account")
	_style_btn(delete_btn, Color(0.76, 0.24, 0.20), Color(0.64, 0.18, 0.15), Color(1.0, 1.0, 1.0))
	delete_btn.disabled = _in_shift
	delete_btn.pressed.connect(_live_delete_requested)
	_modal_list.add_child(delete_btn)

func _live_error_text(res: Dictionary) -> String:
	match String(res.get("error", "")):
		"invalid_email":
			return _t("Alamat email belum benar.", "That email address is not valid.")
		"invalid_password":
			return _t("Kata sandi harus 8 sampai 128 karakter.", "Password must be 8 to 128 characters.")
		"invalid_display_name":
			return _t("Nama panggilan harus 1 sampai 32 karakter.", "Display name must be 1 to 32 characters.")
		"email_in_use":
			return _t("Email itu sudah terdaftar. Silakan masuk.", "That email is already registered. Try signing in.")
		"invalid_credentials":
			return _t("Email atau kata sandi tidak cocok.", "The email or password does not match.")
		"not_signed_in":
			return _t("Belum masuk akun.", "You are not signed in.")
		"unauthorized":
			return _t("Sesi sudah berakhir. Silakan masuk lagi.", "Your session ended. Please sign in again.")
		"network":
			return _t("Layanan tidak dapat dihubungi. Periksa alamat layanan atau koneksi.", "The service cannot be reached. Check the service address or connection.")
		"busy":
			return _t("Permintaan sebelumnya masih berjalan.", "A previous request is still in progress.")
		"conflict":
			return _t("Simpanan daring berubah di perangkat lain. Coba unggah atau unduh lagi.", "The online save changed elsewhere. Try uploading or downloading again.")
		"invalid_server_url":
			return _t("Alamat layanan harus diawali http:// atau https://.", "The service address must start with http:// or https://.")
		"consent_required":
			return _t("Izin analitik belum aktif.", "Analytics consent is not enabled.")
		"invalid_payload":
			return _t("Simpanan tidak dapat dibaca oleh layanan.", "The service could not read the save.")
		"rate_limited":
			return _t("Terlalu banyak permintaan. Tunggu sebentar lalu coba lagi.", "Too many requests. Wait a moment and try again.")
		_:
			return _t("Permintaan belum berhasil.", "The request did not succeed.")

func _set_live_status(text: String, is_error: bool = false) -> void:
	if not is_instance_valid(_live_msg_label):
		return
	_live_msg_label.visible = not text.is_empty()
	_live_msg_label.text = text
	_live_msg_label.add_theme_color_override("font_color", Color(0.690, 0.243, 0.165) if is_error else Color(0.129, 0.431, 0.263))

func _open_confirm_action_modal(title_text: String, body_text: String, confirm_text: String, on_confirm: Callable, danger: bool = false) -> void:
	_clear_modal()
	_modal_title.text = title_text
	var card := PanelContainer.new()
	card.add_theme_stylebox_override("panel", _make_box(Color(1.0, 1.0, 1.0), Color(0.898, 0.831, 0.745), UiScale.RADIUS_MD, UiScale.SPACE_4, UiScale.SPACE_3))
	var body := Label.new()
	body.autowrap_mode = TextServer.AUTOWRAP_WORD_SMART
	body.text = body_text
	body.add_theme_font_size_override("font_size", UiScale.TYPE_BODY)
	body.add_theme_color_override("font_color", Color(0.176, 0.129, 0.094))
	card.add_child(body)
	_modal_list.add_child(card)
	var row := HBoxContainer.new()
	row.add_theme_constant_override("separation", UiScale.SPACE_2)
	var cancel_btn := Button.new()
	cancel_btn.set_meta("skip_auto_style", true)
	cancel_btn.size_flags_horizontal = Control.SIZE_EXPAND_FILL
	cancel_btn.text = _t("Batal", "Cancel")
	_style_btn(cancel_btn, Color(0.937, 0.890, 0.824), Color(0.84, 0.74, 0.62), Color(0.176, 0.129, 0.094))
	cancel_btn.pressed.connect(func():
		_modal_backdrop.visible = false
	)
	row.add_child(cancel_btn)
	var confirm_btn := Button.new()
	confirm_btn.set_meta("skip_auto_style", true)
	confirm_btn.size_flags_horizontal = Control.SIZE_EXPAND_FILL
	confirm_btn.text = confirm_text
	if danger:
		_style_btn(confirm_btn, Color(0.76, 0.24, 0.20), Color(0.64, 0.18, 0.15), Color(1.0, 1.0, 1.0))
	else:
		_style_btn(confirm_btn, Color(0.176, 0.478, 0.325), Color(0.145, 0.396, 0.271), Color(1.0, 1.0, 1.0))
	confirm_btn.pressed.connect(func():
		_modal_backdrop.visible = false
		if on_confirm.is_valid():
			on_confirm.call()
	)
	row.add_child(confirm_btn)
	_modal_list.add_child(row)
	_show_modal()
	if _btn_modal_close != null:
		_btn_modal_close.visible = false
	call_deferred("_defer_grab_focus", confirm_btn)

func _live_track(event_name: String, properties: Dictionary = {}) -> void:
	if _live_ops == null:
		return
	if not _live_ops.queue_analytics_event(event_name, properties):
		return
	if _live_ops.analytics_flush_due() and not _live_flush_busy:
		_live_flush_analytics_async()

func _live_flush_analytics_async() -> void:
	if _live_ops == null or _live_flush_busy:
		return
	_live_flush_busy = true
	await _live_ops.flush_analytics()
	_live_flush_busy = false

func _live_flush_requested() -> void:
	if _live_ops == null or not _live_ops.is_authenticated():
		return
	_set_live_status(_t("Mengirim antrean analitik...", "Sending queued analytics..."))
	var res: Dictionary = await _live_ops.flush_analytics()
	_open_live_ops_modal()
	if bool(res.get("ok", false)):
		var accepted := int((res.get("data", {}) as Dictionary).get("accepted", 0))
		_set_live_status(_t("%d peristiwa analitik terkirim." % accepted, "%d analytics events sent." % accepted))
	else:
		_set_live_status(_live_error_text(res), true)

func _live_refresh_config_requested() -> void:
	if _live_ops == null:
		return
	_set_live_status(_t("Memuat info layanan...", "Loading service info..."))
	var res: Dictionary = await _live_ops.fetch_config()
	if bool(res.get("ok", false)):
		_open_live_ops_modal()
		_set_live_status(_t("Info layanan diperbarui.", "Service info updated."))
	else:
		_set_live_status(_live_error_text(res), true)

func _live_load_leaderboard_requested() -> void:
	if _live_ops == null or not _live_ops.is_authenticated():
		return
	if _live_ops.service_in_maintenance():
		_show_toast(_t("Layanan sedang dalam pemeliharaan. Coba lagi nanti.", "The service is under maintenance. Try again later."))
		return
	_show_toast(_t("Memuat peringkat daring...", "Loading the online leaderboard..."))
	await _live_ops.fetch_config()
	var res: Dictionary = await _live_ops.fetch_leaderboard()
	if bool(res.get("ok", false)):
		var count := int((res.get("data", {}) as Dictionary).get("entries", []).size())
		if _phone_os_wrap != null and _phone_os_wrap.visible and _phone_os_app == "leaderboard":
			_render_phone_app()
		_show_toast(_t("Peringkat daring dimuat: %d ART." % count, "Online leaderboard loaded: %d ART." % count))
	else:
		_show_toast(_live_error_text(res))

func _live_login_requested() -> void:
	if _live_ops == null or _live_url_edit == null or _live_email_edit == null or _live_password_edit == null:
		return
	var url := _live_url_edit.text.strip_edges()
	var email := _live_email_edit.text.strip_edges().to_lower()
	var password := _live_password_edit.text
	if url.is_empty() or email.is_empty() or password.is_empty():
		_set_live_status(_t("Isi alamat layanan, email, dan kata sandi.", "Enter a service address, email and password."), true)
		return
	_live_ops.configure(url)
	_set_live_status(_t("Menghubungi layanan...", "Contacting the service..."))
	var res: Dictionary = await _live_ops.login(email, password)
	if bool(res.get("ok", false)):
		_open_live_ops_modal()
		_set_live_status(_t("Berhasil masuk. Simpanan lokal belum diunggah.", "Signed in. Your local save has not been uploaded yet."))
	else:
		_set_live_status(_live_error_text(res), true)

func _live_register_requested() -> void:
	if _live_ops == null or _live_url_edit == null or _live_email_edit == null or _live_name_edit == null or _live_password_edit == null:
		return
	var url := _live_url_edit.text.strip_edges()
	var email := _live_email_edit.text.strip_edges().to_lower()
	var display_name := _live_name_edit.text.strip_edges()
	var password := _live_password_edit.text
	if url.is_empty() or email.is_empty() or display_name.is_empty() or password.is_empty():
		_set_live_status(_t("Isi semua kolom pendaftaran.", "Fill in every registration field."), true)
		return
	_live_ops.configure(url)
	_set_live_status(_t("Membuat akun...", "Creating the account..."))
	var res: Dictionary = await _live_ops.register(email, display_name, password)
	if bool(res.get("ok", false)):
		_open_live_ops_modal()
		_set_live_status(_t("Akun dibuat dan kamu sudah masuk.", "Account created and you are now signed in."))
	else:
		_set_live_status(_live_error_text(res), true)

func _live_logout_requested() -> void:
	if _live_ops == null:
		return
	_set_live_status(_t("Keluar dari akun...", "Signing out..."))
	var res: Dictionary = await _live_ops.logout()
	_open_live_ops_modal()
	if bool(res.get("ok", false)):
		_set_live_status(_t("Sesi berakhir dan token di perangkat ini sudah dihapus.", "Session ended and the token on this device has been removed."))
	else:
		_set_live_status(_t("Sesi lokal dihapus. Server belum mengonfirmasi karena tidak dapat dihubungi.", "Local session removed. The server could not be reached to confirm."), true)

func _live_toggle_consent_requested() -> void:
	if _live_ops == null or not _live_ops.is_authenticated() or _in_shift:
		return
	var next_consent := not bool(_live_ops.user.get("analytics_consent", false))
	_set_live_status(_t("Menyimpan izin analitik...", "Saving analytics consent..."))
	var res: Dictionary = await _live_ops.set_analytics_consent(next_consent)
	if bool(res.get("ok", false)):
		_open_live_ops_modal()
		_set_live_status(_t("Izin analitik disimpan.", "Analytics consent saved."))
	else:
		_set_live_status(_live_error_text(res), true)

func _live_export_requested() -> void:
	if _live_ops == null or not _live_ops.is_authenticated():
		return
	_set_live_status(_t("Menyiapkan ekspor data akun...", "Preparing the account data export..."))
	var res: Dictionary = await _live_ops.export_account()
	if not bool(res.get("ok", false)):
		_set_live_status(_live_error_text(res), true)
		return
	var export_file := FileAccess.open("user://akun_art_export.json", FileAccess.WRITE)
	if export_file == null:
		_set_live_status(_t("Berkas ekspor tidak dapat dibuat di perangkat ini.", "The export file could not be created on this device."), true)
		return
	export_file.store_string(JSON.stringify(res.get("data", {}), "  "))
	export_file.close()
	_set_live_status(_t("Data akun diekspor ke berkas akun_art_export.json di folder simpan game.", "Account data exported to akun_art_export.json in the game's save folder."))

func _live_upload_requested() -> void:
	if _live_ops == null or not _live_ops.is_authenticated() or _in_shift:
		return
	_set_live_status(_t("Memeriksa simpanan daring...", "Checking the online save..."))
	var res: Dictionary = await _live_ops.fetch_save()
	if not bool(res.get("ok", false)):
		_set_live_status(_live_error_text(res), true)
		return
	var data: Dictionary = res.get("data", {})
	var local_payload := SaveStore.serialize(_save)
	if bool(data.get("exists", false)):
		var server_payload := String(data.get("payload", ""))
		if server_payload == local_payload:
			_set_live_status(_t("Simpanan daring sudah sama dengan progres perangkat ini.", "The online save already matches this device's progress."))
			return
		var server_rev := int(data.get("revision", 0))
		var server_when := String(data.get("updated_at", ""))
		var body := _t(
			"Simpanan daring revisi %d (diperbarui %s) akan diganti dengan progres perangkat ini. Simpanan daring lama tidak bisa dipulihkan." % [server_rev, server_when],
			"Online save revision %d (updated %s) will be replaced with this device's progress. The old online save cannot be recovered." % [server_rev, server_when]
		)
		_open_confirm_action_modal(_t("Timpa Simpanan Daring?", "Overwrite Online Save?"), body, _t("Timpa Simpanan", "Overwrite Save"), func(): _live_upload_confirmed(local_payload, server_rev))
	else:
		await _live_upload_confirmed(local_payload, 0)

func _live_upload_confirmed(payload: String, revision: int) -> void:
	if _live_ops == null:
		return
	var res: Dictionary = await _live_ops.upload_save(payload, revision, Time.get_datetime_string_from_system(true))
	_open_live_ops_modal()
	if bool(res.get("ok", false)):
		var new_revision := int((res.get("data", {}) as Dictionary).get("revision", 0))
		_live_track("save_uploaded", {"revision": new_revision})
		_set_live_status(_t("Simpanan daring diperbarui ke revisi %d." % new_revision, "Online save updated to revision %d." % new_revision))
	else:
		_set_live_status(_live_error_text(res), true)

func _live_download_requested() -> void:
	if _live_ops == null or not _live_ops.is_authenticated() or _in_shift:
		return
	_set_live_status(_t("Memeriksa simpanan daring...", "Checking the online save..."))
	var res: Dictionary = await _live_ops.fetch_save()
	if not bool(res.get("ok", false)):
		_set_live_status(_live_error_text(res), true)
		return
	var data: Dictionary = res.get("data", {})
	if not bool(data.get("exists", false)):
		_set_live_status(_t("Belum ada simpanan daring untuk akun ini.", "There is no online save for this account yet."))
		return
	var payload := String(data.get("payload", ""))
	if payload == SaveStore.serialize(_save):
		_set_live_status(_t("Simpanan daring sudah sama dengan progres perangkat ini.", "The online save already matches this device's progress."))
		return
	var server_rev := int(data.get("revision", 0))
	var server_when := String(data.get("updated_at", ""))
	var body := _t(
		"Simpanan daring revisi %d (diperbarui %s) akan menggantikan progres di perangkat ini. Progres lokal saat ini tidak otomatis dicadangkan." % [server_rev, server_when],
		"Online save revision %d (updated %s) will replace the progress on this device. The current local progress is not backed up automatically." % [server_rev, server_when]
	)
	_open_confirm_action_modal(_t("Unduh & Ganti Progres Lokal?", "Download & Replace Local Progress?"), body, _t("Unduh & Ganti", "Download & Replace"), func(): _live_apply_cloud_payload(payload))

func _live_apply_cloud_payload(payload: String) -> void:
	_save = SaveStore.deserialize(payload)
	_muted = bool(_save.get("muted", false))
	SaveStore.save_to_slot(_save, _active_slot)
	_modal_backdrop.visible = false
	_enter_home_mode()
	_sync_player_outfit()
	_refresh_hud()
	_sync_ambient_audio()
	_live_track("save_downloaded", {"revision": _live_ops.last_revision})
	_show_toast(_t("Simpanan daring berhasil diunduh ke perangkat ini.", "Online save downloaded to this device."))

func _live_delete_requested() -> void:
	if _live_ops == null or not _live_ops.is_authenticated() or _in_shift or _live_delete_password == null:
		return
	var password := _live_delete_password.text
	if password.is_empty():
		_set_live_status(_t("Masukkan kata sandi sebelum menghapus akun.", "Enter your password before deleting the account."), true)
		return
	_open_confirm_action_modal(
		_t("Hapus Akun Daring?", "Delete Online Account?"),
		_t("Simpanan daring, data analitik akun, dan data pembelian di layanan akan dihapus. Simpanan lokal di perangkat ini tetap ada.", "The online save, account analytics and purchase records on the service will be deleted. The local save on this device remains."),
		_t("Hapus Permanen", "Delete Permanently"),
		func(): _live_delete_confirmed(password),
		true
	)

func _live_delete_confirmed(password: String) -> void:
	if _live_ops == null:
		return
	_open_live_ops_modal()
	_set_live_status(_t("Menghapus akun daring...", "Deleting the online account..."))
	var res: Dictionary = await _live_ops.delete_account(password)
	if bool(res.get("ok", false)):
		_open_live_ops_modal()
		_set_live_status(_t("Akun daring dihapus. Simpanan lokal di perangkat ini tetap ada.", "Online account deleted. The local save on this device remains."))
	else:
		_set_live_status(_live_error_text(res), true)

func _make_box(bg: Color, border: Color, radius: int = UiScale.RADIUS_MD, pad_h: int = UiScale.SPACE_3, pad_v: int = UiScale.SPACE_2) -> StyleBoxFlat:
	var sb := StyleBoxFlat.new()
	sb.bg_color = bg
	sb.border_color = border
	sb.set_border_width_all(2)
	sb.set_corner_radius_all(radius)
	sb.content_margin_left = pad_h
	sb.content_margin_right = pad_h
	sb.content_margin_top = pad_v
	sb.content_margin_bottom = pad_v
	return sb

func _style_btn(btn: Button, bg: Color, border: Color, txt: Color = Color(0.98, 0.97, 0.94)) -> void:
	btn.custom_minimum_size.y = maxf(btn.custom_minimum_size.y, float(UiScale.TOUCH_MIN))
	btn.add_theme_stylebox_override("normal", _make_box(bg, border, UiScale.RADIUS_SM, UiScale.SPACE_3, UiScale.SPACE_2))
	btn.add_theme_stylebox_override("hover", _make_box(bg.lightened(0.08), border, UiScale.RADIUS_SM, UiScale.SPACE_3, UiScale.SPACE_2))
	btn.add_theme_stylebox_override("focus", _make_box(bg.lightened(0.06), border.lightened(0.12), UiScale.RADIUS_SM, UiScale.SPACE_3, UiScale.SPACE_2))
	btn.add_theme_stylebox_override("pressed", _make_box(bg.darkened(0.10), border, UiScale.RADIUS_SM, UiScale.SPACE_3, UiScale.SPACE_2))
	var light_surface := bg.get_luminance() > 0.45 or txt.get_luminance() < 0.35
	var dis_bg := Color(0.925, 0.894, 0.847, 0.98) if light_surface else Color(0.14, 0.12, 0.11, 0.92)
	var dis_bdr := Color(0.82, 0.76, 0.68, 0.92) if light_surface else Color(0.42, 0.36, 0.30, 0.80)
	var dis_txt := Color(0.361, 0.263, 0.188) if light_surface else Color(0.84, 0.82, 0.78)
	btn.add_theme_stylebox_override("disabled", _make_box(dis_bg, dis_bdr, UiScale.RADIUS_SM, UiScale.SPACE_3, UiScale.SPACE_2))
	btn.add_theme_color_override("font_color", txt)
	btn.add_theme_color_override("font_hover_color", txt)
	btn.add_theme_color_override("font_focus_color", txt)
	btn.add_theme_color_override("font_pressed_color", txt)
	btn.add_theme_color_override("font_disabled_color", dis_txt)

func _style_bar(bar: ProgressBar, fill_col: Color, bg_col: Color = Color(0.08, 0.08, 0.08, 0.65)) -> void:
	var bg := StyleBoxFlat.new()
	bg.bg_color = bg_col
	bg.set_corner_radius_all(UiScale.RADIUS_PILL)
	var fg := StyleBoxFlat.new()
	fg.bg_color = fill_col
	fg.set_corner_radius_all(UiScale.RADIUS_PILL)
	bar.add_theme_stylebox_override("background", bg)
	bar.add_theme_stylebox_override("fill", fg)

func _shadow_label(lbl: Label, sz: int, col: Color, outline_sz: int = 5) -> void:
	lbl.add_theme_font_size_override("font_size", sz)
	lbl.add_theme_color_override("font_color", col)
	if outline_sz > 0:
		lbl.add_theme_color_override("font_outline_color", Color(0.04, 0.05, 0.08, 0.96))
		lbl.add_theme_constant_override("outline_size", outline_sz)
	else:
		lbl.add_theme_constant_override("outline_size", 0)

func _make_dock_icon_btn(key: String, icon_name: String, badge_col: Color = Color(0.76, 0.14, 0.12)) -> Dictionary:
	var wrap := VBoxContainer.new()
	wrap.alignment = BoxContainer.ALIGNMENT_CENTER
	wrap.add_theme_constant_override("separation", UiScale.SPACE_1)
	var ic_box := Control.new()
	ic_box.custom_minimum_size = Vector2(50, UiScale.BUTTON_SM)
	var btn := Button.new()
	btn.set_anchors_preset(Control.PRESET_FULL_RECT)
	btn.flat = true
	btn.add_theme_stylebox_override("normal", StyleBoxEmpty.new())
	btn.add_theme_stylebox_override("hover", _make_box(Color(0.941, 0.878, 0.784, 0.92), Color(0.776, 0.612, 0.427, 0.85), UiScale.RADIUS_MD, UiScale.SPACE_1, UiScale.SPACE_1))
	btn.add_theme_stylebox_override("pressed", _make_box(Color(0.894, 0.812, 0.702, 0.96), Color(0.680, 0.490, 0.310, 0.95), UiScale.RADIUS_MD, UiScale.SPACE_1, UiScale.SPACE_1))
	var icon_rect := TextureRect.new()
	icon_rect.mouse_filter = Control.MOUSE_FILTER_IGNORE
	icon_rect.set_anchors_preset(Control.PRESET_FULL_RECT)
	icon_rect.offset_left = 2
	icon_rect.offset_right = -2
	icon_rect.offset_top = 0
	icon_rect.offset_bottom = 0
	icon_rect.expand_mode = TextureRect.EXPAND_IGNORE_SIZE
	icon_rect.stretch_mode = TextureRect.STRETCH_KEEP_ASPECT_CENTERED
	icon_rect.texture = Portraits.get_ui_icon(icon_name)
	var badge := Label.new()
	badge.mouse_filter = Control.MOUSE_FILTER_IGNORE
	badge.visible = false
	badge.position = Vector2(31, -2)
	badge.custom_minimum_size = Vector2(18, 18)
	badge.horizontal_alignment = HORIZONTAL_ALIGNMENT_CENTER
	badge.add_theme_stylebox_override("normal", _make_box(badge_col, Color(1, 1, 1), UiScale.RADIUS_SM, UiScale.SPACE_1, UiScale.SPACE_0))
	badge.add_theme_font_size_override("font_size", UiScale.TYPE_CAPTION)
	badge.add_theme_color_override("font_color", Color(1, 1, 1))
	ic_box.add_child(btn)
	ic_box.add_child(icon_rect)
	ic_box.add_child(badge)
	var lbl := Label.new()
	lbl.horizontal_alignment = HORIZONTAL_ALIGNMENT_CENTER
	lbl.custom_minimum_size = Vector2(54, 0)
	_shadow_label(lbl, UiScale.TYPE_BODY, Color(0.176, 0.129, 0.094), 0)
	wrap.add_child(ic_box)
	wrap.add_child(lbl)
	_dock_labels[key] = lbl
	_dock_icons[key] = icon_rect
	_dock_badges[key] = badge
	return {"wrap": wrap, "btn": btn, "badge": badge, "lbl": lbl}

func _build_hud() -> void:
	var vig := ColorRect.new()
	vig.mouse_filter = Control.MOUSE_FILTER_IGNORE
	vig.set_anchors_preset(Control.PRESET_FULL_RECT)
	var v_sh := Shader.new()
	v_sh.code = "shader_type canvas_item;\nvoid fragment() {\n	float d = length((UV - 0.5) * vec2(1.0, 0.85));\n	float a = smoothstep(0.45, 1.05, d) * 0.16;\n	COLOR = vec4(0.05, 0.03, 0.02, a);\n}\n"
	var v_mat := ShaderMaterial.new()
	v_mat.shader = v_sh
	vig.material = v_mat
	hud.add_child(vig)

	var obsidian_gold := _make_box(Color(1.0, 0.973, 0.933, 0.96), Color(0.776, 0.612, 0.427, 0.96), UiScale.RADIUS_LG, UiScale.SPACE_4, UiScale.SPACE_3)
	var gold_pill := _make_box(Color(0.957, 0.847, 0.580, 1.0), Color(0.84, 0.67, 0.36, 1.0), UiScale.RADIUS_MD, UiScale.SPACE_4, UiScale.SPACE_2)
	var dark_ink := Color(0.176, 0.129, 0.094)
	var light_ink := Color(0.98, 0.97, 0.94)

	# 1. TOP-LEFT COHESIVE WARM CREAM & TEAK HUD
	var tl_panel := PanelContainer.new()
	tl_panel.set_anchors_preset(Control.PRESET_TOP_LEFT)
	tl_panel.position = Vector2(14, 10)
	tl_panel.add_theme_stylebox_override("panel", _make_box(Color(1.0, 0.973, 0.933, 0.93), Color(0.776, 0.612, 0.427, 0.95), UiScale.RADIUS_LG, UiScale.SPACE_3, UiScale.SPACE_2))
	_tl_card = tl_panel
	var tl_v := VBoxContainer.new()
	tl_v.add_theme_constant_override("separation", UiScale.SPACE_1)

	var clock_row := HBoxContainer.new()
	clock_row.add_theme_constant_override("separation", UiScale.SPACE_3)
	_lbl_meta = Label.new()
	_shadow_label(_lbl_meta, UiScale.TYPE_TITLE, dark_ink, 0)
	var day_col := VBoxContainer.new()
	day_col.add_theme_constant_override("separation", UiScale.SPACE_0)
	_lbl_day_sub = Label.new()
	_shadow_label(_lbl_day_sub, UiScale.TYPE_CAPTION, Color(0.541, 0.322, 0.118), 0)
	_lbl_trust = Label.new()
	_shadow_label(_lbl_trust, UiScale.TYPE_CAPTION, Color(0.361, 0.263, 0.188), 0)
	day_col.add_child(_lbl_day_sub)
	day_col.add_child(_lbl_trust)
	clock_row.add_child(_lbl_meta)
	clock_row.add_child(day_col)

	_stars_row = HBoxContainer.new()
	_stars_row.add_theme_constant_override("separation", UiScale.SPACE_1)
	var lbl_rating := Label.new()
	lbl_rating.text = "Rating"
	_shadow_label(lbl_rating, UiScale.TYPE_CAPTION, Color(0.361, 0.263, 0.188), 0)
	_stars_row.add_child(lbl_rating)
	for _si in range(5):
		var st := TextureRect.new()
		st.custom_minimum_size = Vector2(UiScale.ICON_SM, UiScale.ICON_SM)
		st.expand_mode = TextureRect.EXPAND_IGNORE_SIZE
		st.stretch_mode = TextureRect.STRETCH_KEEP_ASPECT_CENTERED
		st.texture = Portraits.get_ui_icon("star_empty")
		_stars_row.add_child(st)

	var bars_row := HBoxContainer.new()
	bars_row.add_theme_constant_override("separation", UiScale.SPACE_3)
	var e_col := VBoxContainer.new()
	e_col.add_theme_constant_override("separation", UiScale.SPACE_1)
	_lbl_energy = Label.new()
	_shadow_label(_lbl_energy, UiScale.TYPE_CAPTION, Color(0.118, 0.420, 0.231), 0)
	_bar_energy = ProgressBar.new()
	_bar_energy.accessibility_name = _t("Energi", "Energy")
	_bar_energy.custom_minimum_size = Vector2(114, 9)
	_bar_energy.show_percentage = false
	_style_bar(_bar_energy, Color(0.176, 0.478, 0.325), Color(0.918, 0.878, 0.816))
	e_col.add_child(_lbl_energy)
	e_col.add_child(_bar_energy)

	var m_col := VBoxContainer.new()
	m_col.add_theme_constant_override("separation", UiScale.SPACE_1)
	_lbl_mood = Label.new()
	_shadow_label(_lbl_mood, UiScale.TYPE_CAPTION, dark_ink, 0)
	_bar_mood = ProgressBar.new()
	_bar_mood.accessibility_name = _t("Semangat", "Mood")
	_bar_mood.custom_minimum_size = Vector2(114, 9)
	_bar_mood.show_percentage = false
	_style_bar(_bar_mood, Color(0.851, 0.541, 0.169), Color(0.918, 0.878, 0.816))
	m_col.add_child(_lbl_mood)
	m_col.add_child(_bar_mood)

	bars_row.add_child(e_col)
	bars_row.add_child(m_col)

	tl_v.add_child(clock_row)
	tl_v.add_child(_stars_row)
	tl_v.add_child(bars_row)
	_tl_card.add_child(tl_v)
	hud.add_child(_tl_card)

	# 2. TOP-RIGHT WARM CREAM & TEAK UTILITY BAR + TASKS DROPDOWN
	_tr_vbox = VBoxContainer.new()
	_tr_vbox.set_anchors_preset(Control.PRESET_TOP_RIGHT)
	_tr_vbox.grow_horizontal = Control.GROW_DIRECTION_BEGIN
	_tr_vbox.offset_right = -16
	_tr_vbox.offset_top = 12
	_tr_vbox.add_theme_constant_override("separation", UiScale.SPACE_2)

	var top_r_row := HBoxContainer.new()
	_tr_row1 = top_r_row
	top_r_row.alignment = BoxContainer.ALIGNMENT_END
	top_r_row.add_theme_constant_override("separation", UiScale.SPACE_2)

	var lv_pill := PanelContainer.new()
	lv_pill.add_theme_stylebox_override("panel", _make_box(Color(0.949, 0.761, 0.286, 0.98), Color(0.776, 0.580, 0.220), UiScale.RADIUS_PILL, UiScale.SPACE_3, UiScale.SPACE_2))
	_lbl_level_badge = Label.new()
	_lbl_level_badge.add_theme_font_size_override("font_size", UiScale.TYPE_BODY)
	_lbl_level_badge.add_theme_color_override("font_color", dark_ink)
	lv_pill.add_child(_lbl_level_badge)

	var bal_pill := PanelContainer.new()
	bal_pill.add_theme_stylebox_override("panel", _make_box(Color(0.894, 0.957, 0.906, 0.96), Color(0.557, 0.761, 0.620), UiScale.RADIUS_PILL, UiScale.SPACE_3, UiScale.SPACE_1))
	_lbl_balance = Label.new()
	_shadow_label(_lbl_balance, UiScale.TYPE_SUBHEAD, Color(0.118, 0.420, 0.231), 0)
	bal_pill.add_child(_lbl_balance)

	_btn_map = Button.new()
	_btn_settings = Button.new()
	_btn_photo = Button.new()
	_btn_emote = Button.new()
	_btn_map.custom_minimum_size = Vector2(64, UiScale.BUTTON_SM)
	_btn_photo.custom_minimum_size = Vector2(64, UiScale.BUTTON_SM)
	_btn_emote.custom_minimum_size = Vector2(70, UiScale.BUTTON_SM)
	_btn_settings.custom_minimum_size = Vector2(76, UiScale.BUTTON_SM)
	_btn_photo.text = _t("Foto", "Photo")
	_btn_emote.text = _t("Gaya", "Emote")
	_style_btn(_btn_map, Color(1.0, 0.973, 0.933, 0.95), Color(0.776, 0.612, 0.427, 0.95), dark_ink)
	_style_btn(_btn_photo, Color(1.0, 0.973, 0.933, 0.95), Color(0.776, 0.612, 0.427, 0.95), dark_ink)
	_style_btn(_btn_emote, Color(1.0, 0.973, 0.933, 0.95), Color(0.776, 0.612, 0.427, 0.95), dark_ink)
	_style_btn(_btn_settings, Color(1.0, 0.973, 0.933, 0.95), Color(0.776, 0.612, 0.427, 0.95), dark_ink)
	_btn_map.pressed.connect(_open_map_modal)
	_btn_photo.pressed.connect(func(): _set_photo_mode(true))
	_btn_emote.pressed.connect(_open_emote_wheel)
	_btn_settings.pressed.connect(_open_settings_modal)
	top_r_row.add_child(lv_pill)
	top_r_row.add_child(bal_pill)
	top_r_row.add_child(_btn_map)
	top_r_row.add_child(_btn_photo)
	top_r_row.add_child(_btn_emote)
	top_r_row.add_child(_btn_settings)
	_tr_vbox.add_child(top_r_row)

	_tr_row2 = HBoxContainer.new()
	_tr_row2.alignment = BoxContainer.ALIGNMENT_END
	_tr_row2.add_theme_constant_override("separation", UiScale.SPACE_2)
	_tr_row2.visible = false
	_tr_vbox.add_child(_tr_row2)

	_btn_photo_exit = Button.new()
	_btn_photo_exit.visible = false
	_btn_photo_exit.set_anchors_preset(Control.PRESET_BOTTOM_RIGHT)
	_btn_photo_exit.grow_horizontal = Control.GROW_DIRECTION_BEGIN
	_btn_photo_exit.grow_vertical = Control.GROW_DIRECTION_BEGIN
	_btn_photo_exit.offset_right = -18
	_btn_photo_exit.offset_bottom = -18
	_btn_photo_exit.custom_minimum_size = Vector2(130, UiScale.BUTTON_SM)
	_style_btn(_btn_photo_exit, Color(1.0, 0.973, 0.933, 0.96), Color(0.776, 0.612, 0.427), dark_ink)
	_btn_photo_exit.pressed.connect(func(): _set_photo_mode(false))
	hud.add_child(_btn_photo_exit)

	_tasks_card = PanelContainer.new()
	_tasks_card.add_theme_stylebox_override("panel", _make_box(Color(1.0, 0.973, 0.933, 0.93), Color(0.776, 0.612, 0.427, 0.95), UiScale.RADIUS_MD, UiScale.SPACE_3, UiScale.SPACE_2))
	var tk_v := VBoxContainer.new()
	tk_v.add_theme_constant_override("separation", UiScale.SPACE_1)
	_lbl_tasks_hdr = Label.new()
	_lbl_tasks_hdr.visible = false
	_btn_tasks_toggle = Button.new()
	_btn_tasks_toggle.custom_minimum_size = Vector2(180, UiScale.BUTTON_SM)
	_btn_tasks_toggle.alignment = HORIZONTAL_ALIGNMENT_LEFT
	_btn_tasks_toggle.add_theme_font_size_override("font_size", UiScale.TYPE_BODY)
	_btn_tasks_toggle.add_theme_color_override("font_color", Color(0.541, 0.322, 0.118))
	_btn_tasks_toggle.add_theme_color_override("font_hover_color", dark_ink)
	_btn_tasks_toggle.add_theme_color_override("font_pressed_color", dark_ink)
	_btn_tasks_toggle.add_theme_stylebox_override("normal", StyleBoxEmpty.new())
	_btn_tasks_toggle.add_theme_stylebox_override("hover", _make_box(Color(0.937, 0.890, 0.824, 0.8), Color(0, 0, 0, 0), UiScale.RADIUS_SM, UiScale.SPACE_2, UiScale.SPACE_1))
	_btn_tasks_toggle.pressed.connect(func():
		_tasks_collapsed = not _tasks_collapsed
		_refresh_hud()
	)
	_lbl_shift_event = Label.new()
	_lbl_shift_event.visible = false
	_lbl_shift_event.autowrap_mode = TextServer.AUTOWRAP_WORD_SMART
	_lbl_shift_event.custom_minimum_size = Vector2(180, 0)
	_lbl_shift_event.add_theme_font_size_override("font_size", UiScale.TYPE_CAPTION)
	_lbl_shift_event.add_theme_color_override("font_color", Color(0.541, 0.322, 0.118))
	_tasks_list = VBoxContainer.new()
	_tasks_list.add_theme_constant_override("separation", UiScale.SPACE_1)
	tk_v.add_child(_btn_tasks_toggle)
	tk_v.add_child(_lbl_tasks_hdr)
	tk_v.add_child(_lbl_shift_event)
	tk_v.add_child(_tasks_list)
	_tasks_card.add_child(tk_v)
	_tr_vbox.add_child(_tasks_card)
	hud.add_child(_tr_vbox)

	# 3. TOP-CENTER OPEN SKY (Urgent Call Banner + Toast — bounded clear of TL/TR HUD!)
	var tc_center := CenterContainer.new()
	_tc_center = tc_center
	tc_center.set_anchors_preset(Control.PRESET_TOP_WIDE)
	var tc_b := Atmosphere.compute_top_center_bounds(1280.0, 304.0, 396.0, 0.0, 0.0)
	tc_center.offset_left = float(tc_b["offset_left"])
	tc_center.offset_right = float(tc_b["offset_right"])
	tc_center.offset_top = 10
	tc_center.mouse_filter = Control.MOUSE_FILTER_IGNORE
	var tc_v := VBoxContainer.new()
	tc_v.add_theme_constant_override("separation", UiScale.SPACE_2)
	tc_v.mouse_filter = Control.MOUSE_FILTER_IGNORE

	_call_banner = PanelContainer.new()
	_call_banner.visible = false
	_call_banner.add_theme_stylebox_override("panel", _make_box(Color(0.76, 0.22, 0.18, 0.96), Color(0.98, 0.86, 0.65), UiScale.RADIUS_MD, UiScale.SPACE_3, UiScale.SPACE_2))
	var call_h := HBoxContainer.new()
	call_h.add_theme_constant_override("separation", UiScale.SPACE_2)
	_call_portrait = TextureRect.new()
	_call_portrait.custom_minimum_size = Vector2(44, UiScale.BUTTON_SM)
	_call_portrait.expand_mode = TextureRect.EXPAND_IGNORE_SIZE
	_call_portrait.stretch_mode = TextureRect.STRETCH_KEEP_ASPECT_CENTERED
	call_h.add_child(_call_portrait)
	var call_text_v := VBoxContainer.new()
	call_text_v.add_theme_constant_override("separation", UiScale.SPACE_1)
	_lbl_call_title = Label.new()
	_lbl_call_title.autowrap_mode = TextServer.AUTOWRAP_WORD_SMART
	_lbl_call_title.custom_minimum_size = Vector2(180, 0)
	_lbl_call_title.add_theme_font_size_override("font_size", UiScale.TYPE_BODY)
	_lbl_call_title.add_theme_color_override("font_color", light_ink)
	_bar_call = ProgressBar.new()
	_bar_call.custom_minimum_size = Vector2(180, 9)
	_bar_call.show_percentage = false
	_style_bar(_bar_call, Color(0.98, 0.80, 0.30), Color(0.32, 0.10, 0.08, 0.7))
	call_text_v.add_child(_lbl_call_title)
	call_text_v.add_child(_bar_call)
	_btn_answer = Button.new()
	_btn_answer.custom_minimum_size = Vector2(96, UiScale.BUTTON_SM)
	_style_btn(_btn_answer, Color(0.18, 0.66, 0.42), Color(0.95, 0.90, 0.72))
	_btn_answer.pressed.connect(_on_answer_call)
	call_h.add_child(call_text_v)
	call_h.add_child(_btn_answer)
	_call_banner.add_child(call_h)
	tc_v.add_child(_call_banner)

	_toast_panel = PanelContainer.new()
	_toast_panel.visible = false
	_toast_panel.add_theme_stylebox_override("panel", _make_box(Color(1.0, 0.973, 0.933, 0.96), Color(0.776, 0.612, 0.427, 0.96), UiScale.RADIUS_LG, UiScale.SPACE_4, UiScale.SPACE_2))
	var toast_h := HBoxContainer.new()
	toast_h.add_theme_constant_override("separation", UiScale.SPACE_2)
	_toast_portrait = TextureRect.new()
	_toast_portrait.visible = false
	_toast_portrait.custom_minimum_size = Vector2(38, 38)
	_toast_portrait.expand_mode = TextureRect.EXPAND_IGNORE_SIZE
	_toast_portrait.stretch_mode = TextureRect.STRETCH_KEEP_ASPECT_CENTERED
	_toast_lbl = Label.new()
	_toast_lbl.accessibility_live = ArtAccessibility.ACCESSIBILITY_LIVE_POLITE
	_toast_lbl.autowrap_mode = TextServer.AUTOWRAP_WORD_SMART
	_toast_lbl.custom_minimum_size = Vector2(220, 0)
	_toast_lbl.add_theme_color_override("font_color", dark_ink)
	toast_h.add_child(_toast_portrait)
	toast_h.add_child(_toast_lbl)
	_toast_panel.add_child(toast_h)
	tc_v.add_child(_toast_panel)

	_street_ticker_panel = PanelContainer.new()
	_street_ticker_panel.visible = false
	_street_ticker_panel.mouse_filter = Control.MOUSE_FILTER_IGNORE
	_street_ticker_panel.add_theme_stylebox_override("panel", _make_box(Color(1.0, 0.973, 0.933, 0.95), Color(0.72, 0.58, 0.44), UiScale.RADIUS_SM, UiScale.SPACE_3, UiScale.SPACE_1))
	_street_ticker_lbl = Label.new()
	_street_ticker_lbl.autowrap_mode = TextServer.AUTOWRAP_WORD_SMART
	_street_ticker_lbl.custom_minimum_size = Vector2(240, 0)
	_street_ticker_lbl.horizontal_alignment = HORIZONTAL_ALIGNMENT_CENTER
	_street_ticker_lbl.add_theme_font_size_override("font_size", UiScale.TYPE_CAPTION)
	_street_ticker_lbl.add_theme_color_override("font_color", Color(0.24, 0.17, 0.11))
	_street_ticker_panel.add_child(_street_ticker_lbl)
	tc_v.add_child(_street_ticker_panel)

	_tutorial_panel = PanelContainer.new()
	_tutorial_panel.visible = false
	_lbl_tutorial = Label.new()
	_btn_tutorial_skip = Button.new()
	tc_v.add_child(_tutorial_panel)

	tc_center.add_child(tc_v)
	hud.add_child(tc_center)

	# World floating prompt for nearest chore/portal/NPC (tappable on mobile & clickable on desktop!)
	_world_prompt = Button.new()
	_world_prompt.visible = false
	_world_prompt.focus_mode = Control.FOCUS_NONE
	_world_prompt.mouse_filter = Control.MOUSE_FILTER_STOP
	_world_prompt.custom_minimum_size = Vector2(0, UiScale.BUTTON_SM)
	_style_btn(_world_prompt, Color(0.176, 0.478, 0.325, 0.96), Color(1.0, 0.973, 0.933, 0.95), Color(1.0, 1.0, 1.0))
	_world_prompt.pressed.connect(_trigger_world_action)
	hud.add_child(_world_prompt)

	# Chore progress bar (anchored bottom-center)
	var bc_prog := CenterContainer.new()
	bc_prog.set_anchors_preset(Control.PRESET_BOTTOM_WIDE)
	bc_prog.offset_bottom = -88
	bc_prog.offset_top = -152
	bc_prog.mouse_filter = Control.MOUSE_FILTER_IGNORE
	_chore_bar_wrap = PanelContainer.new()
	_chore_bar_wrap.visible = false
	_chore_bar_wrap.mouse_filter = Control.MOUSE_FILTER_STOP
	_chore_bar_wrap.add_theme_stylebox_override("panel", obsidian_gold)
	_chore_bar_wrap.gui_input.connect(func(ev: InputEvent):
		if (ev is InputEventMouseButton and ev.pressed and ev.button_index == MOUSE_BUTTON_LEFT) or (ev is InputEventScreenTouch and ev.pressed):
			_try_tap_boost()
	)
	var ch_v := VBoxContainer.new()
	_lbl_chore_prog = Label.new()
	_lbl_chore_prog.add_theme_color_override("font_color", dark_ink)
	_bar_chore = ProgressBar.new()
	_bar_chore.custom_minimum_size = Vector2(260, 14)
	_bar_chore.show_percentage = false
	_style_bar(_bar_chore, Color(0.176, 0.478, 0.325), Color(0.918, 0.878, 0.816))
	ch_v.add_child(_lbl_chore_prog)
	ch_v.add_child(_bar_chore)
	_chore_bar_wrap.add_child(ch_v)
	bc_prog.add_child(_chore_bar_wrap)
	hud.add_child(bc_prog)

	# 4. BOTTOM-LEFT SLEEK TRANSLUCENT VIRTUAL JOYSTICK
	_joy_base = Panel.new()
	_joy_base.set_anchors_preset(Control.PRESET_BOTTOM_LEFT)
	_joy_base.offset_left = 18
	_joy_base.offset_bottom = -16
	_joy_base.offset_top = -114
	_joy_base.offset_right = 116
	_joy_base.custom_minimum_size = Vector2(98, 98)
	_joy_base.add_theme_stylebox_override("panel", _make_box(Color(1.0, 0.973, 0.933, 0.42), Color(0.776, 0.612, 0.427, 0.72), UiScale.RADIUS_PILL, UiScale.SPACE_0, UiScale.SPACE_0))
	_joy_base.gui_input.connect(_on_joy_gui_input)
	_joy_knob = Panel.new()
	_joy_knob.custom_minimum_size = Vector2(34, 34)
	_joy_knob.size = Vector2(34, 34)
	_joy_knob.position = Vector2(32, 32)
	_joy_knob.add_theme_stylebox_override("panel", _make_box(Color(0.949, 0.761, 0.286, 0.90), Color(1.0, 0.973, 0.933), UiScale.RADIUS_PILL, UiScale.SPACE_0, UiScale.SPACE_0))
	_joy_knob.mouse_filter = Control.MOUSE_FILTER_IGNORE
	_joy_base.add_child(_joy_knob)
	hud.add_child(_joy_base)

	# 5. BOTTOM-RIGHT UNIFIED 3D PROP ICON DOCK (Action, Shift, Career, Outfits, Upgrade, HP)
	_br_vbox = VBoxContainer.new()
	_br_vbox.set_anchors_preset(Control.PRESET_BOTTOM_RIGHT)
	_br_vbox.grow_horizontal = Control.GROW_DIRECTION_BEGIN
	_br_vbox.grow_vertical = Control.GROW_DIRECTION_BEGIN
	_br_vbox.offset_right = -14
	_br_vbox.offset_bottom = -12
	_br_vbox.add_theme_constant_override("separation", UiScale.SPACE_2)

	_phone_popup = PanelContainer.new()
	_phone_popup.visible = false
	_btn_phone_answer = Button.new()
	_btn_game = Button.new()
	_btn_call_bf = Button.new()
	_br_vbox.add_child(_phone_popup)

	var dock := HBoxContainer.new()
	dock.alignment = BoxContainer.ALIGNMENT_END
	dock.add_theme_constant_override("separation", UiScale.SPACE_1)

	var d_act := _make_dock_icon_btn("action", "icon_door")
	_btn_action = d_act["btn"]
	_btn_action.pressed.connect(_trigger_world_action)

	var d_shift := _make_dock_icon_btn("shift", "icon_broom")
	_btn_shift = d_shift["btn"]
	_btn_shift.pressed.connect(func():
		if _in_shift:
			_finish_shift()
		else:
			_start_shift()
	)

	var d_car := _make_dock_icon_btn("career", "icon_career")
	_btn_career = d_car["btn"]
	_btn_career.pressed.connect(_open_career_modal)

	var d_ward := _make_dock_icon_btn("wardrobe", "icon_wardrobe")
	_btn_ward = d_ward["btn"]
	_btn_ward.pressed.connect(_open_wardrobe_modal)

	var d_up := _make_dock_icon_btn("upgrade", "icon_upgrade", Color(0.118, 0.388, 0.235))
	_btn_kos = d_up["btn"]
	_btn_kos.pressed.connect(_open_kos_modal)

	var d_ph := _make_dock_icon_btn("phone", "icon_phone")
	_btn_phone = d_ph["btn"]
	_lbl_phone_badge = d_ph["badge"]
	_set_dock_label("phone", "HP")
	_btn_phone.pressed.connect(func():
		if _is_sleeping:
			return
		_open_phone_os("home")
	)

	for dw in [d_act["wrap"], d_shift["wrap"], d_car["wrap"], d_ward["wrap"], d_up["wrap"], d_ph["wrap"]]:
		dock.add_child(dw)
	var dock_scrim := PanelContainer.new()
	dock_scrim.add_theme_stylebox_override("panel", _make_box(Color(1.0, 0.973, 0.933, 0.94), Color(0.776, 0.612, 0.427, 0.95), UiScale.RADIUS_LG, UiScale.SPACE_2, UiScale.SPACE_1))
	dock_scrim.add_child(dock)
	_br_vbox.add_child(dock_scrim)
	hud.add_child(_br_vbox)

	_build_courier_toast()
	_build_practice_overlay()

	# Modal Backdrop (Warm Cream & Teak Cozy Sheet + Top-Right Circular Close)
	_modal_backdrop = ColorRect.new()
	_modal_backdrop.color = Color(0.09, 0.07, 0.05, 0.56)
	_modal_backdrop.set_anchors_preset(Control.PRESET_FULL_RECT)
	_modal_backdrop.visible = false
	# Keep modal dialogs above the dialogue bar, call banner and other HUD strips.
	_modal_backdrop.z_index = 20
	var center := CenterContainer.new()
	center.set_anchors_preset(Control.PRESET_FULL_RECT)
	_modal_card = PanelContainer.new()
	_modal_card.custom_minimum_size = Vector2(490, 260)
	_modal_card.add_theme_stylebox_override("panel", _make_box(Color(1.0, 0.973, 0.933, 0.99), Color(0.776, 0.612, 0.427, 0.98), UiScale.RADIUS_LG, UiScale.SPACE_5, UiScale.SPACE_4))
	var vb := VBoxContainer.new()
	vb.add_theme_constant_override("separation", UiScale.SPACE_3)
	var hdr_row := HBoxContainer.new()
	hdr_row.add_theme_constant_override("separation", UiScale.SPACE_3)
	_modal_title = Label.new()
	_modal_title.accessibility_live = ArtAccessibility.ACCESSIBILITY_LIVE_POLITE
	_modal_title.size_flags_horizontal = Control.SIZE_EXPAND_FILL
	_modal_title.size_flags_vertical = Control.SIZE_SHRINK_CENTER
	_modal_title.horizontal_alignment = HORIZONTAL_ALIGNMENT_LEFT
	_modal_title.autowrap_mode = TextServer.AUTOWRAP_WORD_SMART
	_modal_title.add_theme_font_override("font", _get_brand_font())
	_modal_title.add_theme_font_size_override("font_size", UiScale.TYPE_SUBHEAD)
	_modal_title.add_theme_color_override("font_color", Color(0.176, 0.129, 0.094))
	_btn_modal_close = Button.new()
	_btn_modal_close.text = "×"
	_btn_modal_close.custom_minimum_size = Vector2(44, UiScale.BUTTON_SM)
	_btn_modal_close.add_theme_font_size_override("font_size", UiScale.TYPE_SUBHEAD)
	_style_btn(_btn_modal_close, Color(0.937, 0.886, 0.820), Color(0.84, 0.74, 0.62), Color(0.361, 0.263, 0.188))
	_btn_modal_close.add_theme_stylebox_override("normal", _make_box(Color(0.937, 0.886, 0.820), Color(0.84, 0.74, 0.62), UiScale.RADIUS_PILL, UiScale.SPACE_0, UiScale.SPACE_0))
	_btn_modal_close.add_theme_stylebox_override("hover", _make_box(Color(0.89, 0.82, 0.74), Color(0.776, 0.612, 0.427), UiScale.RADIUS_PILL, UiScale.SPACE_0, UiScale.SPACE_0))
	_btn_modal_close.add_theme_stylebox_override("pressed", _make_box(Color(0.84, 0.75, 0.65), Color(0.70, 0.52, 0.36), UiScale.RADIUS_PILL, UiScale.SPACE_0, UiScale.SPACE_0))
	_btn_modal_close.pressed.connect(func():
		_play_sfx(_wav_click)
		_modal_backdrop.visible = false
		if _title_was_active_before_modal:
			_title_was_active_before_modal = false
			if _title_wrap != null:
				_open_title_screen()
			return
		_refresh_tutorial_banner()
		if _pending_story_tier != "":
			var pt := _pending_story_tier
			_pending_story_tier = ""
			_maybe_show_chapter_modal(pt)
		elif not _smoke_mode and _capture_path == "" and bool(_save.get("onboarding_done", false)):
			var ep := WishlistStory.get_unseen_epilogue(_save)
			if not ep.is_empty():
				_open_chapter_modal(ep)
	)
	hdr_row.add_child(_modal_title)
	hdr_row.add_child(_btn_modal_close)
	var hdr_div := ColorRect.new()
	hdr_div.custom_minimum_size = Vector2(0, 1)
	hdr_div.color = Color(0.898, 0.831, 0.745, 0.90)
	_modal_scroll = ScrollContainer.new()
	_modal_scroll.custom_minimum_size = Vector2(454, 120)
	_modal_scroll.size_flags_vertical = Control.SIZE_SHRINK_BEGIN
	_modal_scroll.horizontal_scroll_mode = ScrollContainer.SCROLL_MODE_DISABLED
	_modal_list = VBoxContainer.new()
	_modal_list.size_flags_horizontal = Control.SIZE_EXPAND_FILL
	_modal_list.add_theme_constant_override("separation", UiScale.SPACE_2)
	_modal_scroll.add_child(_modal_list)
	vb.add_child(hdr_row)
	vb.add_child(hdr_div)
	vb.add_child(_modal_scroll)
	_modal_card.add_child(vb)
	center.add_child(_modal_card)
	_modal_backdrop.add_child(center)
	hud.add_child(_modal_backdrop)

	_build_dialogue_bar()
	_build_spotlight_overlay()
	_build_phone_os_overlay()
	_build_onboarding_overlay(obsidian_gold, gold_pill, dark_ink, light_ink)
	_build_title_overlay(obsidian_gold, dark_ink, light_ink)
	_emote_wheel = EmoteWheelScene.new()
	_emote_wheel.name = "EmoteWheel"
	_emote_wheel.set_anchors_preset(Control.PRESET_FULL_RECT)
	_emote_wheel.z_index = 30
	_emote_wheel.visible = false
	_emote_wheel.connect("emote_chosen", _on_emote_chosen)
	_emote_wheel.connect("dismissed", _close_emote_wheel)
	hud.add_child(_emote_wheel)

func _build_onboarding_overlay(card_sb: StyleBoxFlat, _gold_pill: StyleBoxFlat, dark_ink: Color, light_ink: Color) -> void:
	_onboarding_wrap = Control.new()
	_onboarding_wrap.set_anchors_preset(Control.PRESET_FULL_RECT)
	_onboarding_wrap.visible = false

	var right_card := PanelContainer.new()
	_ob_card = right_card
	right_card.set_anchors_preset(Control.PRESET_CENTER_RIGHT)
	right_card.grow_horizontal = Control.GROW_DIRECTION_BEGIN
	right_card.grow_vertical = Control.GROW_DIRECTION_BOTH
	right_card.offset_right = -28
	right_card.offset_left = -504
	right_card.offset_top = -278
	right_card.offset_bottom = 278
	right_card.add_theme_stylebox_override("panel", _make_box(Color(1.0, 0.973, 0.933, 0.97), Color(0.776, 0.612, 0.427, 0.95), UiScale.RADIUS_XL, UiScale.SPACE_4, UiScale.SPACE_4))

	var outer_v := VBoxContainer.new()
	outer_v.add_theme_constant_override("separation", UiScale.SPACE_2)

	var hdr_row := HBoxContainer.new()
	hdr_row.add_theme_constant_override("separation", UiScale.SPACE_2)
	_ob_btn_back = Button.new()
	_ob_btn_back.custom_minimum_size = Vector2(78, UiScale.BUTTON_SM)
	_style_btn(_ob_btn_back, Color(0.937, 0.890, 0.824), Color(0.84, 0.74, 0.62), dark_ink)
	_ob_btn_back.pressed.connect(func():
		_play_sfx(_wav_click)
		if _onboarding_wrap != null:
			_onboarding_wrap.visible = false
		if _ob_portrait_light != null:
			_ob_portrait_light.visible = false
		if cam != null:
			cam.fov = 68.0
		_open_title_screen()
	)
	var title_box := VBoxContainer.new()
	title_box.size_flags_horizontal = Control.SIZE_EXPAND_FILL
	title_box.alignment = BoxContainer.ALIGNMENT_CENTER
	title_box.add_theme_constant_override("separation", UiScale.SPACE_0)
	_ob_title = Label.new()
	_ob_title.horizontal_alignment = HORIZONTAL_ALIGNMENT_CENTER
	_ob_title.add_theme_font_override("font", _get_brand_font())
	_ob_title.add_theme_font_size_override("font_size", UiScale.TYPE_TITLE)
	_ob_title.add_theme_color_override("font_color", dark_ink)
	_ob_subtitle = Label.new()
	_ob_subtitle.horizontal_alignment = HORIZONTAL_ALIGNMENT_CENTER
	_ob_subtitle.add_theme_font_size_override("font_size", UiScale.TYPE_CAPTION)
	_ob_subtitle.add_theme_color_override("font_color", Color(0.541, 0.322, 0.118))
	title_box.add_child(_ob_title)
	title_box.add_child(_ob_subtitle)
	_ob_btn_lang = Button.new()
	_ob_btn_lang.custom_minimum_size = Vector2(48, UiScale.BUTTON_SM)
	_style_btn(_ob_btn_lang, Color(1.0, 1.0, 1.0), Color(0.776, 0.612, 0.427), dark_ink)
	_ob_btn_lang.pressed.connect(func():
		_play_sfx(_wav_click)
		_save["locale"] = "en" if _loc() == "id" else "id"
		SaveStore.save_to_slot(_save, _active_slot)
		_refresh_hud()
	)
	hdr_row.add_child(_ob_btn_back)
	hdr_row.add_child(title_box)
	hdr_row.add_child(_ob_btn_lang)
	outer_v.add_child(hdr_row)

	var ob_sc := ScrollContainer.new()
	ob_sc.size_flags_vertical = Control.SIZE_EXPAND_FILL
	ob_sc.horizontal_scroll_mode = ScrollContainer.SCROLL_MODE_DISABLED
	var vb := VBoxContainer.new()
	vb.size_flags_horizontal = Control.SIZE_EXPAND_FILL
	vb.add_theme_constant_override("separation", UiScale.SPACE_2)

	var story_box := PanelContainer.new()
	var story_sb := _make_box(Color(0.969, 0.925, 0.863), Color(0.176, 0.478, 0.325), UiScale.RADIUS_MD, UiScale.SPACE_3, UiScale.SPACE_2)
	story_sb.border_width_top = 0
	story_sb.border_width_right = 0
	story_sb.border_width_bottom = 0
	story_sb.border_width_left = 4
	story_box.add_theme_stylebox_override("panel", story_sb)
	_ob_story = Label.new()
	_ob_story.autowrap_mode = TextServer.AUTOWRAP_WORD_SMART
	_ob_story.add_theme_font_size_override("font_size", UiScale.TYPE_BODY)
	_ob_story.add_theme_color_override("font_color", Color(0.20, 0.14, 0.08))
	story_box.add_child(_ob_story)
	vb.add_child(story_box)

	_ob_name_lbl = Label.new()
	_ob_name_lbl.add_theme_font_size_override("font_size", UiScale.TYPE_BODY)
	_ob_name_lbl.add_theme_color_override("font_color", Color(0.541, 0.322, 0.118))
	vb.add_child(_ob_name_lbl)

	_ob_name_edit = LineEdit.new()
	_ob_name_edit.custom_minimum_size = Vector2(0, UiScale.BUTTON_SM)
	_ob_name_edit.max_length = 24
	_ob_name_edit.add_theme_stylebox_override("normal", _make_box(Color(1.0, 1.0, 1.0), Color(0.776, 0.612, 0.427, 0.92), UiScale.RADIUS_MD, UiScale.SPACE_4, UiScale.SPACE_2))
	_ob_name_edit.add_theme_color_override("font_color", dark_ink)
	vb.add_child(_ob_name_edit)

	var seg_panel := PanelContainer.new()
	seg_panel.add_theme_stylebox_override("panel", _make_box(Color(0.937, 0.890, 0.824), Color(0.84, 0.74, 0.62, 0.5), UiScale.RADIUS_MD, UiScale.SPACE_1, UiScale.SPACE_1))
	var style_row := HBoxContainer.new()
	style_row.add_theme_constant_override("separation", UiScale.SPACE_2)
	_ob_btn_cepol = Button.new()
	_ob_btn_cepol.custom_minimum_size = Vector2(0, UiScale.BUTTON_SM)
	_ob_btn_cepol.size_flags_horizontal = Control.SIZE_EXPAND_FILL
	_ob_btn_hijab = Button.new()
	_ob_btn_hijab.custom_minimum_size = Vector2(0, UiScale.BUTTON_SM)
	_ob_btn_hijab.size_flags_horizontal = Control.SIZE_EXPAND_FILL
	_ob_btn_cepol.pressed.connect(func():
		_play_sfx(_wav_click)
		_ob_style = "cepol"
		_preview_onboarding_character()
	)
	_ob_btn_hijab.pressed.connect(func():
		_play_sfx(_wav_click)
		_ob_style = "hijab"
		_preview_onboarding_character()
	)
	style_row.add_child(_ob_btn_cepol)
	style_row.add_child(_ob_btn_hijab)
	seg_panel.add_child(style_row)
	vb.add_child(seg_panel)

	_ob_skin_lbl = Label.new()
	_ob_skin_lbl.add_theme_font_size_override("font_size", UiScale.TYPE_BODY)
	_ob_skin_lbl.add_theme_color_override("font_color", Color(0.541, 0.322, 0.118))
	vb.add_child(_ob_skin_lbl)
	var skin_row := HBoxContainer.new()
	skin_row.add_theme_constant_override("separation", UiScale.SPACE_2)
	_ob_skin_btns.clear()
	for sk_cfg in [
		{"id": "Kuning", "en": "Fair", "hex": "#EBB894"},
		{"id": "Sawo Matang", "en": "Sawo", "hex": "#CA8E5E"},
		{"id": "Manis", "en": "Deep", "hex": "#A86C42"},
	]:
		var h := String(sk_cfg["hex"])
		var sk_c := Color.html(h)
		var chip := PanelContainer.new()
		chip.size_flags_horizontal = Control.SIZE_EXPAND_FILL
		var b := Button.new()
		b.flat = true
		b.custom_minimum_size = Vector2(0, UiScale.BUTTON_SM)
		b.size_flags_horizontal = Control.SIZE_EXPAND_FILL
		var hb_s := HBoxContainer.new()
		hb_s.mouse_filter = Control.MOUSE_FILTER_IGNORE
		hb_s.alignment = BoxContainer.ALIGNMENT_CENTER
		hb_s.add_theme_constant_override("separation", UiScale.SPACE_2)
		var dot_p := Panel.new()
		dot_p.mouse_filter = Control.MOUSE_FILTER_IGNORE
		dot_p.custom_minimum_size = Vector2(20, 20)
		dot_p.size_flags_vertical = Control.SIZE_SHRINK_CENTER
		dot_p.add_theme_stylebox_override("panel", _make_box(sk_c, Color(0.176, 0.129, 0.094, 0.25), UiScale.RADIUS_SM, UiScale.SPACE_0, UiScale.SPACE_0))
		var sk_lbl := Label.new()
		sk_lbl.mouse_filter = Control.MOUSE_FILTER_IGNORE
		sk_lbl.add_theme_font_size_override("font_size", UiScale.TYPE_BODY)
		sk_lbl.add_theme_color_override("font_color", dark_ink)
		hb_s.add_child(dot_p)
		hb_s.add_child(sk_lbl)
		b.add_child(hb_s)
		hb_s.set_anchors_preset(Control.PRESET_FULL_RECT)
		b.pressed.connect(func():
			_play_sfx(_wav_click)
			_ob_skin = h
			_preview_onboarding_character()
		)
		chip.add_child(b)
		skin_row.add_child(chip)
		_ob_skin_btns.append({"btn": b, "chip": chip, "lbl": sk_lbl, "hex": h, "id": String(sk_cfg["id"]), "en": String(sk_cfg["en"])})
	vb.add_child(skin_row)

	_ob_daster_lbl = Label.new()
	_ob_daster_lbl.add_theme_font_size_override("font_size", UiScale.TYPE_BODY)
	_ob_daster_lbl.add_theme_color_override("font_color", Color(0.541, 0.322, 0.118))
	vb.add_child(_ob_daster_lbl)
	var col_grid := HBoxContainer.new()
	col_grid.add_theme_constant_override("separation", UiScale.SPACE_2)
	_ob_col_btns.clear()
	for c_cfg in [
		{"hex": "#4E7D63", "id": "Hijau Batik", "en": "Batik Sage"},
		{"hex": "#D46B4F", "id": "Koral", "en": "Coral"},
		{"hex": "#4A648F", "id": "Denim", "en": "Denim"},
		{"hex": "#8A3B52", "id": "Marun", "en": "Maroon"},
	]:
		var ch := String(c_cfg["hex"])
		var cval := Color.html(ch)
		var c_card := PanelContainer.new()
		c_card.size_flags_horizontal = Control.SIZE_EXPAND_FILL
		var cb := Button.new()
		cb.flat = true
		cb.custom_minimum_size = Vector2(0, UiScale.BUTTON_LG)
		cb.size_flags_horizontal = Control.SIZE_EXPAND_FILL
		var cv_box := VBoxContainer.new()
		cv_box.mouse_filter = Control.MOUSE_FILTER_IGNORE
		cv_box.alignment = BoxContainer.ALIGNMENT_CENTER
		cv_box.add_theme_constant_override("separation", UiScale.SPACE_1)
		cv_box.set_anchors_preset(Control.PRESET_FULL_RECT)
		var c_dot_wrap := CenterContainer.new()
		c_dot_wrap.mouse_filter = Control.MOUSE_FILTER_IGNORE
		var c_dot := Label.new()
		c_dot.mouse_filter = Control.MOUSE_FILTER_IGNORE
		c_dot.custom_minimum_size = Vector2(26, 26)
		c_dot.horizontal_alignment = HORIZONTAL_ALIGNMENT_CENTER
		c_dot.vertical_alignment = VERTICAL_ALIGNMENT_CENTER
		c_dot.add_theme_stylebox_override("normal", _make_box(cval, Color(0.176, 0.129, 0.094, 0.20), UiScale.RADIUS_PILL, UiScale.SPACE_0, UiScale.SPACE_0))
		c_dot.add_theme_font_size_override("font_size", UiScale.TYPE_BODY)
		c_dot.add_theme_color_override("font_color", Color(1.0, 1.0, 1.0))
		c_dot_wrap.add_child(c_dot)
		var c_lbl := Label.new()
		c_lbl.mouse_filter = Control.MOUSE_FILTER_IGNORE
		c_lbl.horizontal_alignment = HORIZONTAL_ALIGNMENT_CENTER
		c_lbl.add_theme_font_size_override("font_size", UiScale.TYPE_CAPTION)
		c_lbl.add_theme_color_override("font_color", dark_ink)
		cv_box.add_child(c_dot_wrap)
		cv_box.add_child(c_lbl)
		cb.add_child(cv_box)
		cb.pressed.connect(func():
			_play_sfx(_wav_click)
			_ob_color = ch
			_preview_onboarding_character()
		)
		c_card.add_child(cb)
		col_grid.add_child(c_card)
		_ob_col_btns.append({"btn": cb, "card": c_card, "dot": c_dot, "lbl": c_lbl, "hex": ch, "id": String(c_cfg["id"]), "en": String(c_cfg["en"])})
	vb.add_child(col_grid)
	ob_sc.add_child(vb)
	_enable_drag_scroll_content(ob_sc)
	outer_v.add_child(ob_sc)

	_ob_btn_start = Button.new()
	_ob_btn_start.custom_minimum_size = Vector2(0, UiScale.BUTTON_MD)
	_style_btn(_ob_btn_start, Color(0.176, 0.478, 0.325), Color(0.145, 0.396, 0.271), Color(1.0, 1.0, 1.0))
	_ob_btn_start.pressed.connect(func():
		_play_sfx(_wav_click)
		_finish_onboarding()
	)
	outer_v.add_child(_ob_btn_start)

	_ob_season_lbl = Label.new()
	_ob_season_lbl.horizontal_alignment = HORIZONTAL_ALIGNMENT_CENTER
	_ob_season_lbl.add_theme_font_size_override("font_size", UiScale.TYPE_CAPTION)
	_ob_season_lbl.add_theme_color_override("font_color", Color(0.486, 0.388, 0.306))
	outer_v.add_child(_ob_season_lbl)

	right_card.add_child(outer_v)
	_onboarding_wrap.add_child(right_card)
	hud.add_child(_onboarding_wrap)

func _get_brand_font() -> Font:
	if _brand_font == null:
		_brand_font = load("res://assets/fonts/Fraunces-Semibold.ttf") as Font
	return _brand_font

func _build_title_overlay(card_sb: StyleBoxFlat, dark_ink: Color, light_ink: Color) -> void:
	_title_wrap = Control.new()
	_title_wrap.set_anchors_preset(Control.PRESET_FULL_RECT)
	_title_wrap.visible = false

	var scrim_gradient := Gradient.new()
	scrim_gradient.offsets = PackedFloat32Array([0.0, 0.38, 0.64, 1.0])
	scrim_gradient.colors = PackedColorArray([
		Color(0.035, 0.080, 0.060, 0.95),
		Color(0.035, 0.080, 0.060, 0.80),
		Color(0.035, 0.080, 0.060, 0.16),
		Color(0.035, 0.080, 0.060, 0.0),
	])
	var scrim_texture := GradientTexture2D.new()
	scrim_texture.gradient = scrim_gradient
	scrim_texture.width = 512
	scrim_texture.height = 4
	scrim_texture.fill_from = Vector2(0.0, 0.0)
	scrim_texture.fill_to = Vector2(1.0, 0.0)
	_title_scrim = TextureRect.new()
	_title_scrim.set_anchors_preset(Control.PRESET_FULL_RECT)
	_title_scrim.texture = scrim_texture
	_title_scrim.expand_mode = TextureRect.EXPAND_IGNORE_SIZE
	_title_scrim.stretch_mode = TextureRect.STRETCH_SCALE
	_title_scrim.mouse_filter = Control.MOUSE_FILTER_IGNORE
	_title_wrap.add_child(_title_scrim)

	var title_card := PanelContainer.new()
	_title_card = title_card
	title_card.set_anchors_preset(Control.PRESET_BOTTOM_LEFT)
	title_card.grow_vertical = Control.GROW_DIRECTION_BEGIN
	title_card.offset_left = 24
	title_card.offset_bottom = -20
	title_card.add_theme_stylebox_override("panel", _make_box(Color(1.0, 0.973, 0.933, 0.96), Color(0.776, 0.612, 0.427, 0.96), UiScale.RADIUS_LG, UiScale.SPACE_4, UiScale.SPACE_4))
	var left_col := VBoxContainer.new()
	left_col.add_theme_constant_override("separation", UiScale.SPACE_3)

	_title_btn_continue = Button.new()
	_title_btn_continue.custom_minimum_size = Vector2(280, UiScale.BUTTON_MD)
	_title_btn_continue.size_flags_horizontal = Control.SIZE_EXPAND_FILL
	_style_btn(_title_btn_continue, Color(0.176, 0.478, 0.325), Color(0.145, 0.396, 0.271), Color(1.0, 1.0, 1.0))
	_title_btn_continue.pressed.connect(func():
		_unlock_audio()
		_play_sfx(_wav_click)
		if _title_wrap != null:
			_title_wrap.visible = false
		if bool(_save.get("onboarding_done", false)):
			_enter_home_mode()
			_sync_player_outfit()
			if not bool(_save.get("guide_seen", false)):
				_open_guide_modal(0)
			_refresh_hud()
		else:
			_open_onboarding()
			_refresh_hud()
	)

	_title_btn_new = Button.new()
	_title_btn_new.custom_minimum_size = Vector2(280, UiScale.BUTTON_MD)
	_title_btn_new.size_flags_horizontal = Control.SIZE_EXPAND_FILL
	_style_btn(_title_btn_new, Color(1.0, 1.0, 1.0), Color(0.84, 0.74, 0.62), dark_ink)
	_title_btn_new.pressed.connect(func():
		_unlock_audio()
		_play_sfx(_wav_click)
		_save = Progression.create_player_save()
		if _title_wrap != null:
			_title_wrap.visible = false
		_open_onboarding()
		_refresh_hud()
	)

	_title_btn_slots = Button.new()
	_title_btn_slots.custom_minimum_size = Vector2(280, UiScale.BUTTON_SM)
	_title_btn_slots.size_flags_horizontal = Control.SIZE_EXPAND_FILL
	_style_btn(_title_btn_slots, Color(1.0, 1.0, 1.0), Color(0.84, 0.74, 0.62), dark_ink)
	_title_btn_slots.pressed.connect(func():
		_unlock_audio()
		_play_sfx(_wav_click)
		_open_save_slots_modal()
	)

	_title_btn_settings = Button.new()
	_title_btn_settings.custom_minimum_size = Vector2(280, UiScale.BUTTON_SM)
	_title_btn_settings.size_flags_horizontal = Control.SIZE_EXPAND_FILL
	_style_btn(_title_btn_settings, Color(1.0, 1.0, 1.0), Color(0.84, 0.74, 0.62), dark_ink)
	_title_btn_settings.pressed.connect(func():
		_unlock_audio()
		_play_sfx(_wav_click)
		_open_settings_modal()
	)

	for tb in [_title_btn_continue, _title_btn_new, _title_btn_slots, _title_btn_settings]:
		left_col.add_child(tb)
	title_card.add_child(left_col)
	_title_wrap.add_child(title_card)

	_title_brand = TextureRect.new()
	_title_brand.set_anchors_preset(Control.PRESET_TOP_LEFT)
	_title_brand.offset_left = 24
	_title_brand.offset_top = 28
	_title_brand.offset_right = 354
	_title_brand.offset_bottom = 260
	_title_brand.expand_mode = TextureRect.EXPAND_IGNORE_SIZE
	_title_brand.stretch_mode = TextureRect.STRETCH_KEEP_ASPECT_CENTERED
	_title_brand.mouse_filter = Control.MOUSE_FILTER_IGNORE
	_title_brand.texture = Portraits.get_ui_icon("logo_art_flagship")
	_title_wrap.add_child(_title_brand)

	_title_hero_light = OmniLight3D.new()
	_title_hero_light.name = "TitleHeroLight"
	_title_hero_light.light_color = Color(1.0, 0.86, 0.69)
	_title_hero_light.light_energy = 0.85
	_title_hero_light.omni_range = 3.8
	_title_hero_light.omni_attenuation = 1.2
	_title_hero_light.shadow_enabled = false
	_title_hero_light.visible = false
	add_child(_title_hero_light)

	var br_info := VBoxContainer.new()
	_title_br_info = br_info
	br_info.set_anchors_preset(Control.PRESET_BOTTOM_RIGHT)
	br_info.grow_horizontal = Control.GROW_DIRECTION_BEGIN
	br_info.grow_vertical = Control.GROW_DIRECTION_BEGIN
	br_info.offset_right = -24
	br_info.offset_bottom = -20
	br_info.add_theme_constant_override("separation", UiScale.SPACE_2)
	var ver_pill := PanelContainer.new()
	ver_pill.size_flags_horizontal = Control.SIZE_SHRINK_END
	ver_pill.add_theme_stylebox_override("panel", _make_box(Color(1.0, 0.973, 0.933, 0.94), Color(0.776, 0.612, 0.427, 0.92), UiScale.RADIUS_PILL, UiScale.SPACE_3, UiScale.SPACE_2))
	var ver_lbl := Label.new()
	ver_lbl.text = _t("Versi %s (HD)" % AppInfo.VERSION_DISPLAY, "Version %s (HD)" % AppInfo.VERSION_DISPLAY)
	ver_lbl.horizontal_alignment = HORIZONTAL_ALIGNMENT_RIGHT
	ver_lbl.add_theme_font_size_override("font_size", UiScale.TYPE_BODY)
	ver_lbl.add_theme_color_override("font_color", dark_ink)
	ver_pill.add_child(ver_lbl)
	_title_btn_news = Button.new()
	_title_btn_news.custom_minimum_size = Vector2(148, UiScale.BUTTON_SM)
	_style_btn(_title_btn_news, Color(1.0, 0.973, 0.933, 0.96), Color(0.776, 0.612, 0.427), dark_ink)
	_title_btn_news.pressed.connect(func():
		_unlock_audio()
		_play_sfx(_wav_click)
		_open_whats_new_modal()
	)
	br_info.add_child(ver_pill)
	br_info.add_child(_title_btn_news)
	_title_wrap.add_child(br_info)
	hud.add_child(_title_wrap)

func _title_camera_pose() -> Dictionary:
	var vp := _effective_window_size()
	var portrait := vp.x < vp.y
	var base := player.position + (Vector3(0.40, 1.58, 3.35) if portrait else Vector3(1.62, 1.82, 2.88))
	var target := player.position + (Vector3(0.0, 0.92, -0.08) if portrait else Vector3(-0.95, 0.78, 0.18))
	return {"position": base, "target": target}

func _update_title_camera(delta: float) -> void:
	if player == null or cam == null:
		return
	_title_camera_t += delta
	var pose := _title_camera_pose()
	var base: Vector3 = pose["position"]
	var target: Vector3 = pose["target"]
	var sway := Vector3.ZERO
	if not _reduce_motion_enabled():
		sway = Vector3(
			sin(_title_camera_t * 0.21) * 0.035,
			sin(_title_camera_t * 0.17) * 0.012,
			cos(_title_camera_t * 0.19) * 0.028
		)
	cam.position = cam.position.lerp(base + sway, minf(1.0, delta * 2.6))
	cam.look_at(target, Vector3.UP)
	cam.fov = TITLE_FOV

func _open_title_screen() -> void:
	if _title_wrap == null:
		return
	_home_idle_seconds = 0.0
	_home_hero_blend = 0.0
	_conversation_camera_npc = null
	_conversation_camera_until_msec = 0
	_conversation_camera_blend = 0.0
	_title_wrap.visible = true
	if not _title_entrance_played and _capture_path == "" and not _smoke_mode:
		_title_entrance_played = true
		_title_wrap.modulate.a = 0.0
		var entrance := create_tween()
		entrance.set_trans(Tween.TRANS_SINE).set_ease(Tween.EASE_OUT)
		entrance.tween_property(_title_wrap, "modulate:a", 1.0, 0.50)
		var wave_timer := create_tween()
		wave_timer.tween_interval(0.38)
		wave_timer.tween_callback(func():
			if _title_wrap != null and _title_wrap.visible and player != null and player.has_method("play_wave"):
				player.play_wave()
		)
	else:
		_title_wrap.modulate.a = 1.0
	if _onboarding_wrap != null:
		_onboarding_wrap.visible = false
	var has_save := bool(_save.get("onboarding_done", false))
	_title_btn_continue.visible = has_save
	_title_btn_continue.text = _t("Lanjutkan (Hari %d)" % int(_save.get("day", 1)), "Continue (Day %d)" % int(_save.get("day", 1)))
	_title_btn_new.text = _t("Mulai Baru", "New Game")
	if has_save:
		_style_btn(_title_btn_new, Color(1.0, 1.0, 1.0), Color(0.84, 0.74, 0.62), Color(0.176, 0.129, 0.094))
		call_deferred("_defer_grab_focus", _title_btn_continue)
	else:
		_style_btn(_title_btn_new, Color(0.176, 0.478, 0.325), Color(0.145, 0.396, 0.271), Color(1.0, 1.0, 1.0))
		call_deferred("_defer_grab_focus", _title_btn_new)
	_title_btn_slots.text = _t("Muat Save (3 Slot)", "Load Save (3 Slots)")
	_title_btn_settings.text = _t("Pengaturan", "Settings")
	_title_btn_news.text = _t("Info Terbaru", "What's New")
	_title_camera_t = 0.0
	var title_pose := _title_camera_pose()
	var title_position: Vector3 = title_pose["position"]
	var title_target: Vector3 = title_pose["target"]
	cam.position = title_position
	cam.look_at(title_target, Vector3.UP)
	cam.fov = TITLE_FOV
	_apply_mobile_safe_area()
	_refresh_hud()
	_sync_ambient_audio()

func _open_save_slots_modal() -> void:
	_title_was_active_before_modal = (_title_wrap != null and _title_wrap.visible)
	if _title_wrap != null:
		_title_wrap.visible = false
	_clear_modal()
	_modal_title.text = _t("Pilih Slot Simpanan (3 Slot)", "Choose Save Slot (3 Slots)")
	for entry in SaveStore.list_save_slots(_loc()):
		var slot_idx := int(entry.get("slot", 1))
		var row := HBoxContainer.new()
		row.add_theme_constant_override("separation", UiScale.SPACE_2)
		var btn := Button.new()
		btn.set_meta("skip_auto_style", true)
		btn.size_flags_horizontal = Control.SIZE_EXPAND_FILL
		if bool(entry.get("exists", false)) and bool(entry.get("onboarding_done", false)):
			btn.text = "Slot %d · %s · %s %d · Lv.%d · %s" % [
				slot_idx, String(entry["player_name"]), _t("Hari", "Day"), int(entry["day"]),
				int(entry["level"]), I18n.format_balance(int(entry["balance_rp"]), _loc())
			]
			_style_btn(btn, Color(0.176, 0.478, 0.325), Color(0.145, 0.396, 0.271), Color(1.0, 1.0, 1.0))
		else:
			btn.text = _t("Slot %d · Kosong (Buat Baru)" % slot_idx, "Slot %d · Empty (Start New)" % slot_idx)
			_style_btn(btn, Color(1.0, 1.0, 1.0), Color(0.84, 0.74, 0.62), Color(0.176, 0.129, 0.094))
		btn.pressed.connect(func():
			_active_slot = slot_idx
			_save = SaveStore.load_from_slot(_active_slot)
			_modal_backdrop.visible = false
			if _title_wrap != null:
				_title_wrap.visible = false
			if bool(_save.get("onboarding_done", false)):
				_enter_home_mode()
				_sync_player_outfit()
				_refresh_hud()
			else:
				_open_onboarding()
				_refresh_hud()
		)
		row.add_child(btn)
		if SaveStore.should_show_slot_delete(entry):
			var del_b := Button.new()
			del_b.set_meta("skip_auto_style", true)
			var is_arm := _confirm_delete_slot == slot_idx
			del_b.custom_minimum_size = Vector2(96, UiScale.BUTTON_SM)
			del_b.set_meta("skip_autowrap", true)
			del_b.text = _t("Yakin Hapus?" if is_arm else "Hapus", "Confirm Del?" if is_arm else "Delete")
			_style_btn(del_b, Color(0.76, 0.16, 0.16) if is_arm else Color(0.690, 0.243, 0.165), Color(0.58, 0.12, 0.12), Color(1.0, 1.0, 1.0))
			del_b.pressed.connect(func():
				if _confirm_delete_slot != slot_idx:
					_confirm_delete_slot = slot_idx
					call_deferred("_open_save_slots_modal")
					return
				_confirm_delete_slot = 0
				SaveStore.delete_slot(slot_idx)
				if slot_idx == _active_slot:
					_save = SaveStore.load_from_slot(_active_slot)
				call_deferred("_open_save_slots_modal")
			)
			row.add_child(del_b)
		_modal_list.add_child(row)
	_show_modal()

func _open_whats_new_modal() -> void:
	_title_was_active_before_modal = (_title_wrap != null and _title_wrap.visible)
	if _title_wrap != null:
		_title_wrap.visible = false
	_clear_modal()
	_modal_title.text = _t("Info Terbaru — Versi %s HD" % AppInfo.VERSION_DISPLAY, "What's New — Version %s HD" % AppInfo.VERSION_DISPLAY)
	var wn_card := PanelContainer.new()
	wn_card.add_theme_stylebox_override("panel", _make_box(Color(1.0, 1.0, 1.0), Color(0.898, 0.831, 0.745), UiScale.RADIUS_MD, UiScale.SPACE_4, UiScale.SPACE_3))
	var wn_v := VBoxContainer.new()
	wn_v.add_theme_constant_override("separation", UiScale.SPACE_2)
	for line in [
		_t("• Potret 3D Cycles & Ikon Bergambar di seluruh menu dan HP Sari.", "• 3D Cycles Portraits & Illustrated Icons across HUD and Smartphone OS."),
		_t("• Bank Desaku dengan target kiriman kampung & batas waktu Hari ke-10.", "• Bank Desaku with family remittance goal & Day-10 deadline."),
		_t("• Toko Belanja Perlengkapan + Kurir Pengantar + Catatan Kasbon.", "• Supply Shop + Live Courier Delivery Countdown + Debt Ledger."),
		_t("• Musholla kampung, zebra cross, dan detail dapur Cluster Elite.", "• Neighborhood Musholla, zebra crossing, and rich kitchen clutter."),
	]:
		var lbl := Label.new()
		lbl.autowrap_mode = TextServer.AUTOWRAP_WORD_SMART
		lbl.text = line
		lbl.add_theme_font_size_override("font_size", UiScale.TYPE_BODY)
		lbl.add_theme_color_override("font_color", Color(0.176, 0.129, 0.094))
		wn_v.add_child(lbl)
	wn_card.add_child(wn_v)
	_modal_list.add_child(wn_card)
	_show_modal()

func _build_dialogue_bar() -> void:
	_dialogue_bar = PanelContainer.new()
	_dialogue_bar.visible = false
	_dialogue_bar.anchor_left = 0.5
	_dialogue_bar.anchor_right = 0.5
	_dialogue_bar.anchor_top = 1.0
	_dialogue_bar.anchor_bottom = 1.0
	_dialogue_bar.offset_left = -520
	_dialogue_bar.offset_right = 520
	_dialogue_bar.offset_top = -132
	_dialogue_bar.offset_bottom = 0
	_dialogue_bar.add_theme_stylebox_override("panel", _make_box(Color(1.0, 0.973, 0.933, 0.97), Color(0.776, 0.612, 0.427, 0.98), UiScale.RADIUS_LG, UiScale.SPACE_5, UiScale.SPACE_3))
	var hbox := HBoxContainer.new()
	hbox.add_theme_constant_override("separation", UiScale.SPACE_4)

	_dlg_portrait_wrap = PanelContainer.new()
	_dlg_portrait_wrap.custom_minimum_size = Vector2(96, 96)
	_dlg_portrait_wrap.add_theme_stylebox_override("panel", _make_box(Color(0.965, 0.925, 0.867), Color(0.776, 0.612, 0.427), UiScale.RADIUS_MD, UiScale.SPACE_1, UiScale.SPACE_1))
	var p_over := Control.new()
	p_over.custom_minimum_size = Vector2(90, 90)
	_dlg_portrait = TextureRect.new()
	_dlg_portrait.set_anchors_preset(Control.PRESET_FULL_RECT)
	_dlg_portrait.expand_mode = TextureRect.EXPAND_IGNORE_SIZE
	_dlg_portrait.stretch_mode = TextureRect.STRETCH_KEEP_ASPECT_COVERED
	p_over.add_child(_dlg_portrait)
	_dlg_portrait_wrap.add_child(p_over)

	var tv := VBoxContainer.new()
	tv.size_flags_horizontal = Control.SIZE_EXPAND_FILL
	tv.add_theme_constant_override("separation", UiScale.SPACE_2)
	var spk_row := HBoxContainer.new()
	spk_row.add_theme_constant_override("separation", UiScale.SPACE_2)
	_dlg_speaker = Label.new()
	_dlg_speaker.add_theme_font_size_override("font_size", UiScale.TYPE_LABEL)
	_dlg_speaker.add_theme_color_override("font_color", Color(0.118, 0.420, 0.259))
	_dlg_phone_badge = Label.new()
	_dlg_phone_badge.text = _t("TELP", "CALL")
	_dlg_phone_badge.add_theme_stylebox_override("normal", _make_box(Color(0.176, 0.478, 0.325), Color(0.145, 0.396, 0.271), UiScale.RADIUS_SM, UiScale.SPACE_2, UiScale.SPACE_1))
	_dlg_phone_badge.add_theme_font_size_override("font_size", UiScale.TYPE_CAPTION)
	_dlg_phone_badge.add_theme_color_override("font_color", Color(1, 1, 1))
	spk_row.add_child(_dlg_speaker)
	spk_row.add_child(_dlg_phone_badge)
	_dlg_body = Label.new()
	_dlg_body.accessibility_live = ArtAccessibility.ACCESSIBILITY_LIVE_POLITE
	_dlg_body.autowrap_mode = TextServer.AUTOWRAP_WORD_SMART
	_dlg_body.add_theme_font_size_override("font_size", UiScale.TYPE_LABEL)
	_dlg_body.add_theme_color_override("font_color", Color(0.176, 0.129, 0.094))
	_dlg_next = Label.new()
	_dlg_next.horizontal_alignment = HORIZONTAL_ALIGNMENT_RIGHT
	_dlg_next.add_theme_font_size_override("font_size", UiScale.TYPE_BODY)
	_dlg_next.add_theme_color_override("font_color", Color(0.541, 0.322, 0.118))
	tv.add_child(spk_row)
	tv.add_child(_dlg_body)
	tv.add_child(_dlg_next)

	hbox.add_child(_dlg_portrait_wrap)
	hbox.add_child(tv)
	var click_btn := Button.new()
	click_btn.accessibility_name = _t("Lanjutkan dialog", "Continue dialogue")
	click_btn.accessibility_description = _t("Membaca dan melanjutkan baris cerita.", "Reads and advances the story line.")
	click_btn.flat = true
	click_btn.set_anchors_preset(Control.PRESET_FULL_RECT)
	click_btn.add_theme_stylebox_override("normal", StyleBoxEmpty.new())
	click_btn.add_theme_stylebox_override("hover", StyleBoxEmpty.new())
	click_btn.add_theme_stylebox_override("pressed", StyleBoxEmpty.new())
	click_btn.pressed.connect(_advance_dialogue)
	_dialogue_bar.add_child(hbox)
	_dialogue_bar.add_child(click_btn)
	hud.add_child(_dialogue_bar)

func _start_intro_cutscene() -> void:
	_dlg_queue = WishlistStory.get_intro_cutscene_beats(String(_save.get("player_name", "Mbak Sari")), _loc())
	_dlg_on_done = func():
		if not bool(_save.get("guide_seen", false)):
			_open_guide_modal(0)
	_advance_dialogue()

func _advance_dialogue() -> void:
	if _dlg_queue.is_empty():
		if _dialogue_bar != null:
			_dialogue_bar.visible = false
		_refresh_hud()
		if _dlg_on_done.is_valid():
			var cb := _dlg_on_done
			_dlg_on_done = Callable()
			cb.call()
		return
	var beat: Dictionary = _dlg_queue.pop_front()
	var is_ph := bool(beat.get("phone", false))
	var spk_id := String(beat.get("speaker_id", "player"))
	_dlg_phone_badge.visible = is_ph
	_dlg_portrait.texture = _get_player_portrait_tex("happy") if spk_id == "player" else Portraits.get_portrait(spk_id, "happy")
	_dlg_speaker.text = String(beat.get("speaker", ""))
	_dlg_body.text = String(beat.get("text", ""))
	_dlg_body.accessibility_name = (_dlg_speaker.text + ": " if _dlg_speaker.text != "" else "") + _dlg_body.text
	_speak_ui(_dlg_body.accessibility_name)
	_refresh_dialogue_hint()
	_dialogue_bar.visible = true
	if is_ph:
		_play_sfx(_wav_ring)
	_refresh_hud()
	if _dialogue_bar.visible:
		var dialogue_vp := get_viewport()
		if dialogue_vp != null:
			dialogue_vp.gui_release_focus()

func _open_guide_modal(guide_idx: int = 0) -> void:
	var guides := WishlistStory.get_onboarding_guides(_save, _loc())
	if guide_idx >= guides.size():
		_save["guide_seen"] = true
		SaveStore.save_to_slot(_save, _active_slot)
		_modal_backdrop.visible = false
		_refresh_hud()
		return
	var g: Dictionary = guides[guide_idx]
	_clear_modal()
	_modal_title.text = "%s · %s" % [String(g["step_label"]), String(g["title"])]

	var bank_card := PanelContainer.new()
	bank_card.add_theme_stylebox_override("panel", _make_box(Color(0.122, 0.357, 0.243), Color(0.471, 0.690, 0.557), UiScale.RADIUS_LG, UiScale.SPACE_4, UiScale.SPACE_4))
	var pb_cols := GridContainer.new()
	pb_cols.columns = 2
	pb_cols.add_theme_constant_override("h_separation", UiScale.SPACE_4)
	pb_cols.add_theme_constant_override("v_separation", UiScale.SPACE_2)

	var left_v := VBoxContainer.new()
	left_v.size_flags_horizontal = Control.SIZE_EXPAND_FILL
	left_v.alignment = BoxContainer.ALIGNMENT_CENTER
	left_v.add_theme_constant_override("separation", UiScale.SPACE_1)
	var bh := Label.new()
	bh.text = String(g["card_header"])
	bh.add_theme_font_size_override("font_size", UiScale.TYPE_CAPTION)
	bh.add_theme_color_override("font_color", Color(0.808, 0.922, 0.847))
	var bb := Label.new()
	bb.autowrap_mode = TextServer.AUTOWRAP_WORD_SMART
	bb.text = String(g["card_balance"])
	bb.add_theme_font_size_override("font_size", UiScale.TYPE_TITLE)
	bb.add_theme_color_override("font_color", Color(1.0, 0.98, 0.94))
	left_v.add_child(bh)
	left_v.add_child(bb)

	var right_box := PanelContainer.new()
	right_box.size_flags_horizontal = Control.SIZE_EXPAND_FILL
	right_box.add_theme_stylebox_override("panel", _make_box(Color(0.086, 0.263, 0.176), Color(0.471, 0.690, 0.557, 0.45), UiScale.RADIUS_MD, UiScale.SPACE_3, UiScale.SPACE_3))
	var rv := VBoxContainer.new()
	rv.add_theme_constant_override("separation", UiScale.SPACE_1)
	var gt := Label.new()
	gt.autowrap_mode = TextServer.AUTOWRAP_WORD_SMART
	gt.text = String(g["goal_title"])
	gt.add_theme_font_size_override("font_size", UiScale.TYPE_BODY)
	gt.add_theme_color_override("font_color", Color(1.0, 0.882, 0.549))
	var pb_bar := ProgressBar.new()
	pb_bar.custom_minimum_size = Vector2(0, 9)
	pb_bar.show_percentage = false
	var st_rem := WishlistStory.get_remittance_goal_status(_save, _loc())
	var pb_ratio := clampf(float(int(st_rem["sent_rp"])) / maxf(1.0, float(int(st_rem["target_rp"]))), 0.0, 1.0)
	pb_bar.value = (pb_ratio * 100.0) if guide_idx == 0 else (float(int(_save.get("energy", 100))))
	pb_bar.add_theme_stylebox_override("background", _make_box(Color(1.0, 1.0, 1.0, 0.18), Color(0, 0, 0, 0), UiScale.RADIUS_SM, UiScale.SPACE_0, UiScale.SPACE_0))
	pb_bar.add_theme_stylebox_override("fill", _make_box(Color(0.957, 0.792, 0.392), Color(0, 0, 0, 0), UiScale.RADIUS_SM, UiScale.SPACE_0, UiScale.SPACE_0))
	var gp := Label.new()
	gp.autowrap_mode = TextServer.AUTOWRAP_WORD_SMART
	gp.text = String(g["goal_progress"])
	gp.add_theme_font_size_override("font_size", UiScale.TYPE_BODY)
	gp.add_theme_color_override("font_color", Color(0.925, 0.976, 0.941))
	rv.add_child(gt)
	rv.add_child(pb_bar)
	rv.add_child(gp)
	right_box.add_child(rv)

	pb_cols.add_child(left_v)
	pb_cols.add_child(right_box)
	bank_card.add_child(pb_cols)
	_modal_list.add_child(bank_card)

	var body := Label.new()
	body.autowrap_mode = TextServer.AUTOWRAP_WORD_SMART
	body.text = String(g["body"])
	body.add_theme_font_size_override("font_size", UiScale.TYPE_BODY)
	body.add_theme_color_override("font_color", Color(0.176, 0.129, 0.094))
	_modal_list.add_child(body)

	var foot_row := HBoxContainer.new()
	foot_row.size_flags_vertical = Control.SIZE_SHRINK_BEGIN
	foot_row.add_theme_constant_override("separation", UiScale.SPACE_3)
	var cult_g_b := Button.new()
	cult_g_b.set_meta("skip_auto_style", true)
	cult_g_b.set_meta("skip_autowrap", true)
	cult_g_b.size_flags_horizontal = Control.SIZE_EXPAND_FILL
	cult_g_b.custom_minimum_size = Vector2(0, UiScale.BUTTON_SM)
	cult_g_b.text = _t("Catatan Budaya Indonesia", "Indonesian Cultural Notes")
	_style_btn(cult_g_b, Color(0.937, 0.890, 0.824), Color(0.776, 0.612, 0.427), Color(0.290, 0.208, 0.145))
	cult_g_b.pressed.connect(func(): call_deferred("_open_cultural_notes_modal"))
	var next_b := Button.new()
	next_b.set_meta("skip_auto_style", true)
	next_b.set_meta("skip_autowrap", true)
	next_b.size_flags_horizontal = Control.SIZE_EXPAND_FILL
	next_b.custom_minimum_size = Vector2(0, UiScale.BUTTON_SM)
	next_b.text = _t("Lanjut (2/2) →" if guide_idx == 0 else "Mengerti, Mulai!", "Next (2/2) →" if guide_idx == 0 else "Got it, Let's Go!")
	_style_btn(next_b, Color(0.176, 0.478, 0.325), Color(0.145, 0.396, 0.271), Color(1.0, 1.0, 1.0))
	next_b.pressed.connect(func(): _open_guide_modal(guide_idx + 1))
	foot_row.add_child(cult_g_b)
	foot_row.add_child(next_b)
	_modal_list.add_child(foot_row)
	_show_modal()
	if _btn_modal_close != null:
		_btn_modal_close.visible = false
	call_deferred("_defer_grab_focus", next_b)

func _build_spotlight_overlay() -> void:
	_spotlight_wrap = Control.new()
	_spotlight_wrap.visible = false
	_spotlight_wrap.set_anchors_preset(Control.PRESET_FULL_RECT)
	_spotlight_wrap.mouse_filter = Control.MOUSE_FILTER_IGNORE

	_spotlight_ring = Panel.new()
	_spotlight_ring.mouse_filter = Control.MOUSE_FILTER_IGNORE
	_spotlight_ring.add_theme_stylebox_override("panel", _make_box(Color(0, 0, 0, 0), Color(0.98, 0.84, 0.24, 0.98), UiScale.RADIUS_LG, UiScale.SPACE_0, UiScale.SPACE_0))
	_spotlight_wrap.add_child(_spotlight_ring)

	var hand_badge := PanelContainer.new()
	hand_badge.mouse_filter = Control.MOUSE_FILTER_IGNORE
	hand_badge.custom_minimum_size = Vector2(56, UiScale.BUTTON_LG)
	hand_badge.size = Vector2(56, 56)
	hand_badge.add_theme_stylebox_override("panel", _make_box(Color(1.0, 0.973, 0.933, 0.96), Color(0.776, 0.612, 0.427, 0.98), UiScale.RADIUS_PILL, UiScale.SPACE_2, UiScale.SPACE_2))
	var hand_tex := TextureRect.new()
	hand_tex.mouse_filter = Control.MOUSE_FILTER_IGNORE
	hand_tex.flip_v = true
	hand_tex.modulate = Color(0.176, 0.478, 0.325, 1.0)
	hand_tex.expand_mode = TextureRect.EXPAND_IGNORE_SIZE
	hand_tex.stretch_mode = TextureRect.STRETCH_KEEP_ASPECT_CENTERED
	hand_tex.texture = Portraits.get_ui_icon("icon_hand_pointer")
	hand_badge.add_child(hand_tex)
	_spotlight_hand = hand_badge
	_spotlight_wrap.add_child(_spotlight_hand)

	_spotlight_card = PanelContainer.new()
	_spotlight_card.add_theme_stylebox_override("panel", _make_box(Color(1.0, 0.973, 0.933, 0.98), Color(0.776, 0.612, 0.427), UiScale.RADIUS_LG, UiScale.SPACE_4, UiScale.SPACE_3))
	var sv := VBoxContainer.new()
	sv.add_theme_constant_override("separation", UiScale.SPACE_2)
	_spotlight_title = Label.new()
	_spotlight_title.add_theme_font_size_override("font_size", UiScale.TYPE_BODY)
	_spotlight_title.add_theme_color_override("font_color", Color(0.541, 0.322, 0.118))
	_spotlight_body = Label.new()
	_spotlight_body.autowrap_mode = TextServer.AUTOWRAP_WORD_SMART
	_spotlight_body.custom_minimum_size = Vector2(230, 0)
	_spotlight_body.add_theme_font_size_override("font_size", UiScale.TYPE_BODY)
	_spotlight_body.add_theme_color_override("font_color", Color(0.176, 0.129, 0.094))
	var btn_r := HBoxContainer.new()
	btn_r.add_theme_constant_override("separation", UiScale.SPACE_2)
	_spotlight_btn_ok = Button.new()
	_style_btn(_spotlight_btn_ok, Color(0.176, 0.478, 0.325), Color(0.145, 0.396, 0.271), Color(1.0, 1.0, 1.0))
	_spotlight_btn_ok.pressed.connect(func():
		_save = WishlistStory.advance_tutorial(_save)
		SaveStore.save_to_slot(_save, _active_slot)
		_refresh_spotlight()
	)
	_spotlight_btn_skip = Button.new()
	_style_btn(_spotlight_btn_skip, Color(0.937, 0.890, 0.824), Color(0.84, 0.74, 0.62), Color(0.361, 0.263, 0.188))
	_spotlight_btn_skip.pressed.connect(func():
		_save = WishlistStory.advance_tutorial(_save, 4)
		SaveStore.save_to_slot(_save, _active_slot)
		_refresh_spotlight()
	)
	btn_r.add_child(_spotlight_btn_ok)
	btn_r.add_child(_spotlight_btn_skip)
	sv.add_child(_spotlight_title)
	sv.add_child(_spotlight_body)
	sv.add_child(btn_r)
	_spotlight_card.add_child(sv)
	_spotlight_wrap.add_child(_spotlight_card)
	_spotlight_wrap.move_child(_spotlight_hand, _spotlight_wrap.get_child_count() - 1)
	hud.add_child(_spotlight_wrap)

func _refresh_spotlight() -> void:
	if _spotlight_wrap == null:
		return
	var blocked := (_title_wrap != null and _title_wrap.visible) or (_onboarding_wrap != null and _onboarding_wrap.visible) or (_modal_backdrop != null and _modal_backdrop.visible) or (_dialogue_bar != null and _dialogue_bar.visible) or (_phone_os_wrap != null and _phone_os_wrap.visible) or (_in_shift and bool(_call_state.get("active_call", false))) or not bool(_save.get("onboarding_done", false)) or not bool(_save.get("guide_seen", false)) or _capture_path != ""
	var step := int(_save.get("tutorial_step", 0))
	if blocked or step >= 4:
		_spotlight_wrap.visible = false
		return
	var steps := Progression.get_spotlight_tutorial_steps(_loc())
	if step < 0 or step >= steps.size():
		_spotlight_wrap.visible = false
		return
	var st: Dictionary = steps[step]
	var tgt_ctrl: Control = _btn_shift
	match String(st["target"]):
		"tasks":
			tgt_ctrl = _tasks_card if (_tasks_card != null and _tasks_card.visible) else _btn_shift
		"phone":
			tgt_ctrl = _btn_phone
		"upgrade":
			tgt_ctrl = _btn_kos
		_:
			tgt_ctrl = _btn_shift
	if tgt_ctrl == null:
		_spotlight_target_ctrl = null
		_spotlight_wrap.visible = false
		return
	_spotlight_target_ctrl = tgt_ctrl
	_spotlight_title.text = String(st["title"])
	_spotlight_body.text = String(st["text"])
	_spotlight_btn_ok.text = _t("Mengerti", "Got it")
	_spotlight_btn_skip.text = _t("Lewati", "Skip")
	_spotlight_wrap.visible = true
	_position_spotlight_widgets()
	call_deferred("_position_spotlight_widgets")

func _position_spotlight_widgets() -> void:
	if _spotlight_wrap == null or not _spotlight_wrap.visible or _spotlight_target_ctrl == null or not is_instance_valid(_spotlight_target_ctrl):
		return
	var r := _spotlight_target_ctrl.get_global_rect().grow(6.0)
	var vp := get_viewport().get_visible_rect().size
	_spotlight_ring.position = r.position
	_spotlight_ring.size = r.size
	_spotlight_hand_base_pos = Vector2(clampf(r.position.x + r.size.x * 0.5 - 28.0, 8.0, vp.x - 64.0), clampf(r.position.y - 62.0, 8.0, vp.y - 64.0))
	_spotlight_hand.size = Vector2(56, 56)
	_spotlight_hand.position = _spotlight_hand_base_pos
	var card_w := 268.0
	var card_x := clampf(r.position.x - card_w + 24.0, 14.0, vp.x - card_w - 14.0)
	var card_y := clampf(r.position.y - 262.0, 56.0, vp.y - 210.0)
	_spotlight_card.position = Vector2(card_x, card_y)

func _build_courier_toast() -> void:
	_courier_toast = PanelContainer.new()
	_courier_toast.visible = false
	_courier_toast.set_anchors_preset(Control.PRESET_BOTTOM_LEFT)
	_courier_toast.offset_left = 128
	_courier_toast.offset_bottom = -16
	_courier_toast.offset_top = -86
	_courier_toast.add_theme_stylebox_override("panel", _make_box(Color(1.0, 0.973, 0.933, 0.96), Color(0.776, 0.612, 0.427, 0.96), UiScale.RADIUS_MD, UiScale.SPACE_3, UiScale.SPACE_2))
	var h := HBoxContainer.new()
	h.add_theme_constant_override("separation", UiScale.SPACE_2)
	var ic := TextureRect.new()
	ic.custom_minimum_size = Vector2(UiScale.ICON_LG, UiScale.ICON_LG)
	ic.expand_mode = TextureRect.EXPAND_IGNORE_SIZE
	ic.stretch_mode = TextureRect.STRETCH_KEEP_ASPECT_CENTERED
	ic.texture = Portraits.get_ui_icon("icon_courier_box")
	var v := VBoxContainer.new()
	v.add_theme_constant_override("separation", UiScale.SPACE_1)
	_courier_lbl = Label.new()
	_courier_lbl.add_theme_font_size_override("font_size", UiScale.TYPE_CAPTION)
	_courier_lbl.add_theme_color_override("font_color", Color(0.176, 0.129, 0.094))
	_courier_bar = ProgressBar.new()
	_courier_bar.custom_minimum_size = Vector2(150, 8)
	_courier_bar.show_percentage = false
	_style_bar(_courier_bar, Color(0.176, 0.478, 0.325), Color(0.918, 0.878, 0.816))
	v.add_child(_courier_lbl)
	v.add_child(_courier_bar)
	_courier_claim_btn = Button.new()
	_style_btn(_courier_claim_btn, Color(0.176, 0.478, 0.325), Color(0.145, 0.396, 0.271), Color(1.0, 1.0, 1.0))
	_courier_claim_btn.pressed.connect(func():
		var orders: Array = _save.get("courier_orders", [])
		for o in orders:
			if typeof(o) == TYPE_DICTIONARY and float(o.get("remaining_s", 1.0)) <= 0.01:
				var cl := Progression.claim_courier_delivery(_save, String(o["id"]))
				if bool(cl["ok"]):
					_save = cl["save"]
					SaveStore.save_to_slot(_save, _active_slot)
					_play_sfx(_wav_fanfare)
					_show_toast(_t("Paket kurir tiba! +%d Energi, +%d%% Semangat!" % [int(cl["energy_gain"]), int(cl["mood_gain"])], "Courier parcel arrived! +%d Energy, +%d%% Mood!" % [int(cl["energy_gain"]), int(cl["mood_gain"])]), "kurir_paket", "happy")
					_refresh_hud()
				break
	)
	h.add_child(ic)
	h.add_child(v)
	h.add_child(_courier_claim_btn)
	_courier_toast.add_child(h)
	hud.add_child(_courier_toast)

func _refresh_courier_toast() -> void:
	if _courier_toast == null:
		return
	if _photo_mode:
		_courier_toast.visible = false
		return
	var ui_cover := _practice_active or (_title_wrap != null and _title_wrap.visible) or (_onboarding_wrap != null and _onboarding_wrap.visible) or (_dialogue_bar != null and _dialogue_bar.visible) or (_modal_backdrop != null and _modal_backdrop.visible) or (_phone_os_wrap != null and _phone_os_wrap.visible)
	var orders: Array = _save.get("courier_orders", [])
	if ui_cover or orders.is_empty():
		_courier_toast.visible = false
		return
	var ord: Dictionary = orders[0]
	var rem := float(ord.get("remaining_s", 0.0))
	_courier_toast.visible = true
	if rem <= 0.01:
		_courier_lbl.text = _t("Kurir tiba: %s!" % String(ord.get("label_id", "Paket")), "Courier arrived: %s!" % String(ord.get("label_en", "Pack")))
		_courier_bar.value = 100.0
		_courier_claim_btn.visible = true
		_courier_claim_btn.text = _t("Ambil!", "Claim!")
	else:
		_courier_lbl.text = _t("Kurir mengantar... %d dtk" % int(ceilf(rem)), "Courier arriving... %ds" % int(ceilf(rem)))
		_courier_bar.value = clampf((16.0 - rem) / 16.0 * 100.0, 0.0, 100.0)
		_courier_claim_btn.visible = false

func _emote_options() -> Array:
	return [
		{"anim": "Wave", "label": _t("Melambai", "Wave"), "icon": "wave"},
		{"anim": "Celebrate", "label": _t("Sorak", "Cheer"), "icon": "cheer"},
		{"anim": "Talk", "label": _t("Bicara", "Talk"), "icon": "talk"},
		{"anim": "Jump", "label": _t("Lompat", "Jump"), "icon": "jump"},
	]

func _can_open_emote_wheel() -> bool:
	if _smoke_mode or _is_sleeping or _photo_mode or _emote_open or _emote_wheel == null or player == null:
		return false
	if _practice_active:
		return false
	if _in_shift and bool(_call_state.get("active_call", false)):
		return false
	if _title_wrap != null and _title_wrap.visible:
		return false
	if _onboarding_wrap != null and _onboarding_wrap.visible:
		return false
	if _dialogue_bar != null and _dialogue_bar.visible:
		return false
	if _phone_os_wrap != null and _phone_os_wrap.visible:
		return false
	if _modal_backdrop != null and _modal_backdrop.visible:
		return false
	if _spotlight_wrap != null and _spotlight_wrap.visible:
		return false
	if _tutorial_panel != null and _tutorial_panel.visible:
		return false
	if _call_banner != null and _call_banner.visible:
		return false
	if player.movement_locked or bool(player._busy_cleaning):
		return false
	return true

func _open_emote_wheel() -> void:
	if not _can_open_emote_wheel():
		return
	_emote_wheel.call(
		"configure",
		_emote_options(),
		_t("Gerak & Gaya", "Emotes & Poses"),
		_t("Panah/D-pad: pilih · Enter/A: mainkan · ketuk luar / Esc / B: tutup", "Arrows/D-pad select · Enter/A play · tap outside / Esc / B closes"),
		_t("Gaya", "Emote")
	)
	_emote_was_movement_locked = player.movement_locked
	_emote_open = true
	player.movement_locked = true
	player.pause_for_ui()
	_emote_wheel.call("show_wheel")
	_play_sfx(_wav_click)
	_refresh_hud()

func _close_emote_wheel() -> void:
	if not _emote_open:
		return
	_emote_open = false
	if _emote_wheel != null:
		_emote_wheel.call("close")
	if player != null:
		player.movement_locked = _emote_was_movement_locked
	var vp := get_viewport()
	if vp != null:
		vp.gui_release_focus()
	_refresh_hud()

func _on_emote_chosen(anim_name: String) -> void:
	if not _emote_open:
		return
	_close_emote_wheel()
	if player == null or not player.play_emote(anim_name):
		return
	_react_nearby_npcs(anim_name)
	if anim_name == "Celebrate":
		_play_sfx(_wav_coin)
		_burst_chore_sparkles(player.position)
	else:
		_play_sfx(_wav_click)
	_refresh_hud()

func _react_nearby_npcs(player_anim_name: String) -> void:
	if player == null or _smoke_mode:
		return
	var candidates: Array = []
	for raw_list in [_street_npcs_data, _shift_npcs_data]:
		if not (raw_list is Array):
			continue
		for raw_npc in raw_list:
			if not (raw_npc is Dictionary):
				continue
			var npc: Dictionary = raw_npc
			var node_val: Variant = npc.get("node", null)
			if not (node_val is Node3D) or not is_instance_valid(node_val):
				continue
			var node := node_val as Node3D
			if not node.is_visible_in_tree():
				continue
			var dist := node.global_position.distance_to(player.global_position)
			if dist > float(EmoteReactions.REACT_RADIUS):
				continue
			var ap_val: Variant = npc.get("anim_player", null)
			if not (ap_val is AnimationPlayer) or not is_instance_valid(ap_val):
				continue
			if int(npc.get("gesture_until_msec", 0)) > Time.get_ticks_msec() + 160:
				continue
			candidates.append({"npc": npc, "node": node, "ap": ap_val, "dist": dist})
	candidates.sort_custom(func(a, b): return float(a["dist"]) < float(b["dist"]))
	var reacted := 0
	for raw_candidate in candidates:
		if reacted >= int(EmoteReactions.MAX_REACTORS):
			break
		var candidate: Dictionary = raw_candidate
		var npc: Dictionary = candidate["npc"]
		var node: Node3D = candidate["node"]
		var ap: AnimationPlayer = candidate["ap"]
		if not is_instance_valid(node) or not is_instance_valid(ap):
			continue
		var clip := String(EmoteReactions.pick_clip(player_anim_name, ap.get_animation_list()))
		if clip == "":
			continue
		var now := Time.get_ticks_msec()
		var until := now + int(ceil(ap.get_animation(clip).length * 1000.0))
		npc["gesture_until_msec"] = until
		npc["reaction_until_msec"] = until
		ap.speed_scale = 1.0
		ap.play(clip, 0.18)
		var npc_pos := node.global_position
		var to_player := player.global_position - npc_pos
		to_player.y = 0.0
		if to_player.length_squared() > 0.0025:
			node.rotation.y = atan2(to_player.x, to_player.z)
		var pop_text := String(EmoteReactions.reaction_text(player_anim_name, _loc()))
		if pop_text != "":
			_spawn_float_popup(npc_pos + Vector3(0.0, 1.95, 0.0), pop_text, Color(0.99, 0.90, 0.58))
		var speaker_id := String(npc.get("id", ""))
		if speaker_id != "":
			_play_voice_bark(speaker_id, "happy")
		reacted += 1

func _try_ambient_small_talk() -> float:
	if (_world_mode != "street" and _world_mode != "market" and _world_mode != "hall" and _world_mode != "warung") or _photo_mode or _is_sleeping or _practice_active or _emote_open or player == null:
		return 2.0
	if _title_wrap != null and _title_wrap.visible:
		return 2.0
	if _onboarding_wrap != null and _onboarding_wrap.visible:
		return 2.0
	if _dialogue_bar != null and _dialogue_bar.visible:
		return 2.0
	if _phone_os_wrap != null and _phone_os_wrap.visible:
		return 2.0
	if _modal_backdrop != null and _modal_backdrop.visible:
		return 2.0
	if _tutorial_panel != null and _tutorial_panel.visible:
		return 2.0
	if _spotlight_wrap != null and _spotlight_wrap.visible:
		return 2.0
	if _call_banner != null and _call_banner.visible:
		return 2.0
	if _conversation_camera_npc != null or Time.get_ticks_msec() < _conversation_camera_until_msec:
		return 2.0
	if not _float_popups.is_empty():
		return 1.2
	var now := Time.get_ticks_msec()
	var candidates: Array = []
	for raw_npc in _street_npcs_data:
		if not (raw_npc is Dictionary):
			continue
		var npc: Dictionary = raw_npc
		var node_val: Variant = npc.get("node", null)
		if not (node_val is Node3D) or not is_instance_valid(node_val):
			continue
		var node := node_val as Node3D
		if not node.is_visible_in_tree():
			continue
		if node.global_position.distance_to(player.global_position) > 5.2:
			continue
		if cam != null:
			var screen_anchor := node.global_position + Vector3(0.0, 1.9, 0.0)
			if cam.is_position_behind(screen_anchor):
				continue
			var screen_pos := cam.unproject_position(screen_anchor)
			var view_size := get_viewport().get_visible_rect().size
			if screen_pos.x < 150.0 or screen_pos.x > view_size.x - 150.0 or screen_pos.y < 120.0 or screen_pos.y > view_size.y - 120.0:
				continue
		if int(npc.get("gesture_until_msec", 0)) > now or int(npc.get("reaction_until_msec", 0)) > now:
			continue
		var nid := String(npc.get("id", ""))
		if nid == "":
			continue
		candidates.append({"npc": npc, "node": node, "id": nid})
	if candidates.is_empty():
		return 2.5
	var chosen: Dictionary = candidates[randi() % candidates.size()]
	var npc: Dictionary = chosen["npc"]
	var node: Node3D = chosen["node"]
	var npc_id := String(chosen["id"])
	var day := int(_save.get("day", 1))
	var minutes := int(_save.get("game_minutes", 360))
	var season := LifeRhythm.get_season(day)
	var avoid := String(_small_talk_last.get(npc_id, ""))
	var line: Dictionary = {}
	match _world_mode:
		"market":
			line = PasarPagi.ambient_line(npc_id, day, minutes, _cur_weather, season, _small_talk_serial, avoid)
		"hall":
			line = BalaiWarga.ambient_line(npc_id, day, minutes, _cur_weather, season, int(_save.get("community_fund_rp", 0)), _small_talk_serial, avoid)
		"warung":
			line = WarungBuTini.ambient_line(day, minutes, _cur_weather, season, int(Progression.get_unpaid_kasbon_total(_save)), _small_talk_serial, avoid)
		_:
			line = NeighborSmallTalk.pick_line(npc_id, minutes, _cur_weather, _small_talk_serial, avoid, season)
	_small_talk_serial += 1
	if line.is_empty():
		return 2.5
	var bubble_text := NeighborSmallTalk.line_text(line, _loc())
	if bubble_text == "":
		return 2.5
	_small_talk_last[npc_id] = String(line.get("key", ""))
	_spawn_speech_bubble(node.global_position + Vector3(0.0, 2.05, 0.0), bubble_text, 3.4)
	_play_voice_bark(npc_id, "neutral")
	return randf_range(11.0, 17.0)

func _set_photo_mode(enabled: bool) -> void:
	_photo_mode = enabled
	_refresh_hud()
	if not enabled:
		_show_toast(_t("Mode Foto ditutup — siap lanjut!", "Photo Mode closed!"))

func _open_confirm_purchase_modal(item_label: String, cost_rp: int, on_confirm: Callable) -> void:
	var pv := Progression.preview_balance_after(_save, cost_rp)
	_clear_modal()
	_modal_title.text = _t("Konfirmasi Pembelian", "Confirm Purchase")
	var info_card := PanelContainer.new()
	info_card.add_theme_stylebox_override("panel", _make_box(Color(1.0, 1.0, 1.0), Color(0.898, 0.831, 0.745), UiScale.RADIUS_MD, UiScale.SPACE_4, UiScale.SPACE_3))
	var iv := VBoxContainer.new()
	iv.add_theme_constant_override("separation", UiScale.SPACE_2)
	var item_l := Label.new()
	item_l.autowrap_mode = TextServer.AUTOWRAP_WORD_SMART
	item_l.text = item_label
	item_l.add_theme_font_size_override("font_size", UiScale.TYPE_LABEL)
	item_l.add_theme_color_override("font_color", Color(0.541, 0.322, 0.118))
	var info := Label.new()
	info.autowrap_mode = TextServer.AUTOWRAP_WORD_SMART
	info.text = "%s: %s\n%s: %s" % [
		_t("Harga", "Amount to pay"), I18n.format_balance(int(pv["cost_rp"]), _loc()),
		_t("Sisa uang setelah beli", "Money left after buying"), I18n.format_balance(int(pv["balance_after"]), _loc()),
	]
	info.add_theme_font_size_override("font_size", UiScale.TYPE_BODY)
	info.add_theme_color_override("font_color", Color(0.176, 0.129, 0.094))
	iv.add_child(item_l)
	iv.add_child(info)
	info_card.add_child(iv)
	_modal_list.add_child(info_card)
	var row := HBoxContainer.new()
	row.add_theme_constant_override("separation", UiScale.SPACE_3)
	var b_no := Button.new()
	b_no.set_meta("skip_auto_style", true)
	b_no.size_flags_horizontal = Control.SIZE_EXPAND_FILL
	b_no.text = _t("Batal", "Cancel")
	_style_btn(b_no, Color(0.937, 0.890, 0.824), Color(0.84, 0.74, 0.62), Color(0.361, 0.263, 0.188))
	b_no.pressed.connect(func():
		_modal_backdrop.visible = false
		_refresh_hud()
	)
	var b_yes := Button.new()
	b_yes.set_meta("skip_auto_style", true)
	b_yes.size_flags_horizontal = Control.SIZE_EXPAND_FILL
	b_yes.text = _t("Ya, Beli", "Yes, Buy")
	b_yes.disabled = not bool(pv["can_afford"])
	_style_btn(b_yes, Color(0.176, 0.478, 0.325), Color(0.145, 0.396, 0.271), Color(1.0, 1.0, 1.0))
	b_yes.pressed.connect(func():
		_modal_backdrop.visible = false
		if on_confirm.is_valid():
			on_confirm.call()
	)
	row.add_child(b_no)
	row.add_child(b_yes)
	_modal_list.add_child(row)
	_show_modal()
	if _btn_modal_close != null:
		_btn_modal_close.visible = false
	call_deferred("_defer_grab_focus", b_yes)

func _build_phone_os_overlay() -> void:
	_phone_os_wrap = ColorRect.new()
	_phone_os_wrap.visible = false
	_phone_os_wrap.color = Color(0.02, 0.03, 0.05, 0.74)
	_phone_os_wrap.set_anchors_preset(Control.PRESET_FULL_RECT)
	var ctr := CenterContainer.new()
	ctr.set_anchors_preset(Control.PRESET_FULL_RECT)

	_phone_os_bezel = PanelContainer.new()
	_phone_os_bezel.custom_minimum_size = Vector2(360, 480)
	_phone_os_bezel.add_theme_stylebox_override("panel", _make_box(Color(0.180, 0.137, 0.114, 0.99), Color(0.620, 0.482, 0.337), UiScale.RADIUS_XL, UiScale.SPACE_3, UiScale.SPACE_3))
	var shell_v := VBoxContainer.new()
	shell_v.add_theme_constant_override("separation", UiScale.SPACE_2)
	var speaker_bar := HBoxContainer.new()
	speaker_bar.alignment = BoxContainer.ALIGNMENT_CENTER
	speaker_bar.add_theme_constant_override("separation", UiScale.SPACE_2)
	var cam_dot := Panel.new()
	cam_dot.custom_minimum_size = Vector2(8, 8)
	cam_dot.add_theme_stylebox_override("panel", _make_box(Color(0.28, 0.22, 0.18), Color(0.54, 0.42, 0.30), UiScale.RADIUS_SM, UiScale.SPACE_0, UiScale.SPACE_0))
	var ear_slot := Panel.new()
	ear_slot.custom_minimum_size = Vector2(46, 5)
	ear_slot.add_theme_stylebox_override("panel", _make_box(Color(0.32, 0.25, 0.20), Color(0, 0, 0, 0), UiScale.RADIUS_SM, UiScale.SPACE_0, UiScale.SPACE_0))
	speaker_bar.add_child(cam_dot)
	speaker_bar.add_child(ear_slot)
	shell_v.add_child(speaker_bar)

	var screen_panel := PanelContainer.new()
	screen_panel.size_flags_vertical = Control.SIZE_EXPAND_FILL
	screen_panel.add_theme_stylebox_override("panel", _make_box(Color(1.0, 0.973, 0.933, 1.0), Color(0.776, 0.612, 0.427, 0.85), UiScale.RADIUS_LG, UiScale.SPACE_3, UiScale.SPACE_3))
	var pv := VBoxContainer.new()
	pv.add_theme_constant_override("separation", UiScale.SPACE_2)

	# Status bar
	var status_pill := PanelContainer.new()
	status_pill.add_theme_stylebox_override("panel", _make_box(Color(0.937, 0.890, 0.824), Color(0.86, 0.78, 0.68), UiScale.RADIUS_PILL, UiScale.SPACE_3, UiScale.SPACE_1))
	var status_row := HBoxContainer.new()
	_phone_os_clock = Label.new()
	_phone_os_clock.size_flags_horizontal = Control.SIZE_EXPAND_FILL
	_phone_os_clock.add_theme_font_size_override("font_size", UiScale.TYPE_BODY)
	_phone_os_clock.add_theme_color_override("font_color", Color(0.176, 0.129, 0.094))
	_phone_os_bal = Label.new()
	_phone_os_bal.add_theme_font_size_override("font_size", UiScale.TYPE_BODY)
	_phone_os_bal.add_theme_color_override("font_color", Color(0.118, 0.420, 0.231))
	status_row.add_child(_phone_os_clock)
	status_row.add_child(_phone_os_bal)
	status_pill.add_child(status_row)
	pv.add_child(status_pill)

	var sc := ScrollContainer.new()
	sc.custom_minimum_size = Vector2(332, 340)
	sc.size_flags_vertical = Control.SIZE_EXPAND_FILL
	sc.horizontal_scroll_mode = ScrollContainer.SCROLL_MODE_DISABLED
	_phone_os_body = VBoxContainer.new()
	_phone_os_body.size_flags_horizontal = Control.SIZE_EXPAND_FILL
	_phone_os_body.add_theme_constant_override("separation", UiScale.SPACE_2)
	sc.add_child(_phone_os_body)
	pv.add_child(sc)

	var nav := HBoxContainer.new()
	nav.add_theme_constant_override("separation", UiScale.SPACE_2)
	nav.alignment = BoxContainer.ALIGNMENT_END
	_phone_os_nav_back = Button.new()
	_phone_os_nav_back.custom_minimum_size = Vector2(0, UiScale.BUTTON_SM)
	_phone_os_nav_back.size_flags_horizontal = Control.SIZE_EXPAND_FILL
	_style_btn(_phone_os_nav_back, Color(0.937, 0.890, 0.824), Color(0.84, 0.74, 0.62), Color(0.176, 0.129, 0.094))
	_phone_os_nav_back.pressed.connect(func(): _open_phone_os("home"))
	_phone_os_nav_close = Button.new()
	_phone_os_nav_close.custom_minimum_size = Vector2(150, UiScale.BUTTON_SM)
	_phone_os_nav_close.size_flags_horizontal = Control.SIZE_SHRINK_END
	_style_btn(_phone_os_nav_close, Color(0.76, 0.28, 0.22), Color(0.64, 0.20, 0.15), Color(1.0, 1.0, 1.0))
	_phone_os_nav_close.pressed.connect(func():
		_play_foley("ui_close")
		_phone_os_wrap.visible = false
		_refresh_hud()
	)
	nav.add_child(_phone_os_nav_back)
	nav.add_child(_phone_os_nav_close)
	pv.add_child(nav)

	screen_panel.add_child(pv)
	shell_v.add_child(screen_panel)
	_phone_os_bezel.add_child(shell_v)
	ctr.add_child(_phone_os_bezel)
	_phone_os_wrap.add_child(ctr)
	hud.add_child(_phone_os_wrap)

func _open_phone_os(app_id: String = "home") -> void:
	_play_foley("ui_open")
	_phone_os_app = app_id
	_phone_os_wrap.visible = true
	_render_phone_app()
	_refresh_hud()
	if _phone_os_nav_close != null:
		call_deferred("_defer_grab_focus", _phone_os_nav_close)

func _render_phone_app() -> void:
	for c in _phone_os_body.get_children():
		_phone_os_body.remove_child(c)
		c.queue_free()
	var vp := _effective_window_size()
	var canvas_sz := get_viewport().get_visible_rect().size
	if canvas_sz.x <= 1.0 or canvas_sz.y <= 1.0:
		canvas_sz = Vector2(1280.0, 720.0)
	var layout_mode := Progression.get_phone_layout_mode(vp)
	var is_land := layout_mode == "landscape"
	var port_w := minf(420.0, canvas_sz.x - 36.0)
	var port_h := clampf(canvas_sz.y - 72.0, 480.0, 640.0)
	if _phone_os_bezel != null:
		_phone_os_bezel.custom_minimum_size = Vector2(minf(860.0, canvas_sz.x - 100.0), minf(560.0, canvas_sz.y - 72.0)) if is_land else Vector2(port_w, port_h)
	var sc := _phone_os_body.get_parent() as ScrollContainer
	if sc != null:
		sc.custom_minimum_size = Vector2(minf(812.0, canvas_sz.x - 148.0), minf(415.0, canvas_sz.y - 215.0)) if is_land else Vector2(port_w - 48.0, port_h - 148.0)
	_phone_os_clock.text = "%s · 4G" % LifeRhythm.format_clock(int(_save.get("game_minutes", 360)))
	_phone_os_bal.text = I18n.format_balance(int(_save.get("balance_rp", 0)), _loc())
	_phone_os_nav_back.text = _t("Kembali", "Back")
	_phone_os_nav_back.visible = (_phone_os_app != "home")
	_phone_os_nav_close.text = _t("Tutup HP", "Close")

	if _phone_os_app == "home":
		var grid := GridContainer.new()
		grid.columns = 5 if is_land else 3
		grid.size_flags_horizontal = Control.SIZE_EXPAND_FILL
		grid.add_theme_constant_override("h_separation", UiScale.SPACE_3)
		grid.add_theme_constant_override("v_separation", UiScale.SPACE_4)
		for app in PHONE_APPS:
			var aid := String(app["id"])
			var tile_card := PanelContainer.new()
			tile_card.size_flags_horizontal = Control.SIZE_EXPAND_FILL
			tile_card.add_theme_stylebox_override("panel", _make_box(Color(1.0, 1.0, 1.0), Color(0.898, 0.831, 0.745), UiScale.RADIUS_LG, UiScale.SPACE_2, UiScale.SPACE_2))
			var tile := VBoxContainer.new()
			tile.size_flags_horizontal = Control.SIZE_EXPAND_FILL
			tile.alignment = BoxContainer.ALIGNMENT_CENTER
			tile.add_theme_constant_override("separation", UiScale.SPACE_1)
			var b := Button.new()
			b.custom_minimum_size = Vector2(76, UiScale.BUTTON_PRIMARY)
			b.flat = true
			var ic := TextureRect.new()
			ic.mouse_filter = Control.MOUSE_FILTER_IGNORE
			ic.set_anchors_preset(Control.PRESET_FULL_RECT)
			ic.expand_mode = TextureRect.EXPAND_IGNORE_SIZE
			ic.stretch_mode = TextureRect.STRETCH_KEEP_ASPECT_CENTERED
			ic.texture = Portraits.get_ui_icon(String(app["ic"]))
			b.add_child(ic)
			b.pressed.connect(func():
				if aid == "dreams":
					_phone_os_wrap.visible = false
					_open_wishlist_modal()
				elif aid == "business":
					_phone_os_wrap.visible = false
					_open_wishlist_modal("agency")
				elif aid == "career":
					_phone_os_wrap.visible = false
					_open_career_modal()
				elif aid == "wardrobe":
					_phone_os_wrap.visible = false
					_open_wardrobe_modal()
				elif aid == "room":
					_phone_os_wrap.visible = false
					_open_kos_modal("facilities")
				elif aid == "profile":
					_phone_os_wrap.visible = false
					_open_share_card_modal()
				elif aid == "settings":
					_phone_os_wrap.visible = false
					_open_settings_modal()
				elif aid == "story":
					_phone_os_wrap.visible = false
					_open_storybook_modal()
				elif aid == "letters":
					_phone_os_wrap.visible = false
					_open_village_letters_modal()
				elif aid == "missions":
					_phone_os_wrap.visible = false
					_open_retention_modal()
				elif aid == "map":
					_phone_os_wrap.visible = false
					_open_map_modal()
				elif aid == "guide":
					_phone_os_wrap.visible = false
					_open_guide_modal(0)
				else:
					_open_phone_os(aid)
			)
			var l := Label.new()
			l.text = String(app["en_lbl"] if _loc() == "en" else app["id_lbl"])
			l.horizontal_alignment = HORIZONTAL_ALIGNMENT_CENTER
			l.add_theme_font_size_override("font_size", UiScale.TYPE_CAPTION)
			l.add_theme_color_override("font_color", Color(0.176, 0.129, 0.094))
			tile.add_child(b)
			tile.add_child(l)
			tile_card.add_child(tile)
			grid.add_child(tile_card)
		_phone_os_body.add_child(grid)
	elif _phone_os_app == "bank":
		var st := WishlistStory.get_remittance_goal_status(_save, _loc())
		var card := PanelContainer.new()
		card.add_theme_stylebox_override("panel", _make_box(Color(1.0, 1.0, 1.0), Color(0.898, 0.831, 0.745), UiScale.RADIUS_MD, UiScale.SPACE_3, UiScale.SPACE_3))
		var cv := VBoxContainer.new()
		cv.add_theme_constant_override("separation", UiScale.SPACE_2)
		var hdr := Label.new()
		hdr.text = _t("Bank Desaku · Kirim ke Kampung", "Village Bank · Send Home")
		hdr.add_theme_font_size_override("font_size", UiScale.TYPE_LABEL)
		hdr.add_theme_color_override("font_color", Color(0.118, 0.420, 0.231))
		var stat := Label.new()
		stat.autowrap_mode = TextServer.AUTOWRAP_WORD_SMART
		stat.text = _t(
			"Terkirim: %s / %s\nBatas Waktu: Hari %d (%d hari lagi)" % [I18n.format_balance(int(st["sent_rp"]), "id"), I18n.format_balance(int(st["target_rp"]), "id"), int(st["deadline_day"]), int(st["days_left"])],
			"Sent: %s / %s\nDeadline: Day %d (%d days left)" % [I18n.format_balance(int(st["sent_rp"]), "en"), I18n.format_balance(int(st["target_rp"]), "en"), int(st["deadline_day"]), int(st["days_left"])]
		)
		stat.add_theme_color_override("font_color", Color(0.176, 0.129, 0.094))
		var bank_bar := ProgressBar.new()
		bank_bar.custom_minimum_size = Vector2(0, 10)
		bank_bar.max_value = maxi(1, int(st["target_rp"]))
		bank_bar.value = mini(int(st["sent_rp"]), int(st["target_rp"]))
		bank_bar.show_percentage = false
		_style_bar(bank_bar, Color(0.176, 0.478, 0.325), Color(0.918, 0.878, 0.816))
		cv.add_child(hdr)
		cv.add_child(stat)
		cv.add_child(bank_bar)
		card.add_child(cv)
		_phone_os_body.add_child(card)
		if bool(st["completed"]):
			var ok_l := Label.new()
			ok_l.autowrap_mode = TextServer.AUTOWRAP_WORD_SMART
			ok_l.text = _t("✓ Target kiriman kampung bulan ini lunas!", "✓ This month's village remittance goal is complete!")
			ok_l.add_theme_color_override("font_color", Color(0.118, 0.420, 0.231))
			_phone_os_body.add_child(ok_l)
		else:
			var rem_left := int(st["remaining_rp"])
			var amts: Array = [25000, 50000]
			if rem_left > 0 and not (rem_left in amts):
				amts.append(rem_left)
			for raw_amt in amts:
				var amt := int(raw_amt)
				var send_b := Button.new()
				send_b.text = _t("Kirim %s ke Kampung" % I18n.format_balance(amt, "id"), "Send %s Home" % I18n.format_balance(amt, "en"))
				send_b.disabled = int(_save.get("balance_rp", 0)) < amt
				_style_btn(send_b, Color(0.176, 0.478, 0.325), Color(0.145, 0.396, 0.271), Color(1.0, 1.0, 1.0))
				send_b.pressed.connect(func():
					var sr := WishlistStory.send_remittance(_save, amt)
					if bool(sr["ok"]):
						_save = sr["save"]
						SaveStore.save_to_slot(_save, _active_slot)
						_play_sfx(_wav_fanfare if bool(sr["goal_completed"]) else _wav_coin)
						_show_toast(_t("Berhasil kirim %s ke Kampung!" % I18n.format_balance(int(sr["sent_rp"]), "id"), "Sent %s home!" % I18n.format_balance(int(sr["sent_rp"]), "en")), "ibu_kampung", "happy")
						_render_phone_app()
						_refresh_hud()
				)
				_phone_os_body.add_child(send_b)
	elif _phone_os_app == "shop":
		var hdr := Label.new()
		hdr.autowrap_mode = TextServer.AUTOWRAP_WORD_SMART
		hdr.text = _t("Belanja Perlengkapan (Antar Kurir 16 dtk)", "Supply Shop (16s Courier Delivery)")
		hdr.add_theme_font_size_override("font_size", UiScale.TYPE_BODY)
		hdr.add_theme_color_override("font_color", Color(0.541, 0.322, 0.118))
		_phone_os_body.add_child(hdr)
		for raw_id in Progression.SUPPLY_SHOP_ITEMS.keys():
			var it_id := String(raw_id)
			var it: Dictionary = Progression.SUPPLY_SHOP_ITEMS[it_id]
			var row_b := Button.new()
			row_b.autowrap_mode = TextServer.AUTOWRAP_WORD_SMART
			var lbl := String(it["label_en"] if _loc() == "en" else it["label_id"])
			row_b.text = "%s — %s\n%s" % [lbl, I18n.format_balance(int(it["cost_rp"]), _loc()), String(it["desc_en"] if _loc() == "en" else it["desc_id"])]
			row_b.disabled = int(_save.get("balance_rp", 0)) < int(it["cost_rp"])
			_style_btn(row_b, Color(1.0, 1.0, 1.0), Color(0.84, 0.74, 0.62), Color(0.176, 0.129, 0.094))
			row_b.pressed.connect(func():
				_phone_os_wrap.visible = false
				_open_confirm_purchase_modal(
					lbl,
					int(it["cost_rp"]),
					func():
						var co := Progression.checkout_supply_cart(_save, {it_id: 1})
						if bool(co["ok"]):
							_save = co["save"]
							SaveStore.save_to_slot(_save, _active_slot)
							_play_sfx(_wav_coin)
							_show_toast(_t("Kurir berangkat mengantar %s!" % lbl, "Courier on the way with %s!" % lbl), "kurir_paket", "happy")
							_refresh_hud()
				)
			)
			_phone_os_body.add_child(row_b)
	elif _phone_os_app == "chat":
		var tab_row := HBoxContainer.new()
		tab_row.size_flags_horizontal = Control.SIZE_EXPAND_FILL
		tab_row.add_theme_constant_override("separation", UiScale.SPACE_2)
		var btn_tab_g := Button.new()
		btn_tab_g.set_meta("skip_auto_style", true)
		btn_tab_g.size_flags_horizontal = Control.SIZE_EXPAND_FILL
		btn_tab_g.text = _t("Grup RT 04", "RT 04 Group")
		var btn_tab_d := Button.new()
		btn_tab_d.set_meta("skip_auto_style", true)
		btn_tab_d.size_flags_horizontal = Control.SIZE_EXPAND_FILL
		btn_tab_d.text = _t("Kontak Pribadi", "Direct Contacts")

		if _phone_chat_tab == "group":
			_style_btn(btn_tab_g, Color(0.129, 0.431, 0.263), Color(0.10, 0.35, 0.20), Color(1.0, 1.0, 1.0))
			_style_btn(btn_tab_d, Color(0.94, 0.91, 0.86), Color(0.82, 0.76, 0.68), Color(0.36, 0.26, 0.18))
		else:
			_style_btn(btn_tab_g, Color(0.94, 0.91, 0.86), Color(0.82, 0.76, 0.68), Color(0.36, 0.26, 0.18))
			_style_btn(btn_tab_d, Color(0.129, 0.431, 0.263), Color(0.10, 0.35, 0.20), Color(1.0, 1.0, 1.0))

		btn_tab_g.pressed.connect(func():
			_phone_chat_tab = "group"
			_open_phone_os("chat")
		)
		btn_tab_d.pressed.connect(func():
			_phone_chat_tab = "direct"
			_open_phone_os("chat")
		)
		tab_row.add_child(btn_tab_g)
		tab_row.add_child(btn_tab_d)
		_phone_os_body.add_child(tab_row)

		if _phone_chat_tab == "group":
			var cur_d := int(_save.get("day", 1))
			var feed: Array = RTChatFeed.get_daily_feed(cur_d, String(_save.get("active_tier_id", "kamar_kos")), _loc())
			var grp_header := PanelContainer.new()
			grp_header.size_flags_horizontal = Control.SIZE_EXPAND_FILL
			grp_header.add_theme_stylebox_override("panel", _make_box(Color(0.910, 0.961, 0.925), Color(0.65, 0.84, 0.72), UiScale.RADIUS_SM, UiScale.SPACE_2, UiScale.SPACE_2))
			var gh_lbl := Label.new()
			gh_lbl.autowrap_mode = TextServer.AUTOWRAP_WORD_SMART
			gh_lbl.size_flags_horizontal = Control.SIZE_EXPAND_FILL
			gh_lbl.text = _t("Grup Warga RT 04 · %d Anggota" % RTChatFeed.MEMBERS.size(), "RT 04 Group · %d Members" % RTChatFeed.MEMBERS.size())
			gh_lbl.add_theme_font_size_override("font_size", UiScale.TYPE_BODY)
			gh_lbl.add_theme_color_override("font_color", Color(0.118, 0.420, 0.231))
			grp_header.add_child(gh_lbl)
			_phone_os_body.add_child(grp_header)

			for msg in feed:
				var bubble := PanelContainer.new()
				bubble.size_flags_horizontal = Control.SIZE_EXPAND_FILL
				bubble.add_theme_stylebox_override("panel", _make_box(Color(1.0, 1.0, 1.0), Color(0.88, 0.84, 0.78), UiScale.RADIUS_SM, UiScale.SPACE_2, UiScale.SPACE_2))
				var bv := VBoxContainer.new()
				bv.size_flags_horizontal = Control.SIZE_EXPAND_FILL
				bv.add_theme_constant_override("separation", UiScale.SPACE_1)

				var h_row := HBoxContainer.new()
				h_row.size_flags_horizontal = Control.SIZE_EXPAND_FILL
				var s_lbl := Label.new()
				s_lbl.text = "%s [%s]" % [String(msg.get("sender_name", "")), String(msg.get("badge", ""))]
				s_lbl.add_theme_font_size_override("font_size", UiScale.TYPE_CAPTION)
				s_lbl.add_theme_color_override("font_color", Color(0.18, 0.42, 0.28))
				var t_lbl := Label.new()
				t_lbl.size_flags_horizontal = Control.SIZE_EXPAND_FILL
				t_lbl.horizontal_alignment = HORIZONTAL_ALIGNMENT_RIGHT
				t_lbl.text = String(msg.get("time", ""))
				t_lbl.add_theme_font_size_override("font_size", UiScale.TYPE_CAPTION)
				t_lbl.add_theme_color_override("font_color", Color(0.40, 0.35, 0.30))
				h_row.add_child(s_lbl)
				h_row.add_child(t_lbl)
				bv.add_child(h_row)

				var txt_lbl := Label.new()
				txt_lbl.autowrap_mode = TextServer.AUTOWRAP_WORD_SMART
				txt_lbl.size_flags_horizontal = Control.SIZE_EXPAND_FILL
				txt_lbl.text = String(msg.get("text", ""))
				txt_lbl.add_theme_font_size_override("font_size", UiScale.TYPE_BODY)
				txt_lbl.add_theme_color_override("font_color", Color(0.176, 0.129, 0.094))
				bv.add_child(txt_lbl)

				bubble.add_child(bv)
				_phone_os_body.add_child(bubble)

			var reacted_day := int(_save.get("rt_chat_reacted_day", 0))
			if reacted_day >= cur_d:
				var ack := Label.new()
				ack.autowrap_mode = TextServer.AUTOWRAP_WORD_SMART
				ack.size_flags_horizontal = Control.SIZE_EXPAND_FILL
				ack.text = _t("✓ Kamu sudah membalas kabar warga hari ini.", "✓ You've already replied to the group today.")
				ack.add_theme_font_size_override("font_size", UiScale.TYPE_CAPTION)
				ack.add_theme_color_override("font_color", Color(0.18, 0.42, 0.28))
				_phone_os_body.add_child(ack)
			else:
				var replies: Array = RTChatFeed.get_quick_replies(cur_d, _loc())
				var q_box := VBoxContainer.new()
				q_box.size_flags_horizontal = Control.SIZE_EXPAND_FILL
				q_box.add_theme_constant_override("separation", UiScale.SPACE_1)
				for r_txt in replies:
					var r_str := String(r_txt)
					var qb := Button.new()
					qb.set_meta("skip_auto_style", true)
					qb.size_flags_horizontal = Control.SIZE_EXPAND_FILL
					qb.text = r_str
					_style_btn(qb, Color(0.96, 0.94, 0.88), Color(0.85, 0.78, 0.68), Color(0.18, 0.13, 0.09))
					qb.pressed.connect(func():
						_save["mood"] = clampi(int(_save.get("mood", 65)) + 6, 0, 100)
						_save["rt_chat_reacted_day"] = cur_d
						SaveStore.save_to_slot(_save, _active_slot)
						_play_sfx(_wav_coin)
						_show_toast(_t("Balasan terkirim ke Grup RT (+6 Semangat)!", "Reply sent to RT Group (+6 Mood)!"), "player", "happy")
						_refresh_hud()
						_open_phone_os("chat")
					)
					q_box.add_child(qb)
				_phone_os_body.add_child(q_box)
		else:
			var chat_card := PanelContainer.new()
			chat_card.add_theme_stylebox_override("panel", _make_box(Color(1.0, 1.0, 1.0), Color(0.898, 0.831, 0.745), UiScale.RADIUS_MD, UiScale.SPACE_3, UiScale.SPACE_3))
			var cv_chat := VBoxContainer.new()
			cv_chat.add_theme_constant_override("separation", UiScale.SPACE_1)
			var ch_hdr := Label.new()
			ch_hdr.text = _t("Pesan & Aktivitas HP", "Messages & Phone Activities")
			ch_hdr.add_theme_font_size_override("font_size", UiScale.TYPE_LABEL)
			ch_hdr.add_theme_color_override("font_color", Color(0.541, 0.322, 0.118))
			var ch_sub := Label.new()
			ch_sub.autowrap_mode = TextServer.AUTOWRAP_WORD_SMART
			ch_sub.text = _t("Jawab panggilan majikan atau pulihkan semangat di waktu luang.", "Answer employer calls or recharge your mood during free time.")
			ch_sub.add_theme_font_size_override("font_size", UiScale.TYPE_BODY)
			ch_sub.add_theme_color_override("font_color", Color(0.431, 0.337, 0.255))
			cv_chat.add_child(ch_hdr)
			cv_chat.add_child(ch_sub)
			chat_card.add_child(cv_chat)
			_phone_os_body.add_child(chat_card)
			if _in_shift and bool(_call_state.get("active_call", false)):
				var ans := Button.new()
				ans.text = _t("Jawab Panggilan Majikan!", "Answer Employer Call!")
				_style_btn(ans, Color(0.76, 0.24, 0.20), Color(0.64, 0.18, 0.15), Color(1.0, 1.0, 1.0))
				ans.pressed.connect(func():
					_phone_os_wrap.visible = false
					_on_answer_call()
				)
				_phone_os_body.add_child(ans)
			var g_b := Button.new()
			g_b.text = _t("Main Game Santai (+8 Semangat)", "Play Mini-Game (+8 Mood)")
			_style_btn(g_b, Color(0.176, 0.478, 0.325), Color(0.145, 0.396, 0.271), Color(1.0, 1.0, 1.0))
			g_b.pressed.connect(func():
				_phone_os_wrap.visible = false
				if _in_shift:
					_on_distract("playing_game")
				else:
					_save["mood"] = clampi(int(_save.get("mood", 65)) + 8, 0, 100)
					SaveStore.save_to_slot(_save, _active_slot)
					_refresh_hud()
			)
			var bf_b := Button.new()
			bf_b.text = _t("Telp Keluarga / Pacar (+10 Semangat)", "Call Family / Partner (+10 Mood)")
			_style_btn(bf_b, Color(1.0, 1.0, 1.0), Color(0.84, 0.74, 0.62), Color(0.176, 0.129, 0.094))
			bf_b.pressed.connect(func():
				_phone_os_wrap.visible = false
				if _in_shift:
					_on_distract("calling_boyfriend")
				else:
					_save["mood"] = clampi(int(_save.get("mood", 65)) + 10, 0, 100)
					SaveStore.save_to_slot(_save, _active_slot)
					_refresh_hud()
			)
			_phone_os_body.add_child(g_b)
			_phone_os_body.add_child(bf_b)

			var aff_card := PanelContainer.new()
			aff_card.size_flags_horizontal = Control.SIZE_EXPAND_FILL
			aff_card.add_theme_stylebox_override("panel", _make_box(Color(1.0, 1.0, 1.0), Color(0.898, 0.831, 0.745), UiScale.RADIUS_MD, UiScale.SPACE_3, UiScale.SPACE_3))
			var av := VBoxContainer.new()
			av.size_flags_horizontal = Control.SIZE_EXPAND_FILL
			av.add_theme_constant_override("separation", UiScale.SPACE_2)

			var a_hdr := Label.new()
			a_hdr.text = _t("Buku Relasi & Keakraban Warga RT 04", "RT 04 Citizen Affinity Book")
			a_hdr.add_theme_font_size_override("font_size", UiScale.TYPE_LABEL)
			a_hdr.add_theme_color_override("font_color", Color(0.541, 0.322, 0.118))
			var a_sub := Label.new()
			a_sub.autowrap_mode = TextServer.AUTOWRAP_WORD_SMART
			a_sub.text = _t("Makin akrab dengan tetangga, makin besar bonus tip harian dan perhatian warga.", "Higher affinity with neighbors unlocks bigger tip bonuses and warmer support.")
			a_sub.add_theme_font_size_override("font_size", UiScale.TYPE_CAPTION)
			a_sub.add_theme_color_override("font_color", Color(0.431, 0.337, 0.255))
			av.add_child(a_hdr)
			av.add_child(a_sub)

			var n_list := [
				{"id": "pak_rt", "name": "Pak RT Hendra"},
				{"id": "ibu_melati", "name": "Ibu Melati (Ibu Kos)"},
				{"id": "bang_ojek", "name": "Bang Ojek Joko"},
				{"id": "pak_budi", "name": "Pak Budi (Pegawai)"},
			]
			for n_item in n_list:
				var nid: String = n_item["id"]
				var aff_val := Neighborhood.get_affinity(_save, nid)
				var tier_info := Neighborhood.get_affinity_tier(aff_val, _loc())
				var bonus_pct := int(round((float(tier_info.get("tip_mult", 1.0)) - 1.0) * 100.0))

				var row_box := PanelContainer.new()
				row_box.size_flags_horizontal = Control.SIZE_EXPAND_FILL
				row_box.add_theme_stylebox_override("panel", _make_box(Color(0.976, 0.965, 0.941), Color(0.88, 0.83, 0.75), UiScale.RADIUS_SM, UiScale.SPACE_2, UiScale.SPACE_2))
				var rv := VBoxContainer.new()
				rv.size_flags_horizontal = Control.SIZE_EXPAND_FILL
				rv.add_theme_constant_override("separation", UiScale.SPACE_1)

				var rh := HBoxContainer.new()
				rh.size_flags_horizontal = Control.SIZE_EXPAND_FILL
				var r_name := Label.new()
				r_name.text = String(n_item["name"])
				r_name.add_theme_font_size_override("font_size", UiScale.TYPE_BODY)
				r_name.add_theme_color_override("font_color", Color(0.20, 0.16, 0.12))
				var r_tier := Label.new()
				r_tier.size_flags_horizontal = Control.SIZE_EXPAND_FILL
				r_tier.horizontal_alignment = HORIZONTAL_ALIGNMENT_RIGHT
				var bonus_str := " (+%d%% Tip)" % bonus_pct if bonus_pct > 0 else ""
				r_tier.text = "[%s%s]" % [String(tier_info.get("label", "")), bonus_str]
				r_tier.add_theme_font_size_override("font_size", UiScale.TYPE_CAPTION)
				r_tier.add_theme_color_override("font_color", Color(0.18, 0.46, 0.28) if bonus_pct > 0 else Color(0.50, 0.45, 0.40))
				rh.add_child(r_name)
				rh.add_child(r_tier)
				rv.add_child(rh)

				var pbar := ProgressBar.new()
				pbar.custom_minimum_size = Vector2(0, 6)
				pbar.max_value = 100
				pbar.value = aff_val
				pbar.show_percentage = false
				_style_bar(pbar, Color(0.22, 0.62, 0.38), Color(0.90, 0.86, 0.80))
				rv.add_child(pbar)
				row_box.add_child(rv)
				av.add_child(row_box)

			aff_card.add_child(av)
			_phone_os_body.add_child(aff_card)
	elif _phone_os_app == "debt":
		var debts: Array = _save.get("debt_book", [])
		var unpaid := Progression.get_unpaid_kasbon_total(_save)
		var d_card := PanelContainer.new()
		d_card.add_theme_stylebox_override("panel", _make_box(Color(1.0, 1.0, 1.0), Color(0.898, 0.831, 0.745), UiScale.RADIUS_MD, UiScale.SPACE_3, UiScale.SPACE_3))
		var dv := VBoxContainer.new()
		dv.add_theme_constant_override("separation", UiScale.SPACE_1)
		var d_hdr := Label.new()
		d_hdr.autowrap_mode = TextServer.AUTOWRAP_WORD_SMART
		d_hdr.text = _t("Buku Catatan Kasbon (%s / Maks %s)" % [I18n.format_balance(unpaid, "id"), I18n.format_balance(Progression.MAX_KASBON_DEBT_RP, "id")], "Debt Ledger (%s / Cap %s)" % [I18n.format_balance(unpaid, "en"), I18n.format_balance(Progression.MAX_KASBON_DEBT_RP, "en")])
		d_hdr.add_theme_font_size_override("font_size", UiScale.TYPE_BODY)
		d_hdr.add_theme_color_override("font_color", Color(0.541, 0.322, 0.118))
		var d_bar := ProgressBar.new()
		d_bar.custom_minimum_size = Vector2(0, 8)
		d_bar.max_value = maxi(1, Progression.MAX_KASBON_DEBT_RP)
		d_bar.value = unpaid
		d_bar.show_percentage = false
		_style_bar(d_bar, Color(0.851, 0.541, 0.169), Color(0.918, 0.878, 0.816))
		dv.add_child(d_hdr)
		dv.add_child(d_bar)
		d_card.add_child(dv)
		_phone_os_body.add_child(d_card)
		if debts.is_empty():
			var em := Label.new()
			em.autowrap_mode = TextServer.AUTOWRAP_WORD_SMART
			em.text = _t("Belum ada catatan kasbon. Bisa pinjam darurat di Warung Bu Tini jika butuh ongkos.", "No kasbon records yet. You can take a small emergency loan if needed.")
			em.add_theme_color_override("font_color", Color(0.431, 0.337, 0.255))
			_phone_os_body.add_child(em)
		else:
			for row in debts:
				if typeof(row) != TYPE_DICTIONARY:
					continue
				var did := String(row["id"])
				var paid := bool(row.get("paid", false))
				var amt := int(row.get("amount_rp", 0))
				var rb := Button.new()
				rb.autowrap_mode = TextServer.AUTOWRAP_WORD_SMART
				_style_btn(rb, Color(1.0, 1.0, 1.0), Color(0.84, 0.74, 0.62), Color(0.176, 0.129, 0.094))
				if paid:
					rb.text = "✓ %s · %s (%s)" % [String(row["who"]), I18n.format_balance(amt, _loc()), _t("Lunas", "Paid")]
					rb.disabled = true
				else:
					rb.text = "%s · %s — %s (+8 XP)" % [String(row["who"]), I18n.format_balance(amt, _loc()), _t("Lunasi", "Pay Off")]
					rb.disabled = int(_save.get("balance_rp", 0)) < amt
					rb.pressed.connect(func():
						var pk := Progression.pay_kasbon(_save, did)
						if bool(pk["ok"]):
							_save = pk["save"]
							SaveStore.save_to_slot(_save, _active_slot)
							_play_sfx(_wav_coin)
							_render_phone_app()
							_refresh_hud()
					)
				_phone_os_body.add_child(rb)
		var borrow_b := Button.new()
		borrow_b.autowrap_mode = TextServer.AUTOWRAP_WORD_SMART
		borrow_b.text = _t("Pinjam Darurat %s (Warung Bu Tini)" % I18n.format_balance(25000, "id"), "Emergency Loan %s (Warung)" % I18n.format_balance(25000, "en"))
		borrow_b.disabled = unpaid + 25000 > Progression.MAX_KASBON_DEBT_RP
		_style_btn(borrow_b, Color(0.961, 0.910, 0.827), Color(0.84, 0.72, 0.56), Color(0.486, 0.310, 0.125))
		borrow_b.pressed.connect(func():
			var rk := Progression.record_kasbon(_save, "Warung Bu Tini", 25000)
			if bool(rk["ok"]):
				_save = rk["save"]
				SaveStore.save_to_slot(_save, _active_slot)
				_play_sfx(_wav_coin)
				_render_phone_app()
				_refresh_hud()
		)
		_phone_os_body.add_child(borrow_b)
	elif _phone_os_app == "log":
		var hdr := Label.new()
		hdr.text = _t("Catatan Harian & Keuangan", "Daily Activity & Finance Log")
		hdr.add_theme_font_size_override("font_size", UiScale.TYPE_BODY)
		hdr.add_theme_color_override("font_color", Color(0.541, 0.322, 0.118))
		_phone_os_body.add_child(hdr)
		var logs: Array = Settings.get_daily_log(_save)
		if logs.is_empty():
			var em_log := Label.new()
			em_log.autowrap_mode = TextServer.AUTOWRAP_WORD_SMART
			em_log.text = _t("Belum ada catatan transaksi hari ini. Selesaikan shift, bayar sewa, atau belanja untuk melihat riwayat.", "No log entries yet. Complete a shift, pay rent, or shop to record activity.")
			em_log.add_theme_color_override("font_color", Color(0.431, 0.337, 0.255))
			_phone_os_body.add_child(em_log)
		else:
			for idx_l in range(logs.size() - 1, -1, -1):
				var entry = logs[idx_l]
				if typeof(entry) != TYPE_DICTIONARY:
					continue
				var eday := int(entry.get("day", 1))
				var etitle := String(entry.get("title_en" if _loc() == "en" else "title_id", ""))
				var edelta := int(entry.get("delta_rp", 0))
				var card_l := PanelContainer.new()
				card_l.add_theme_stylebox_override("panel", _make_box(Color(1.0, 1.0, 1.0), Color(0.898, 0.831, 0.745), UiScale.RADIUS_MD, UiScale.SPACE_3, UiScale.SPACE_2))
				var row_l := HBoxContainer.new()
				row_l.add_theme_constant_override("separation", UiScale.SPACE_2)
				var lbl_l := Label.new()
				lbl_l.size_flags_horizontal = Control.SIZE_EXPAND_FILL
				lbl_l.autowrap_mode = TextServer.AUTOWRAP_WORD_SMART
				lbl_l.text = "%s %d · %s" % [_t("Hari", "Day"), eday, etitle]
				lbl_l.add_theme_color_override("font_color", Color(0.176, 0.129, 0.094))
				var amt_l := Label.new()
				if edelta > 0:
					amt_l.text = "+%s" % I18n.format_balance(edelta, _loc())
					amt_l.add_theme_color_override("font_color", Color(0.118, 0.420, 0.231))
				elif edelta < 0:
					amt_l.text = "-%s" % I18n.format_balance(absi(edelta), _loc())
					amt_l.add_theme_color_override("font_color", Color(0.690, 0.243, 0.165))
				else:
					amt_l.text = "•"
					amt_l.add_theme_color_override("font_color", Color(0.361, 0.263, 0.188))
				row_l.add_child(lbl_l)
				row_l.add_child(amt_l)
				card_l.add_child(row_l)
				_phone_os_body.add_child(card_l)

	elif _phone_os_app == "calendar":
		var hdr := Label.new()
		hdr.text = _t("Jadwal Kerja & Warga 7 Hari", "7-Day Work & Village Schedule")
		hdr.add_theme_font_size_override("font_size", UiScale.TYPE_BODY)
		hdr.add_theme_color_override("font_color", Color(0.541, 0.322, 0.118))
		_phone_os_body.add_child(hdr)

		var cur_day := int(_save.get("day", 1))
		var tier_id := String(_save.get("active_tier_id", "kamar_kos"))
		var days: Array = MajikanReviews.get_shift_calendar(cur_day, tier_id, _loc())
		for d in days:
			var card_d := PanelContainer.new()
			var is_today: bool = bool(d.get("is_today", false))
			var border_col := Color(0.129, 0.431, 0.263) if is_today else Color(0.898, 0.831, 0.745)
			var bg_col := Color(0.94, 0.98, 0.95) if is_today else Color(1.0, 1.0, 1.0)
			card_d.add_theme_stylebox_override("panel", _make_box(bg_col, border_col, UiScale.RADIUS_MD, UiScale.SPACE_3, UiScale.SPACE_2))

			var row_d := HBoxContainer.new()
			row_d.add_theme_constant_override("separation", UiScale.SPACE_3)

			var lbl_day := Label.new()
			lbl_day.text = "%s (%s %d)" % [String(d.get("day_name")), _t("Hari", "Day"), int(d.get("day_num"))]
			if is_today:
				lbl_day.text += " " + _t("[Hari Ini]", "[Today]")
			lbl_day.add_theme_font_size_override("font_size", UiScale.TYPE_BODY)
			lbl_day.add_theme_color_override("font_color", Color(0.129, 0.431, 0.263) if is_today else Color(0.176, 0.129, 0.094))
			lbl_day.size_flags_horizontal = Control.SIZE_EXPAND_FILL

			var lbl_note := Label.new()
			lbl_note.text = String(d.get("note"))
			lbl_note.autowrap_mode = TextServer.AUTOWRAP_WORD_SMART
			lbl_note.add_theme_font_size_override("font_size", UiScale.TYPE_CAPTION)
			if bool(d.get("is_payday", false)):
				lbl_note.add_theme_color_override("font_color", Color(0.72, 0.48, 0.12))
			else:
				lbl_note.add_theme_color_override("font_color", Color(0.361, 0.263, 0.188))

			row_d.add_child(lbl_day)
			row_d.add_child(lbl_note)
			card_d.add_child(row_d)
			_phone_os_body.add_child(card_d)

	elif _phone_os_app == "reviews":
		var hdr := Label.new()
		hdr.text = _t("Ulasan Majikan & Rapor Kerja", "Employer Reviews & Report Card")
		hdr.add_theme_font_size_override("font_size", UiScale.TYPE_BODY)
		hdr.add_theme_color_override("font_color", Color(0.541, 0.322, 0.118))
		_phone_os_body.add_child(hdr)

		var cur_day := int(_save.get("day", 1))
		var revs: Array = _save.get("employer_reviews", [])
		var report: Dictionary = MajikanReviews.compute_weekly_report(revs, cur_day, _loc())

		# Weekly report summary card
		var rep_card := PanelContainer.new()
		rep_card.add_theme_stylebox_override("panel", _make_box(Color(0.96, 0.98, 0.96), Color(0.20, 0.50, 0.30), UiScale.RADIUS_MD, UiScale.SPACE_3, UiScale.SPACE_3))
		var rep_v := VBoxContainer.new()
		rep_v.add_theme_constant_override("separation", UiScale.SPACE_2)

		var rep_hdr := Label.new()
		rep_hdr.text = "%s · %s" % [_t("Rapor Mingguan", "Weekly Report"), String(report.get("grade", "N/A"))]
		rep_hdr.add_theme_font_size_override("font_size", UiScale.TYPE_BODY)
		rep_hdr.add_theme_color_override("font_color", Color(0.129, 0.431, 0.263))
		rep_v.add_child(rep_hdr)

		var rep_stat := Label.new()
		var avg_s: float = float(report.get("avg_stars", 0.0))
		var s_count: int = int(report.get("shift_count", 0))
		rep_stat.text = _t("Rata-rata: %.1f / 5.0 Bintang (%d Shift Selesai)" % [avg_s, s_count], "Average: %.1f / 5.0 Stars (%d Shifts Done)" % [avg_s, s_count])
		rep_stat.add_theme_font_size_override("font_size", UiScale.TYPE_CAPTION)
		rep_stat.add_theme_color_override("font_color", Color(0.24, 0.17, 0.11))
		rep_v.add_child(rep_stat)

		var rep_desc := Label.new()
		rep_desc.autowrap_mode = TextServer.AUTOWRAP_WORD_SMART
		rep_desc.text = String(report.get("summary_en" if _loc() == "en" else "summary_id", ""))
		rep_desc.add_theme_font_size_override("font_size", UiScale.TYPE_CAPTION)
		rep_desc.add_theme_color_override("font_color", Color(0.361, 0.263, 0.188))
		rep_v.add_child(rep_desc)

		rep_card.add_child(rep_v)
		_phone_os_body.add_child(rep_card)

		# Reviews list
		var sub_hdr := Label.new()
		sub_hdr.text = _t("Riwayat Ulasan Shift Terakhir", "Recent Shift Reviews")
		sub_hdr.add_theme_font_size_override("font_size", UiScale.TYPE_BODY)
		sub_hdr.add_theme_color_override("font_color", Color(0.541, 0.322, 0.118))
		_phone_os_body.add_child(sub_hdr)

		if revs.is_empty():
			var em_lbl := Label.new()
			em_lbl.autowrap_mode = TextServer.AUTOWRAP_WORD_SMART
			em_lbl.text = _t("Belum ada ulasan majikan. Selesaikan shift pertamamu untuk mendapatkan ulasan dan bintang kepuasan!", "No reviews yet. Complete your first shift to earn client feedback and star ratings!")
			em_lbl.add_theme_color_override("font_color", Color(0.431, 0.337, 0.255))
			_phone_os_body.add_child(em_lbl)
		else:
			for r in revs:
				if typeof(r) != TYPE_DICTIONARY:
					continue
				var card_r := PanelContainer.new()
				card_r.add_theme_stylebox_override("panel", _make_box(Color(1.0, 1.0, 1.0), Color(0.898, 0.831, 0.745), UiScale.RADIUS_MD, UiScale.SPACE_3, UiScale.SPACE_2))
				var row_r := HBoxContainer.new()
				row_r.add_theme_constant_override("separation", UiScale.SPACE_2)

				var prt_r := TextureRect.new()
				prt_r.custom_minimum_size = Vector2(40, 40)
				prt_r.expand_mode = TextureRect.EXPAND_IGNORE_SIZE
				prt_r.stretch_mode = TextureRect.STRETCH_KEEP_ASPECT_CENTERED
				prt_r.texture = Portraits.get_portrait(String(r.get("avatar", "ibu_melati")), "neutral")
				row_r.add_child(prt_r)

				var v_r := VBoxContainer.new()
				v_r.size_flags_horizontal = Control.SIZE_EXPAND_FILL
				v_r.add_theme_constant_override("separation", UiScale.SPACE_1)

				var author_l := Label.new()
				var stars_n := int(r.get("stars", 5))
				var star_str := "[%d/5 Bintang]" % stars_n if _loc() != "en" else "[%d/5 Stars]" % stars_n
				author_l.text = "%s · %s (%s %d)" % [String(r.get("author", "Majikan")), star_str, _t("Hari", "Day"), int(r.get("day", 1))]
				author_l.add_theme_font_size_override("font_size", UiScale.TYPE_CAPTION)
				author_l.add_theme_color_override("font_color", Color(0.129, 0.431, 0.263))
				v_r.add_child(author_l)

				var comm_l := Label.new()
				comm_l.autowrap_mode = TextServer.AUTOWRAP_WORD_SMART
				comm_l.text = "\"%s\"" % String(r.get("comment", ""))
				comm_l.add_theme_font_size_override("font_size", UiScale.TYPE_CAPTION)
				comm_l.add_theme_color_override("font_color", Color(0.176, 0.129, 0.094))
				v_r.add_child(comm_l)

				row_r.add_child(v_r)
				card_r.add_child(row_r)
				_phone_os_body.add_child(card_r)

		var btn_share_rev := Button.new()
		btn_share_rev.set_meta("skip_auto_style", true)
		btn_share_rev.text = _t("Bagi Kartu Rapor Warga", "Share Citizen Report Card")
		_style_btn(btn_share_rev, Color(0.129, 0.431, 0.263), Color(0.10, 0.35, 0.20), Color(1.0, 1.0, 1.0))
		btn_share_rev.pressed.connect(func():
			_open_share_card_modal()
		)
		_phone_os_body.add_child(btn_share_rev)

	elif _phone_os_app == "leaderboard":
		var hdr := Label.new()
		hdr.text = _t("Papan Peringkat ART RT 04", "RT 04 Housekeeper Leaderboard")
		hdr.add_theme_font_size_override("font_size", UiScale.TYPE_BODY)
		hdr.add_theme_color_override("font_color", Color(0.541, 0.322, 0.118))
		_phone_os_body.add_child(hdr)

		var board: Array = MajikanReviews.get_local_leaderboard(_save, _loc())
		for entry in board:
			var card_b := PanelContainer.new()
			var is_p: bool = bool(entry.get("is_player", false))
			var b_border := Color(0.129, 0.431, 0.263) if is_p else Color(0.898, 0.831, 0.745)
			var b_bg := Color(0.94, 0.98, 0.95) if is_p else Color(1.0, 1.0, 1.0)
			card_b.add_theme_stylebox_override("panel", _make_box(b_bg, b_border, UiScale.RADIUS_MD, UiScale.SPACE_3, UiScale.SPACE_2))

			var row_b := HBoxContainer.new()
			row_b.add_theme_constant_override("separation", UiScale.SPACE_3)

			var rank_lbl := Label.new()
			rank_lbl.text = "#%d" % int(entry.get("rank", 1))
			rank_lbl.add_theme_font_size_override("font_size", UiScale.TYPE_LABEL)
			rank_lbl.add_theme_color_override("font_color", Color(0.129, 0.431, 0.263) if is_p else Color(0.541, 0.322, 0.118))
			row_b.add_child(rank_lbl)

			var v_b := VBoxContainer.new()
			v_b.size_flags_horizontal = Control.SIZE_EXPAND_FILL
			v_b.add_theme_constant_override("separation", UiScale.SPACE_1)

			var name_l := Label.new()
			name_l.text = "%s · [%s]" % [String(entry.get("name")), String(entry.get("badge"))]
			name_l.add_theme_font_size_override("font_size", UiScale.TYPE_BODY)
			name_l.add_theme_color_override("font_color", Color(0.176, 0.129, 0.094))
			v_b.add_child(name_l)

			var stats_l := Label.new()
			stats_l.text = _t("%d XP · %d Shift · %d Bintang" % [int(entry.get("xp")), int(entry.get("shifts")), int(entry.get("stars"))], "%d XP · %d Shifts · %d Stars" % [int(entry.get("xp")), int(entry.get("shifts")), int(entry.get("stars"))])
			stats_l.add_theme_font_size_override("font_size", UiScale.TYPE_CAPTION)
			stats_l.add_theme_color_override("font_color", Color(0.361, 0.263, 0.188))
			v_b.add_child(stats_l)

			row_b.add_child(v_b)
			card_b.add_child(row_b)
			_phone_os_body.add_child(card_b)

		var online_hdr := Label.new()
		online_hdr.text = _t("Peringkat Daring", "Online Leaderboard")
		online_hdr.add_theme_font_size_override("font_size", UiScale.TYPE_BODY)
		online_hdr.add_theme_color_override("font_color", Color(0.541, 0.322, 0.118))
		_phone_os_body.add_child(online_hdr)
		if _live_ops == null or not _live_ops.is_authenticated():
			var online_hint := Label.new()
			online_hint.autowrap_mode = TextServer.AUTOWRAP_WORD_SMART
			online_hint.text = _t("Masuk lewat Pengaturan → Akun & Cloud untuk memuat papan peringkat daring.", "Sign in through Settings → Account & Cloud to load the online leaderboard.")
			online_hint.add_theme_font_size_override("font_size", UiScale.TYPE_CAPTION)
			online_hint.add_theme_color_override("font_color", Color(0.431, 0.337, 0.255))
			_phone_os_body.add_child(online_hint)
		else:
			var online_btn := Button.new()
			online_btn.set_meta("skip_auto_style", true)
			online_btn.size_flags_horizontal = Control.SIZE_EXPAND_FILL
			online_btn.text = _t("Muat Peringkat Daring (%d)" % _live_ops.leaderboard_max_entries(), "Load Online Leaderboard (%d)" % _live_ops.leaderboard_max_entries())
			online_btn.disabled = _live_ops.service_in_maintenance()
			_style_btn(online_btn, Color(0.129, 0.431, 0.263), Color(0.10, 0.35, 0.20), Color(1.0, 1.0, 1.0))
			online_btn.pressed.connect(_live_load_leaderboard_requested)
			_phone_os_body.add_child(online_btn)
			if _live_ops.remote_config_loaded:
				var cfg_note := Label.new()
				cfg_note.autowrap_mode = TextServer.AUTOWRAP_WORD_SMART
				var ads_daily := int((_live_ops.remote_config.get("ads", {}) as Dictionary).get("rewarded_energy_daily", 0))
				cfg_note.text = _t("Info layanan: maks %d peringkat · hadiah iklan %d/hari" % [_live_ops.leaderboard_max_entries(), ads_daily], "Service info: up to %d entries · rewarded ads %d/day" % [_live_ops.leaderboard_max_entries(), ads_daily])
				cfg_note.add_theme_font_size_override("font_size", UiScale.TYPE_CAPTION)
				cfg_note.add_theme_color_override("font_color", Color(0.431, 0.337, 0.255))
				_phone_os_body.add_child(cfg_note)
			var promo_text := _live_ops.promo_banner()
			if not promo_text.is_empty():
				var promo_lbl := Label.new()
				promo_lbl.autowrap_mode = TextServer.AUTOWRAP_WORD_SMART
				promo_lbl.text = promo_text
				promo_lbl.add_theme_font_size_override("font_size", UiScale.TYPE_CAPTION)
				promo_lbl.add_theme_color_override("font_color", Color(0.541, 0.322, 0.118))
				_phone_os_body.add_child(promo_lbl)
			if _live_ops.service_in_maintenance():
				var maint_lbl := Label.new()
				maint_lbl.autowrap_mode = TextServer.AUTOWRAP_WORD_SMART
				maint_lbl.text = _t("Layanan sedang dalam pemeliharaan. Papan daring dimuat ulang nanti.", "The service is under maintenance. Try loading the online board again later.")
				maint_lbl.add_theme_font_size_override("font_size", UiScale.TYPE_CAPTION)
				maint_lbl.add_theme_color_override("font_color", Color(0.690, 0.243, 0.165))
				_phone_os_body.add_child(maint_lbl)
			elif _live_ops.last_leaderboard.is_empty():
				var empty_online := Label.new()
				empty_online.autowrap_mode = TextServer.AUTOWRAP_WORD_SMART
				empty_online.text = _t("Peringkat daring belum dimuat. Tekan tombol di atas.", "The online leaderboard is not loaded yet. Use the button above.")
				empty_online.add_theme_font_size_override("font_size", UiScale.TYPE_CAPTION)
				empty_online.add_theme_color_override("font_color", Color(0.361, 0.263, 0.188))
				_phone_os_body.add_child(empty_online)
			for entry in _live_ops.last_leaderboard:
				var online_card := PanelContainer.new()
				online_card.add_theme_stylebox_override("panel", _make_box(Color(1.0, 1.0, 1.0), Color(0.898, 0.831, 0.745), UiScale.RADIUS_MD, UiScale.SPACE_3, UiScale.SPACE_2))
				var online_row := HBoxContainer.new()
				online_row.add_theme_constant_override("separation", UiScale.SPACE_3)
				var online_rank := Label.new()
				online_rank.text = "#%d" % int(entry.get("rank", 1))
				online_rank.add_theme_font_size_override("font_size", UiScale.TYPE_LABEL)
				online_rank.add_theme_color_override("font_color", Color(0.541, 0.322, 0.118))
				online_row.add_child(online_rank)
				var online_v := VBoxContainer.new()
				online_v.size_flags_horizontal = Control.SIZE_EXPAND_FILL
				online_v.add_theme_constant_override("separation", UiScale.SPACE_1)
				var online_name := Label.new()
				online_name.autowrap_mode = TextServer.AUTOWRAP_WORD_SMART
				online_name.text = String(entry.get("display_name", "ART"))
				online_name.add_theme_font_size_override("font_size", UiScale.TYPE_BODY)
				online_name.add_theme_color_override("font_color", Color(0.176, 0.129, 0.094))
				online_v.add_child(online_name)
				var online_stats := Label.new()
				online_stats.text = _t("%d XP · %d Shift selesai" % [int(entry.get("xp", 0)), int(entry.get("completed_shifts", 0))], "%d XP · %d Shifts completed" % [int(entry.get("xp", 0)), int(entry.get("completed_shifts", 0))])
				online_stats.add_theme_font_size_override("font_size", UiScale.TYPE_CAPTION)
				online_stats.add_theme_color_override("font_color", Color(0.361, 0.263, 0.188))
				online_v.add_child(online_stats)
				online_row.add_child(online_v)
				online_card.add_child(online_row)
				_phone_os_body.add_child(online_card)

		var btn_share_lead := Button.new()
		btn_share_lead.set_meta("skip_auto_style", true)
		btn_share_lead.text = _t("Bagi Kartu Rapor Warga", "Share Citizen Report Card")
		_style_btn(btn_share_lead, Color(0.129, 0.431, 0.263), Color(0.10, 0.35, 0.20), Color(1.0, 1.0, 1.0))
		btn_share_lead.pressed.connect(func():
			_open_share_card_modal()
		)
		_phone_os_body.add_child(btn_share_lead)

	elif _phone_os_app == "skills":
		var sk_hdr := Label.new()
		sk_hdr.text = _t("Keahlian ART", "ART Skills")
		sk_hdr.add_theme_font_size_override("font_size", UiScale.TYPE_BODY)
		sk_hdr.add_theme_color_override("font_color", Color(0.541, 0.322, 0.118))
		_phone_os_body.add_child(sk_hdr)
		var sk_hint := Label.new()
		sk_hint.autowrap_mode = TextServer.AUTOWRAP_WORD_SMART
		sk_hint.text = _t("Latih keahlian lewat tugas harian. Perk istimewa terbuka di Lv.3.", "Practice each skill through daily chores. Special perks unlock at Lv.3.")
		sk_hint.add_theme_font_size_override("font_size", UiScale.TYPE_CAPTION)
		sk_hint.add_theme_color_override("font_color", Color(0.431, 0.337, 0.255))
		_phone_os_body.add_child(sk_hint)
		var skill_tabs := HBoxContainer.new()
		skill_tabs.add_theme_constant_override("separation", UiScale.SPACE_2)
		for skill_tab in [
			{"id": "skills", "label": _t("Keahlian", "Skills")},
			{"id": "practice", "label": _t("Latihan Harian", "Daily Practice")},
		]:
			var tab_id := String(skill_tab["id"])
			var tab_btn := Button.new()
			tab_btn.text = String(skill_tab["label"])
			tab_btn.custom_minimum_size = Vector2(0, UiScale.BUTTON_SM)
			tab_btn.size_flags_horizontal = Control.SIZE_EXPAND_FILL
			tab_btn.set_meta("skip_auto_style", true)
			tab_btn.set_meta("skip_autowrap", true)
			if tab_id == _phone_skills_tab:
				_style_btn(tab_btn, Color(0.176, 0.478, 0.325), Color(0.145, 0.396, 0.271), Color(1.0, 0.98, 0.94))
			else:
				_style_btn(tab_btn, Color(0.937, 0.890, 0.824), Color(0.86, 0.78, 0.68), Color(0.361, 0.263, 0.188))
			tab_btn.pressed.connect(func():
				_play_foley("ui_tab")
				_phone_skills_tab = tab_id
				_render_phone_app()
				call_deferred("_reset_phone_scroll_top")
			)
			skill_tabs.add_child(tab_btn)
		_phone_os_body.add_child(skill_tabs)
		var skill_section := VBoxContainer.new()
		skill_section.add_theme_constant_override("separation", UiScale.SPACE_2)
		_phone_os_body.add_child(skill_section)
		var practice_section := VBoxContainer.new()
		practice_section.add_theme_constant_override("separation", UiScale.SPACE_2)
		_phone_os_body.add_child(practice_section)
		var all_skill_xp: Dictionary = _save.get("skill_xp", {})
		for raw_skill in Progression.SKILL_KEYS:
			var skill_id := String(raw_skill)
			var skill_name := skill_id
			var skill_perk := ""
			match skill_id:
				"sweeping":
					skill_name = _t("Menyapu", "Sweeping")
					skill_perk = _t("Perk Lv.3: +1 Ketuk Cepat", "Lv.3 Perk: +1 Tap Boost")
				"tidiness":
					skill_name = _t("Merapikan", "Tidying")
					skill_perk = _t("Perk Lv.3: Boost 0,85 detik", "Lv.3 Perk: 0.85s Boost")
				"cooking":
					skill_name = _t("Memasak", "Cooking")
					skill_perk = _t("Perk Lv.3: Bekal makan gratis", "Lv.3 Perk: Free daily meal")
				"laundry":
					skill_name = _t("Mencuci & Menyetrika", "Laundry & Ironing")
					skill_perk = _t("Perk Lv.3: Tip +10%", "Lv.3 Perk: +10% Tip")
			var sxp := maxi(0, int(all_skill_xp.get(skill_id, 0)))
			var slevel := Progression.skill_level_from_xp(sxp)
			var maxed := slevel >= Progression.SKILL_THRESHOLDS.size()
			var floor_xp := int(Progression.SKILL_THRESHOLDS[clampi(slevel - 1, 0, Progression.SKILL_THRESHOLDS.size() - 1)])
			var next_xp := int(Progression.SKILL_THRESHOLDS[clampi(slevel, 0, Progression.SKILL_THRESHOLDS.size() - 1)])
			var skill_card := PanelContainer.new()
			skill_card.add_theme_stylebox_override("panel", _make_box(Color(1.0, 1.0, 1.0), Color(0.898, 0.831, 0.745), UiScale.RADIUS_MD, UiScale.SPACE_3, UiScale.SPACE_2))
			var skill_v := VBoxContainer.new()
			skill_v.add_theme_constant_override("separation", UiScale.SPACE_1)
			var skill_row := HBoxContainer.new()
			skill_row.add_theme_constant_override("separation", UiScale.SPACE_2)
			var skill_name_l := Label.new()
			skill_name_l.text = skill_name
			skill_name_l.size_flags_horizontal = Control.SIZE_EXPAND_FILL
			skill_name_l.add_theme_font_size_override("font_size", UiScale.TYPE_BODY)
			skill_name_l.add_theme_color_override("font_color", Color(0.176, 0.129, 0.094))
			skill_row.add_child(skill_name_l)
			_add_cozy_pill(skill_row, "Lv.%d" % slevel, Color(0.910, 0.961, 0.925), Color(0.129, 0.431, 0.263))
			skill_v.add_child(skill_row)
			var skill_bar := ProgressBar.new()
			skill_bar.custom_minimum_size = Vector2(0, 9)
			skill_bar.size_flags_horizontal = Control.SIZE_EXPAND_FILL
			skill_bar.max_value = 1.0 if maxed else float(maxi(1, next_xp - floor_xp))
			skill_bar.value = 1.0 if maxed else float(clampi(sxp - floor_xp, 0, maxi(1, next_xp - floor_xp)))
			skill_bar.show_percentage = false
			_style_bar(skill_bar, Color(0.176, 0.478, 0.325), Color(0.925, 0.890, 0.835))
			skill_v.add_child(skill_bar)
			var skill_progress_l := Label.new()
			if maxed:
				skill_progress_l.text = _t("Level maksimum · %d XP" % sxp, "Max level · %d XP" % sxp)
			else:
				skill_progress_l.text = _t("%d / %d XP menuju Lv.%d" % [maxi(0, sxp - floor_xp), next_xp - floor_xp, slevel + 1], "%d / %d XP to Lv.%d" % [maxi(0, sxp - floor_xp), next_xp - floor_xp, slevel + 1])
			skill_progress_l.add_theme_font_size_override("font_size", UiScale.TYPE_CAPTION)
			skill_progress_l.add_theme_color_override("font_color", Color(0.431, 0.337, 0.255))
			skill_v.add_child(skill_progress_l)
			var skill_perk_l := Label.new()
			skill_perk_l.text = skill_perk
			skill_perk_l.add_theme_font_size_override("font_size", UiScale.TYPE_CAPTION)
			skill_perk_l.add_theme_color_override("font_color", Color(0.541, 0.322, 0.118))
			skill_v.add_child(skill_perk_l)
			skill_card.add_child(skill_v)
			skill_section.add_child(skill_card)

		var practice_hdr := Label.new()
		practice_hdr.text = _t("Latihan Harian ART", "ART Daily Practice")
		practice_hdr.add_theme_font_size_override("font_size", UiScale.TYPE_BODY)
		practice_hdr.add_theme_color_override("font_color", Color(0.541, 0.322, 0.118))
		practice_section.add_child(practice_hdr)
		var practice_hint := Label.new()
		practice_hint.autowrap_mode = TextServer.AUTOWRAP_WORD_SMART
		practice_hint.text = _t("Empat belas latihan singkat untuk melatih keahlian. Setiap latihan memberi hadiah sekali sehari.", "Fourteen short exercises to sharpen your skills. Each exercise rewards you once a day.")
		practice_hint.add_theme_font_size_override("font_size", UiScale.TYPE_CAPTION)
		practice_hint.add_theme_color_override("font_color", Color(0.431, 0.337, 0.255))
		practice_section.add_child(practice_hint)
		var completed_practice: Array = HomeActivities.get_completed_today(_save, _today_date_str())
		for raw_practice_id in HomeActivities.ACTIVITIES:
			var practice_id := String(raw_practice_id)
			var practice_act: Dictionary = HomeActivities.ACTIVITIES[raw_practice_id]
			var practice_done := practice_id in completed_practice
			var mech_info: Dictionary = HomeActivities.get_mechanic_info(String(practice_act["mechanic"]), _loc())
			var practice_card := PanelContainer.new()
			practice_card.add_theme_stylebox_override("panel", _make_box(Color(1.0, 1.0, 1.0), Color(0.898, 0.831, 0.745), UiScale.RADIUS_MD, UiScale.SPACE_3, UiScale.SPACE_2))
			var practice_row := HBoxContainer.new()
			practice_row.add_theme_constant_override("separation", UiScale.SPACE_3)
			var practice_v := VBoxContainer.new()
			practice_v.size_flags_horizontal = Control.SIZE_EXPAND_FILL
			practice_v.add_theme_constant_override("separation", UiScale.SPACE_1)
			var practice_title := Label.new()
			practice_title.autowrap_mode = TextServer.AUTOWRAP_WORD_SMART
			practice_title.text = String(practice_act["title_en"] if _loc() == "en" else practice_act["title_id"])
			practice_title.add_theme_font_size_override("font_size", UiScale.TYPE_BODY)
			practice_title.add_theme_color_override("font_color", Color(0.176, 0.129, 0.094))
			practice_v.add_child(practice_title)
			var practice_meta_l := Label.new()
			practice_meta_l.autowrap_mode = TextServer.AUTOWRAP_WORD_SMART
			practice_meta_l.text = _t("%s · +%d XP keahlian · +%d Semangat" % [String(mech_info.get("label", "")), int(practice_act["reward_skill_xp"]), int(practice_act["reward_mood"])], "%s · +%d skill XP · +%d Mood" % [String(mech_info.get("label", "")), int(practice_act["reward_skill_xp"]), int(practice_act["reward_mood"])])
			practice_meta_l.add_theme_font_size_override("font_size", UiScale.TYPE_CAPTION)
			practice_meta_l.add_theme_color_override("font_color", Color(0.431, 0.337, 0.255))
			practice_v.add_child(practice_meta_l)
			practice_row.add_child(practice_v)
			var practice_btn := Button.new()
			practice_btn.custom_minimum_size = Vector2(92, UiScale.BUTTON_SM)
			practice_btn.set_meta("skip_auto_style", true)
			if practice_done:
				practice_btn.text = _t("Selesai ✓", "Done ✓")
				practice_btn.disabled = true
				_style_btn(practice_btn, Color(0.925, 0.894, 0.847), Color(0.82, 0.76, 0.68), Color(0.361, 0.263, 0.188))
			else:
				practice_btn.text = _t("Mulai", "Start")
				_style_btn(practice_btn, Color(0.129, 0.431, 0.263), Color(0.10, 0.35, 0.20), Color(1.0, 1.0, 1.0))
				practice_btn.pressed.connect(_open_practice_activity.bind(practice_id, true))
			practice_row.add_child(practice_btn)
			practice_card.add_child(practice_row)
			practice_section.add_child(practice_card)
		skill_section.visible = _phone_skills_tab == "skills"
		practice_section.visible = _phone_skills_tab == "practice"

	elif _phone_os_app == "achievements":
		var ach_hdr := Label.new()
		ach_hdr.text = _t("Prestasi ART RT 04", "ART RT 04 Achievements")
		ach_hdr.add_theme_font_size_override("font_size", UiScale.TYPE_BODY)
		ach_hdr.add_theme_color_override("font_color", Color(0.541, 0.322, 0.118))
		_phone_os_body.add_child(ach_hdr)
		var unlocked_ach: Array = _save.get("unlocked_badges", [])
		var ach_hint := Label.new()
		ach_hint.autowrap_mode = TextServer.AUTOWRAP_WORD_SMART
		ach_hint.text = _t("%d dari %d lencana terbuka · masing-masing memberi +25 XP." % [unlocked_ach.size(), Retention.BADGES.size()], "%d of %d badges unlocked · each grants +25 XP." % [unlocked_ach.size(), Retention.BADGES.size()])
		ach_hint.add_theme_font_size_override("font_size", UiScale.TYPE_CAPTION)
		ach_hint.add_theme_color_override("font_color", Color(0.431, 0.337, 0.255))
		_phone_os_body.add_child(ach_hint)
		for raw_bid in Retention.BADGES.keys():
			var badge_id := String(raw_bid)
			var badge: Dictionary = Retention.BADGES[badge_id]
			var badge_got: bool = badge_id in unlocked_ach
			var badge_card := PanelContainer.new()
			badge_card.add_theme_stylebox_override("panel", _make_box(Color(0.94, 0.98, 0.95) if badge_got else Color(1.0, 1.0, 1.0), Color(0.65, 0.84, 0.72) if badge_got else Color(0.898, 0.831, 0.745), UiScale.RADIUS_MD, UiScale.SPACE_3, UiScale.SPACE_2))
			var badge_row := HBoxContainer.new()
			badge_row.add_theme_constant_override("separation", UiScale.SPACE_2)
			var badge_star := Label.new()
			badge_star.text = "★" if badge_got else "☆"
			badge_star.custom_minimum_size = Vector2(26, 0)
			badge_star.add_theme_font_size_override("font_size", UiScale.TYPE_TITLE)
			badge_star.add_theme_color_override("font_color", Color(0.52, 0.34, 0.06) if badge_got else Color(0.45, 0.36, 0.27))
			badge_row.add_child(badge_star)
			var badge_v := VBoxContainer.new()
			badge_v.size_flags_horizontal = Control.SIZE_EXPAND_FILL
			badge_v.add_theme_constant_override("separation", UiScale.SPACE_1)
			var badge_title := Label.new()
			badge_title.autowrap_mode = TextServer.AUTOWRAP_WORD_SMART
			badge_title.text = String(badge["label_en"] if _loc() == "en" else badge["label_id"])
			badge_title.add_theme_font_size_override("font_size", UiScale.TYPE_BODY)
			badge_title.add_theme_color_override("font_color", Color(0.176, 0.129, 0.094))
			badge_v.add_child(badge_title)
			var badge_desc := Label.new()
			badge_desc.autowrap_mode = TextServer.AUTOWRAP_WORD_SMART
			badge_desc.text = String(badge["desc_en"] if _loc() == "en" else badge["desc_id"])
			badge_desc.add_theme_font_size_override("font_size", UiScale.TYPE_CAPTION)
			badge_desc.add_theme_color_override("font_color", Color(0.361, 0.263, 0.188))
			badge_v.add_child(badge_desc)
			badge_row.add_child(badge_v)
			_add_cozy_pill(badge_row, _t("✓ Terbuka", "✓ Unlocked") if badge_got else _t("Terkunci", "Locked"), Color(0.910, 0.961, 0.925) if badge_got else Color(0.945, 0.918, 0.878), Color(0.129, 0.431, 0.263) if badge_got else Color(0.361, 0.263, 0.188))
			badge_card.add_child(badge_row)
			_phone_os_body.add_child(badge_card)
	_enable_drag_scroll_content(_phone_os_body)

func _reset_phone_scroll_top() -> void:
	if _phone_os_body == null:
		return
	var sc := _phone_os_body.get_parent() as ScrollContainer
	if sc != null:
		sc.scroll_vertical = 0

func _reduce_motion_enabled() -> bool:
	return bool(_save.get("reduce_motion", false)) or bool(_system_accessibility.get("reduce_motion", false))

func _refresh_system_accessibility() -> void:
	_system_accessibility = ArtAccessibility.system_preferences()

func _on_gui_focus_changed(control: Control) -> void:
	if not bool(_save.get("read_aloud", false)) or control == null:
		return
	_speak_ui(ArtAccessibility.speech_name_for(control))

func _speak_ui(text_value: String, interrupt: bool = true) -> bool:
	if not bool(_save.get("read_aloud", false)) or _smoke_mode or _capture_path != "":
		return false
	var speech := ArtAccessibility.clean_speech(text_value)
	if speech == "":
		return false
	var now := Time.get_ticks_msec()
	if speech == _narrator_last_text and now - _narrator_last_msec < 500:
		return false
	_narrator_last_text = speech
	_narrator_last_msec = now
	return ArtAccessibility.speak(speech, _loc(), interrupt)

func _apply_ui_scale() -> void:
	Settings.apply_ui_scale(get_window(), _save.get("ui_scale", "100"))

func _conversation_camera_allowed() -> bool:
	if player == null or _conversation_camera_npc == null or _photo_mode or _practice_active:
		return false
	if _reduce_motion_enabled():
		return false
	if not (_conversation_camera_npc is Dictionary):
		return false
	if _conversation_camera_until_msec <= 0 or Time.get_ticks_msec() > _conversation_camera_until_msec:
		return false
	if _title_wrap != null and _title_wrap.visible:
		return false
	if _onboarding_wrap != null and _onboarding_wrap.visible:
		return false
	if _modal_backdrop != null and _modal_backdrop.visible:
		return false
	if _phone_os_wrap != null and _phone_os_wrap.visible:
		return false
	if _dialogue_bar != null and _dialogue_bar.visible:
		return false
	if _tutorial_panel != null and _tutorial_panel.visible:
		return false
	if _spotlight_wrap != null and _spotlight_wrap.visible:
		return false
	if _in_shift and bool(_call_state.get("active_call", false)):
		return false
	if player.velocity.length() > 0.25:
		return false
	var node_val: Variant = _conversation_camera_npc.get("node", null)
	if not (node_val is Node3D) or not is_instance_valid(node_val):
		return false
	var npc_node := node_val as Node3D
	var offset := Vector2(npc_node.global_position.x - player.global_position.x, npc_node.global_position.z - player.global_position.z)
	return offset.length() <= 3.6

func _conversation_camera_pose() -> Dictionary:
	if player == null or _conversation_camera_npc == null or not (_conversation_camera_npc is Dictionary):
		return {}
	var node_val: Variant = _conversation_camera_npc.get("node", null)
	if not (node_val is Node3D) or not is_instance_valid(node_val):
		return {}
	var npc_node := node_val as Node3D
	var npc_pos := to_local(npc_node.global_position)
	var player_pos := player.position
	var midpoint := (player_pos + npc_pos) * 0.5
	var base_offset := ArtAtmosphere.get_camera_offset("street" if _world_mode == "market" or _world_mode == "garden" else _world_mode)
	var base_dir := Vector3(base_offset.x, 0.0, base_offset.z)
	if base_dir.length_squared() < 0.0001:
		base_dir = Vector3(0.0, 0.0, 1.0)
	base_dir = base_dir.normalized()
	var pair_vec := Vector3(npc_pos.x - player_pos.x, 0.0, npc_pos.z - player_pos.z)
	var side_dir := Vector3(-pair_vec.z, 0.0, pair_vec.x)
	if side_dir.length_squared() < 0.0001:
		side_dir = Vector3(base_dir.z, 0.0, -base_dir.x)
	side_dir = side_dir.normalized()
	if side_dir.dot(base_dir) < 0.0:
		side_dir = -side_dir
	var view_dir := (base_dir * 0.55 + side_dir * 0.85).normalized()
	var cam_pos := midpoint + view_dir * CONVERSATION_CAM_DISTANCE + Vector3(0.0, CONVERSATION_CAM_HEIGHT, 0.0)
	var cam_look := midpoint + Vector3(0.0, CONVERSATION_CAM_LOOK_HEIGHT, 0.0)
	return {"position": cam_pos, "look": cam_look, "fov": CONVERSATION_CAM_FOV}

func _home_hero_camera_allowed() -> bool:
	if _world_mode != "home" or _in_shift or _is_sleeping or player == null:
		return false
	if _reduce_motion_enabled():
		return false
	if _conversation_camera_allowed() or _conversation_camera_blend > 0.001:
		return false
	if _practice_active or _photo_mode:
		return false
	if _title_wrap != null and _title_wrap.visible:
		return false
	if _onboarding_wrap != null and _onboarding_wrap.visible:
		return false
	if _modal_backdrop != null and _modal_backdrop.visible:
		return false
	if _phone_os_wrap != null and _phone_os_wrap.visible:
		return false
	if _dialogue_bar != null and _dialogue_bar.visible:
		return false
	return player.velocity.length() <= 0.04

func _open_onboarding() -> void:
	if _title_wrap != null:
		_title_wrap.visible = false
	_home_idle_seconds = 0.0
	_home_hero_blend = 0.0
	_conversation_camera_npc = null
	_conversation_camera_until_msec = 0
	_conversation_camera_blend = 0.0
	_ob_style = String(_save.get("starter_style", "cepol"))
	_ob_skin = String(_save.get("skin_hex", "#CA8E5E"))
	_ob_color = String(_save.get("outfit_color_hex", "#4E7D63"))
	if _ob_name_edit != null:
		_ob_name_edit.text = String(_save.get("player_name", "Mbak Sari"))
	if _onboarding_wrap != null:
		_onboarding_wrap.visible = true
	_apply_mobile_safe_area()
	var ob_vp := get_viewport().get_visible_rect().size
	var ob_is_port := ob_vp.x < ob_vp.y
	# Frame inward into the sunlit Kos room (window + framed wall art + bed) with ZERO exterior void
	cam.fov = 48.0 if not ob_is_port else 62.0
	cam.position = player.position + (Vector3(-0.18, 1.34, 2.38) if ob_is_port else Vector3(1.18, 1.24, 1.88))
	cam.look_at(player.position + (Vector3(0.0, 0.62, 0.0) if ob_is_port else Vector3(0.32, 0.88, -0.35)), Vector3.UP)
	if _ob_portrait_light == null:
		_ob_portrait_light = OmniLight3D.new()
		_ob_portrait_light.light_color = Color(1.0, 0.94, 0.86)
		_ob_portrait_light.light_energy = 1.25
		_ob_portrait_light.omni_range = 4.2
		_ob_portrait_light.shadow_enabled = false
		add_child(_ob_portrait_light)
	_ob_portrait_light.position = player.position + Vector3(-0.65, 1.65, 1.35)
	_ob_portrait_light.visible = true
	_preview_onboarding_character()
	_refresh_onboarding_texts()
	if _ob_btn_start != null:
		call_deferred("_defer_grab_focus", _ob_btn_start)
	_sync_ambient_audio()

func _preview_onboarding_character() -> void:
	var mpath := "res://assets/models/char_art_hijab.glb" if _ob_style == "hijab" else "res://assets/models/char_art.glb"
	player.load_outfit(String(_save.get("equipped_outfit_id", "starter_kasual")), mpath, _ob_color, _ob_skin)
	SceneVisuals.apply_unified_material_pass(player, false, false, _ensure_outline(), _actor_mat_cache)
	player.reapply_tints()
	_refresh_onboarding_texts()

func _refresh_onboarding_texts() -> void:
	if _onboarding_wrap == null or not _onboarding_wrap.visible:
		return
	_ob_title.text = _t("Buat Karakter ART", "Create ART Character")
	if _ob_subtitle != null:
		_ob_subtitle.text = _t("Kamar Kos · Hari 1", "Kos Room · Day 1")
	_ob_story.text = _t(
		"Merantau ke kota demi masa depan lebih baik. Mulai dari kamar kos sederhana, bantu rumah Majikan, raih reputasi ★5!",
		"Arriving in the city for a brighter future. Start from a cozy kos room, help employers, and earn a ★5 reputation!"
	)
	if _ob_name_lbl != null:
		_ob_name_lbl.text = _t("Nama Panggilan ART", "ART Nickname")
	if _ob_skin_lbl != null:
		_ob_skin_lbl.text = _t("Warna Kulit", "Skin Tone")
	for entry in _ob_skin_btns:
		var chip: PanelContainer = entry["chip"]
		var lbl_s: Label = entry["lbl"]
		var is_sel_sk := (_ob_skin == String(entry["hex"]))
		lbl_s.text = String(entry["en"] if _loc() == "en" else entry["id"])
		lbl_s.add_theme_color_override("font_color", Color(0.118, 0.357, 0.227) if is_sel_sk else Color(0.176, 0.129, 0.094))
		chip.add_theme_stylebox_override("panel", _make_box(Color(0.914, 0.957, 0.933) if is_sel_sk else Color(1.0, 1.0, 1.0), Color(0.176, 0.478, 0.325) if is_sel_sk else Color(0.875, 0.796, 0.698), UiScale.RADIUS_XL, UiScale.SPACE_0, UiScale.SPACE_0))
	if _ob_daster_lbl != null:
		_ob_daster_lbl.text = _t("Warna Daster Batik", "Batik Daster Color")
	for c_entry in _ob_col_btns:
		var c_card: PanelContainer = c_entry["card"]
		var c_dot: Label = c_entry["dot"]
		var c_lbl: Label = c_entry["lbl"]
		var ch := String(c_entry["hex"])
		var nm := String(c_entry["en"] if _loc() == "en" else c_entry["id"])
		var is_sel := (_ob_color == ch)
		c_dot.text = "✓" if is_sel else ""
		c_lbl.text = nm
		c_lbl.add_theme_color_override("font_color", Color(0.118, 0.357, 0.227) if is_sel else Color(0.176, 0.129, 0.094))
		c_card.add_theme_stylebox_override("panel", _make_box(Color(0.914, 0.957, 0.933) if is_sel else Color(1.0, 1.0, 1.0), Color(0.176, 0.478, 0.325) if is_sel else Color(0.875, 0.796, 0.698), UiScale.RADIUS_MD, UiScale.SPACE_1, UiScale.SPACE_1))
	_ob_btn_lang.text = "EN" if _loc() == "id" else "ID"
	_ob_btn_cepol.text = _t("Cepol (Daster)", "Bun (Daster)")
	_ob_btn_hijab.text = _t("Hijab (Bergo)", "Hijab (Bergo)")
	if _ob_btn_back != null:
		_ob_btn_back.text = _t("← Judul", "← Title")
	_style_btn(_ob_btn_cepol, Color(0.176, 0.478, 0.325) if _ob_style == "cepol" else Color(0.937, 0.890, 0.824, 0.0), Color(0.145, 0.396, 0.271) if _ob_style == "cepol" else Color(0, 0, 0, 0), Color(1.0, 1.0, 1.0) if _ob_style == "cepol" else Color(0.361, 0.263, 0.188))
	_style_btn(_ob_btn_hijab, Color(0.176, 0.478, 0.325) if _ob_style == "hijab" else Color(0.937, 0.890, 0.824, 0.0), Color(0.145, 0.396, 0.271) if _ob_style == "hijab" else Color(0, 0, 0, 0), Color(1.0, 1.0, 1.0) if _ob_style == "hijab" else Color(0.361, 0.263, 0.188))
	_ob_btn_start.text = _t("Mulai Kerja! (Hari 1) →", "Start Working! (Day 1) →")
	if _ob_season_lbl != null:
		_ob_season_lbl.text = _t("Musim 1: Karier ART (Lv 1-20)  ·  Musim 2: Segera Hadir", "Season 1: Homekeeper (Lv 1-20)  ·  Season 2: Coming Soon")

func _finish_onboarding() -> void:
	_unlock_audio()
	var nm := _ob_name_edit.text if _ob_name_edit != null else "Mbak Sari"
	var res := Progression.complete_onboarding(_save, nm, _ob_style, _ob_skin, _ob_color)
	_save = res["save"]
	SaveStore.save_to_slot(_save, _active_slot)
	if _onboarding_wrap != null:
		_onboarding_wrap.visible = false
	if _ob_portrait_light != null:
		_ob_portrait_light.visible = false
	if cam != null:
		cam.fov = 68.0
	_sync_player_outfit()
	_play_sfx(_wav_fanfare)
	_refresh_hud()
	_sync_ambient_audio()
	if not _smoke_mode and _capture_path == "":
		_start_intro_cutscene()
	else:
		_maybe_show_chapter_modal(String(_save.get("active_tier_id", "kamar_kos")))

func _run_headless_smoke_test() -> void:
	_save = Progression.create_player_save()
	_enter_home_mode()
	assert(_world_mode == "home")
	_enter_street_mode("home")
	assert(_world_mode == "street")
	assert(_street_npcs_data.size() >= 2)
	_talk_to_street_npc(_street_npcs_data[0])
	assert(int(_save["mood"]) == 77)
	var market_portal: Node3D = null
	for raw_market_portal in _portal_nodes:
		var market_portal_node := raw_market_portal as Node3D
		if String(market_portal_node.get_meta("portal_id", "")) == "enter_market":
			market_portal = market_portal_node
			break
	assert(market_portal != null)
	player.position = market_portal.position
	_trigger_world_action()
	assert(_world_mode == "market")
	assert(_street_npcs_data.size() == 4)
	assert(_portal_nodes.size() == 1)
	_open_market_modal(_street_npcs_data[0])
	assert(_modal_backdrop != null and _modal_backdrop.visible)
	_modal_backdrop.visible = false
	player.position = (_portal_nodes[0] as Node3D).position
	_trigger_world_action()
	assert(_world_mode == "street")
	var hall_portal: Node3D = null
	for raw_hall_portal in _portal_nodes:
		var hall_portal_node := raw_hall_portal as Node3D
		if String(hall_portal_node.get_meta("portal_id", "")) == "enter_hall":
			hall_portal = hall_portal_node
			break
	assert(hall_portal != null)
	player.position = hall_portal.position
	_trigger_world_action()
	assert(_world_mode == "hall")
	assert(_street_npcs_data.size() == 2)
	assert(_portal_nodes.size() == 2)
	_open_hall_modal()
	assert(_modal_backdrop != null and _modal_backdrop.visible)
	_modal_backdrop.visible = false
	var smoke_event_day := int(_save.get("day", 1))
	var smoke_event_marker := int(_save.get("seasonal_event_day", 0))
	var smoke_event_balance := int(_save.get("balance_rp", 0))
	var smoke_event_fund := int(_save.get("community_fund_rp", 0))
	var smoke_event_xp := int(_save.get("xp", 0))
	var smoke_event_mood := int(_save.get("mood", 0))
	var smoke_event_log: Array = (_save.get("daily_log", []) as Array).duplicate(true)
	_save["day"] = 11
	_save["seasonal_event_day"] = 0
	_save["balance_rp"] = 100000
	_save["community_fund_rp"] = 0
	_save["xp"] = 0
	_save["mood"] = 50
	_open_hall_modal()
	assert(_modal_backdrop != null and _modal_backdrop.visible)
	var smoke_event_btn: Button = null
	for raw_smoke_event_btn in _modal_list.find_children("*", "Button", true, false):
		var smoke_event_candidate := raw_smoke_event_btn as Button
		if String(smoke_event_candidate.get_meta("hall_action", "")) == "seasonal":
			smoke_event_btn = smoke_event_candidate
			break
	assert(smoke_event_btn != null)
	smoke_event_btn.emit_signal("pressed")
	assert(int(_save.get("seasonal_event_day", 0)) == 11)
	assert(int(_save.get("balance_rp", 0)) == 95000)
	assert(int(_save.get("xp", 0)) == 10)
	assert(int(_save.get("mood", 0)) == 56)
	assert(int(_save.get("community_fund_rp", 0)) == 0)
	_modal_backdrop.visible = false
	_save["day"] = smoke_event_day
	_save["seasonal_event_day"] = smoke_event_marker
	_save["balance_rp"] = smoke_event_balance
	_save["community_fund_rp"] = smoke_event_fund
	_save["xp"] = smoke_event_xp
	_save["mood"] = smoke_event_mood
	_save["daily_log"] = smoke_event_log
	player.position = Vector3(0.0, 0.0, 1.65)
	_trigger_world_action()
	assert(_world_mode == "street")
	_enter_garden_mode()
	assert(_world_mode == "garden")
	assert(_street_npcs_data.is_empty())
	assert(_portal_nodes.size() == 2)
	_open_garden_modal()
	assert(_modal_backdrop != null and _modal_backdrop.visible)
	_modal_backdrop.visible = false
	player.position = Vector3(3.0, 0.0, 1.6)
	_trigger_world_action()
	assert(_world_mode == "street")
	var office_portal: Node3D = null
	for raw_office_portal in _portal_nodes:
		var office_portal_node := raw_office_portal as Node3D
		if String(office_portal_node.get_meta("portal_id", "")) == "enter_office":
			office_portal = office_portal_node
			break
	assert(office_portal != null)
	player.position = office_portal.position
	_trigger_world_action()
	assert(_world_mode == "office")
	assert(_street_npcs_data.is_empty())
	assert(_portal_nodes.size() == 2)
	var smoke_office_day := int(_save.get("day", 1))
	var smoke_office_marker := int(_save.get("career_office_day", 0))
	var smoke_office_xp := int(_save.get("xp", 0))
	var smoke_office_mood := int(_save.get("mood", 0))
	var smoke_office_log: Array = (_save.get("daily_log", []) as Array).duplicate(true)
	_save["day"] = 12
	_save["career_office_day"] = 0
	_save["xp"] = 0
	_save["mood"] = 50
	_save["daily_log"] = []
	_open_office_modal()
	assert(_modal_backdrop != null and _modal_backdrop.visible)
	var smoke_office_btn: Button = null
	for raw_smoke_office_btn in _modal_list.find_children("*", "Button", true, false):
		var smoke_office_candidate := raw_smoke_office_btn as Button
		if String(smoke_office_candidate.get_meta("career_action", "")) == "consult":
			smoke_office_btn = smoke_office_candidate
			break
	assert(smoke_office_btn != null)
	smoke_office_btn.emit_signal("pressed")
	assert(int(_save.get("career_office_day", 0)) == 12)
	assert(int(_save.get("xp", 0)) == 4)
	assert(int(_save.get("mood", 0)) == 53)
	assert(Settings.get_daily_log(_save).size() == 1)
	_modal_backdrop.visible = false
	_save["day"] = smoke_office_day
	_save["career_office_day"] = smoke_office_marker
	_save["xp"] = smoke_office_xp
	_save["mood"] = smoke_office_mood
	_save["daily_log"] = smoke_office_log
	var office_exit_portal: Node3D = null
	for raw_office_exit in _portal_nodes:
		var office_exit_node := raw_office_exit as Node3D
		if String(office_exit_node.get_meta("portal_id", "")) == "exit_office":
			office_exit_portal = office_exit_node
			break
	assert(office_exit_portal != null)
	player.position = office_exit_portal.position
	_trigger_world_action()
	assert(_world_mode == "street")
	var warung_portal: Node3D = null
	for raw_warung_portal in _portal_nodes:
		var warung_portal_node := raw_warung_portal as Node3D
		if String(warung_portal_node.get_meta("portal_id", "")) == "enter_warung":
			warung_portal = warung_portal_node
			break
	assert(warung_portal != null)
	player.position = warung_portal.position
	_trigger_world_action()
	assert(_world_mode == "warung")
	assert(_street_npcs_data.size() == 1)
	assert(_portal_nodes.size() == 2)
	_open_warung_modal()
	assert(_modal_backdrop != null and _modal_backdrop.visible)
	_modal_backdrop.visible = false
	var warung_exit_portal: Node3D = null
	for raw_warung_exit in _portal_nodes:
		var warung_exit_node := raw_warung_exit as Node3D
		if String(warung_exit_node.get_meta("portal_id", "")) == "exit_warung":
			warung_exit_portal = warung_exit_node
			break
	assert(warung_exit_portal != null)
	player.position = warung_exit_portal.position
	_trigger_world_action()
	assert(_world_mode == "street")
	var bal_before_abort := int(_save["balance_rp"])
	_start_shift()
	assert(_in_shift)
	_finish_shift()
	assert(int(_save["balance_rp"]) == bal_before_abort)
	_start_shift()
	assert(_in_shift)
	_on_distract("playing_game")
	_call_state = MajikanCall.start_call(_call_state, "Smoke check call")
	_on_answer_call()
	for cid in (_shift["assigned_ids"] as Array).duplicate():
		_active_chore_id = String(cid)
		_finish_active_chore()
	_finish_shift()
	assert(not _in_shift)
	assert(int(_save["balance_rp"]) > 0)
	assert(int(_save["xp"]) > 0)
	SaveStore.save_to_path(_save, "user://smoke_test_v1.json")
	print("MAIN_GAME SMOKE TEST PASS: balance=%d xp=%d mood=%d" % [int(_save["balance_rp"]), int(_save["xp"]), int(_save["mood"])])
	get_tree().quit(0)

func _build_practice_overlay() -> void:
	_practice_backdrop = ColorRect.new()
	_practice_backdrop.color = Color(0.09, 0.07, 0.05, 0.66)
	_practice_backdrop.set_anchors_preset(Control.PRESET_FULL_RECT)
	_practice_backdrop.visible = false
	_practice_backdrop.z_index = 30
	_practice_backdrop.mouse_filter = Control.MOUSE_FILTER_STOP
	hud.add_child(_practice_backdrop)

	var center := CenterContainer.new()
	center.set_anchors_preset(Control.PRESET_FULL_RECT)
	center.mouse_filter = Control.MOUSE_FILTER_IGNORE
	_practice_backdrop.add_child(center)

	_practice_card = PanelContainer.new()
	_practice_card.custom_minimum_size = Vector2(620, 0)
	_practice_card.size_flags_horizontal = Control.SIZE_SHRINK_CENTER
	_practice_card.add_theme_stylebox_override("panel", _make_box(Color(1.0, 0.973, 0.933, 0.995), Color(0.776, 0.612, 0.427, 0.98), UiScale.RADIUS_LG, UiScale.SPACE_4, UiScale.SPACE_3))
	center.add_child(_practice_card)
	var pv := VBoxContainer.new()
	pv.add_theme_constant_override("separation", UiScale.SPACE_0)
	_practice_card.add_child(pv)

	_practice_header = PanelContainer.new()
	_practice_header.add_theme_stylebox_override("panel", _make_box(Color(0.129, 0.431, 0.263), Color(0.35, 0.58, 0.41), UiScale.RADIUS_MD, UiScale.SPACE_4, UiScale.SPACE_3))
	var hdr := HBoxContainer.new()
	hdr.add_theme_constant_override("separation", UiScale.SPACE_3)
	_practice_header.add_child(hdr)
	_practice_badge = TextureRect.new()
	_practice_badge.custom_minimum_size = Vector2(UiScale.ICON_XL, UiScale.ICON_XL)
	_practice_badge.size_flags_vertical = Control.SIZE_SHRINK_CENTER
	_practice_badge.expand_mode = TextureRect.EXPAND_IGNORE_SIZE
	_practice_badge.stretch_mode = TextureRect.STRETCH_KEEP_ASPECT_CENTERED
	_practice_badge.mouse_filter = Control.MOUSE_FILTER_IGNORE
	hdr.add_child(_practice_badge)
	var hdr_text := VBoxContainer.new()
	hdr_text.size_flags_horizontal = Control.SIZE_EXPAND_FILL
	hdr_text.add_theme_constant_override("separation", UiScale.SPACE_1)
	_practice_kicker = Label.new()
	_practice_kicker.text = _t("LATIHAN HARIAN", "DAILY PRACTICE")
	_practice_kicker.add_theme_font_size_override("font_size", UiScale.TYPE_CAPTION)
	_practice_kicker.add_theme_color_override("font_color", Color(1.0, 0.93, 0.78, 0.92))
	hdr_text.add_child(_practice_kicker)
	_practice_title = Label.new()
	_practice_title.size_flags_horizontal = Control.SIZE_EXPAND_FILL
	_practice_title.autowrap_mode = TextServer.AUTOWRAP_WORD_SMART
	_practice_title.add_theme_font_size_override("font_size", UiScale.TYPE_SUBHEAD)
	_practice_title.add_theme_color_override("font_color", Color(1.0, 0.985, 0.95))
	hdr_text.add_child(_practice_title)
	_practice_subtitle = Label.new()
	_practice_subtitle.autowrap_mode = TextServer.AUTOWRAP_WORD_SMART
	_practice_subtitle.add_theme_font_size_override("font_size", UiScale.TYPE_CAPTION)
	_practice_subtitle.add_theme_color_override("font_color", Color(1.0, 0.95, 0.88, 0.88))
	hdr_text.add_child(_practice_subtitle)
	_practice_meta = HFlowContainer.new()
	_practice_meta.size_flags_horizontal = Control.SIZE_EXPAND_FILL
	_practice_meta.add_theme_constant_override("h_separation", UiScale.SPACE_2)
	_practice_meta.add_theme_constant_override("v_separation", UiScale.SPACE_1)
	hdr_text.add_child(_practice_meta)
	hdr.add_child(hdr_text)
	var practice_close := Button.new()
	practice_close.text = "×"
	practice_close.custom_minimum_size = Vector2(44, UiScale.BUTTON_SM)
	practice_close.set_meta("skip_auto_style", true)
	_style_btn(practice_close, Color(1.0, 0.973, 0.933), Color(0.88, 0.80, 0.67), Color(0.176, 0.129, 0.094))
	practice_close.pressed.connect(_close_practice_activity)
	hdr.add_child(practice_close)
	_practice_close_btn = practice_close
	pv.add_child(_practice_header)

	var body_margin := MarginContainer.new()
	body_margin.add_theme_constant_override("margin_left", UiScale.SPACE_4)
	body_margin.add_theme_constant_override("margin_right", UiScale.SPACE_4)
	body_margin.add_theme_constant_override("margin_top", UiScale.SPACE_4)
	body_margin.add_theme_constant_override("margin_bottom", UiScale.SPACE_4)
	pv.add_child(body_margin)
	var body_row := HBoxContainer.new()
	body_row.add_theme_constant_override("separation", UiScale.SPACE_4)
	body_margin.add_child(body_row)

	_practice_side = PanelContainer.new()
	_practice_side.custom_minimum_size = Vector2(225, 0)
	_practice_side.add_theme_stylebox_override("panel", _make_box(Color(0.961, 0.929, 0.878, 0.92), Color(0.86, 0.78, 0.67), UiScale.RADIUS_MD, UiScale.SPACE_3, UiScale.SPACE_3))
	body_row.add_child(_practice_side)
	var side_v := VBoxContainer.new()
	side_v.add_theme_constant_override("separation", UiScale.SPACE_2)
	_practice_side.add_child(side_v)
	_practice_side_kicker = Label.new()
	_practice_side_kicker.text = _t("JALUR KEAHLIAN", "SKILL PATH")
	_practice_side_kicker.add_theme_font_size_override("font_size", UiScale.TYPE_CAPTION)
	_practice_side_kicker.add_theme_color_override("font_color", Color(0.541, 0.322, 0.118))
	side_v.add_child(_practice_side_kicker)
	var side_skill_row := HBoxContainer.new()
	side_skill_row.add_theme_constant_override("separation", UiScale.SPACE_2)
	_practice_side_skill = Label.new()
	_practice_side_skill.size_flags_horizontal = Control.SIZE_EXPAND_FILL
	_practice_side_skill.add_theme_font_size_override("font_size", UiScale.TYPE_BODY)
	_practice_side_skill.add_theme_color_override("font_color", Color(0.176, 0.129, 0.094))
	side_skill_row.add_child(_practice_side_skill)
	_practice_side_level = Label.new()
	_practice_side_level.add_theme_font_size_override("font_size", UiScale.TYPE_CAPTION)
	_practice_side_level.add_theme_color_override("font_color", Color(0.176, 0.478, 0.325))
	side_skill_row.add_child(_practice_side_level)
	side_v.add_child(side_skill_row)
	_practice_side_bar = ProgressBar.new()
	_practice_side_bar.custom_minimum_size = Vector2(0, 9)
	_practice_side_bar.show_percentage = false
	_style_bar(_practice_side_bar, Color(0.176, 0.478, 0.325), Color(0.88, 0.84, 0.78))
	side_v.add_child(_practice_side_bar)
	_practice_side_next = Label.new()
	_practice_side_next.autowrap_mode = TextServer.AUTOWRAP_WORD_SMART
	_practice_side_next.add_theme_font_size_override("font_size", UiScale.TYPE_CAPTION)
	_practice_side_next.add_theme_color_override("font_color", Color(0.431, 0.337, 0.255))
	side_v.add_child(_practice_side_next)
	var side_divider := ColorRect.new()
	side_divider.custom_minimum_size = Vector2(0, 1)
	side_divider.color = Color(0.86, 0.78, 0.67)
	side_divider.mouse_filter = Control.MOUSE_FILTER_IGNORE
	side_v.add_child(side_divider)
	_practice_progress_label = Label.new()
	_practice_progress_label.add_theme_font_size_override("font_size", UiScale.TYPE_CAPTION)
	_practice_progress_label.add_theme_color_override("font_color", Color(0.361, 0.263, 0.188))
	side_v.add_child(_practice_progress_label)
	_practice_progress = ProgressBar.new()
	_practice_progress.custom_minimum_size = Vector2(0, 9)
	_practice_progress.show_percentage = false
	_style_bar(_practice_progress, Color(0.78, 0.53, 0.24), Color(0.88, 0.84, 0.78))
	side_v.add_child(_practice_progress)
	_practice_side_hint = Label.new()
	_practice_side_hint.autowrap_mode = TextServer.AUTOWRAP_WORD_SMART
	_practice_side_hint.add_theme_font_size_override("font_size", UiScale.TYPE_CAPTION)
	_practice_side_hint.add_theme_color_override("font_color", Color(0.431, 0.337, 0.255))
	side_v.add_child(_practice_side_hint)

	var main_col := VBoxContainer.new()
	main_col.size_flags_horizontal = Control.SIZE_EXPAND_FILL
	main_col.add_theme_constant_override("separation", UiScale.SPACE_2)
	body_row.add_child(main_col)

	_practice_scroll = ScrollContainer.new()
	_practice_scroll.custom_minimum_size = Vector2(0, 300)
	_practice_scroll.size_flags_vertical = Control.SIZE_EXPAND_FILL
	_practice_scroll.horizontal_scroll_mode = ScrollContainer.SCROLL_MODE_DISABLED
	main_col.add_child(_practice_scroll)
	_practice_stage = VBoxContainer.new()
	_practice_stage.size_flags_horizontal = Control.SIZE_EXPAND_FILL
	_practice_stage.add_theme_constant_override("separation", UiScale.SPACE_2)
	_practice_scroll.add_child(_practice_stage)

	_practice_feedback = Label.new()
	_practice_feedback.custom_minimum_size = Vector2(0, 22)
	_practice_feedback.autowrap_mode = TextServer.AUTOWRAP_WORD_SMART
	_practice_feedback.add_theme_font_size_override("font_size", UiScale.TYPE_BODY)
	_practice_feedback.add_theme_color_override("font_color", Color(0.361, 0.263, 0.188))
	main_col.add_child(_practice_feedback)

func _practice_skill_name(skill_id: String) -> String:
	match skill_id:
		"sweeping":
			return _t("Menyapu", "Sweeping")
		"tidiness":
			return _t("Merapikan", "Tidying")
		"cooking":
			return _t("Memasak", "Cooking")
		"laundry":
			return _t("Mencuci & Menyetrika", "Laundry & Ironing")
	return skill_id

func _practice_skill_icon_name(skill_id: String) -> String:
	match skill_id:
		"sweeping":
			return "icon_broom"
		"tidiness":
			return "app_room"
		"cooking":
			return "app_shop"
		"laundry":
			return "app_wardrobe"
	return "app_skills"

func _practice_skill_style(skill_id: String) -> Dictionary:
	match skill_id:
		"sweeping":
			return {
				"header": Color(0.44, 0.29, 0.10),
				"border": Color(0.80, 0.60, 0.31),
				"backdrop": Color(0.13, 0.09, 0.05, 0.78),
				"bar": Color(0.83, 0.58, 0.23),
			}
		"tidiness":
			return {
				"header": Color(0.10, 0.32, 0.25),
				"border": Color(0.40, 0.62, 0.46),
				"backdrop": Color(0.03, 0.11, 0.10, 0.78),
				"bar": Color(0.25, 0.58, 0.42),
			}
		"cooking":
			return {
				"header": Color(0.50, 0.22, 0.12),
				"border": Color(0.84, 0.52, 0.30),
				"backdrop": Color(0.16, 0.06, 0.04, 0.78),
				"bar": Color(0.82, 0.44, 0.22),
			}
		"laundry":
			return {
				"header": Color(0.16, 0.27, 0.44),
				"border": Color(0.50, 0.64, 0.80),
				"backdrop": Color(0.03, 0.08, 0.15, 0.78),
				"bar": Color(0.33, 0.50, 0.74),
			}
	return {
		"header": Color(0.129, 0.431, 0.263),
		"border": Color(0.37, 0.58, 0.42),
		"backdrop": Color(0.09, 0.07, 0.05, 0.72),
		"bar": Color(0.176, 0.478, 0.325),
	}

func _apply_practice_style(skill_id: String) -> void:
	if _practice_card == null or _practice_header == null:
		return
	var style := _practice_skill_style(skill_id)
	var header: Color = style["header"]
	var border: Color = style["border"]
	var backdrop: Color = style["backdrop"]
	var bar: Color = style["bar"]
	_practice_backdrop.color = backdrop
	_practice_card.add_theme_stylebox_override("panel", _make_box(Color(1.0, 0.973, 0.933, 0.995), border, UiScale.RADIUS_LG, UiScale.SPACE_4, UiScale.SPACE_3))
	_practice_header.add_theme_stylebox_override("panel", _make_box(header, border, UiScale.RADIUS_MD, UiScale.SPACE_4, UiScale.SPACE_3))
	_practice_badge.texture = Portraits.get_ui_icon(_practice_skill_icon_name(skill_id))
	_style_bar(_practice_side_bar, bar, Color(0.88, 0.84, 0.78))
	_style_bar(_practice_progress, bar, Color(0.88, 0.84, 0.78))

func _refresh_practice_side() -> void:
	if _practice_activity.is_empty() or _practice_side_skill == null:
		return
	var skill_id := String(_practice_activity.get("skill", ""))
	_practice_side_skill.text = _practice_skill_name(skill_id)
	var all_skill_xp: Dictionary = _save.get("skill_xp", {})
	var sxp := maxi(0, int(all_skill_xp.get(skill_id, 0)))
	var slevel := Progression.skill_level_from_xp(sxp)
	var maxed := slevel >= Progression.SKILL_THRESHOLDS.size()
	var floor_xp := int(Progression.SKILL_THRESHOLDS[clampi(slevel - 1, 0, Progression.SKILL_THRESHOLDS.size() - 1)])
	var next_xp := int(Progression.SKILL_THRESHOLDS[clampi(slevel, 0, Progression.SKILL_THRESHOLDS.size() - 1)])
	_practice_side_level.text = _t("Maks", "Max") if maxed else "Lv.%d" % slevel
	_practice_side_bar.max_value = 1.0 if maxed else float(maxi(1, next_xp - floor_xp))
	_practice_side_bar.value = 1.0 if maxed else float(clampi(sxp - floor_xp, 0, maxi(1, next_xp - floor_xp)))
	if maxed:
		_practice_side_next.text = _t("Keahlian sudah di level maksimum · %d XP" % sxp, "Skill is at max level · %d XP" % sxp)
	else:
		_practice_side_next.text = _t("%d / %d XP menuju Lv.%d" % [maxi(0, sxp - floor_xp), next_xp - floor_xp, slevel + 1], "%d / %d XP to Lv.%d" % [maxi(0, sxp - floor_xp), next_xp - floor_xp, slevel + 1])
	var mechanics: Dictionary = HomeActivities.get_mechanic_info(_practice_mechanic, _loc())
	_practice_side_hint.text = _t("Cara bermain: ", "How to play: ") + String(mechanics.get("hint", ""))
	_refresh_practice_progress()

func _refresh_practice_header_texts() -> void:
	if _practice_kicker != null:
		_practice_kicker.text = _t("LATIHAN HARIAN", "DAILY PRACTICE")
	if _practice_side_kicker != null:
		_practice_side_kicker.text = _t("JALUR KEAHLIAN", "SKILL PATH")

func _refresh_world_label_texts() -> void:
	for portal_value in _portal_nodes:
		if not is_instance_valid(portal_value):
			continue
		var portal := portal_value as Node
		if not portal.has_meta("label_id") or not portal.has_meta("label_en"):
			continue
		var portal_label := portal.find_child("_Label3D", false, false) as Label3D
		if portal_label != null:
			portal_label.text = String(portal.get_meta("label_en")) if _loc() == "en" else String(portal.get_meta("label_id"))
	if _npcs_root == null:
		return
	for npc_value in _npcs_root.get_children():
		if not is_instance_valid(npc_value):
			continue
		var holder := npc_value as Node
		if not holder.has_meta("label_id") or not holder.has_meta("label_en"):
			continue
		var npc_label := holder.find_child("_Label3D", false, false) as Label3D
		if npc_label != null:
			npc_label.text = String(holder.get_meta("label_en")) if _loc() == "en" else String(holder.get_meta("label_id"))

func _refresh_practice_progress() -> void:
	if _practice_progress == null or _practice_progress_label == null:
		return
	var total := 1
	var completed := 0
	var finished := bool(_practice_state.get("finished", false))
	match _practice_mechanic:
		"target", "stop", "hold":
			total = maxi(1, _practice_round_count)
			completed = total if finished else int(_practice_state.get("hits", 0))
		"match":
			total = maxi(1, int(_practice_state.get("pair_total", _practice_round_count)))
			completed = total if finished else total - int(_practice_state.get("remaining", total))
		"count":
			total = 1
			completed = 1 if finished else 0
		_:
			total = maxi(1, _practice_round_count)
			completed = total if finished else _practice_round_index
	completed = clampi(completed, 0, total)
	var visible_progress := total > 1
	_practice_progress.visible = visible_progress
	_practice_progress_label.visible = visible_progress
	var progress_key := "%d/%d" % [completed, total]
	if String(_practice_state.get("ui_progress_key", "")) == progress_key:
		return
	_practice_state["ui_progress_key"] = progress_key
	_practice_progress.max_value = 1.0
	_practice_progress.value = float(completed) / float(total)
	_practice_progress_label.text = _t("Sesi %d/%d" % [completed, total], "Session %d/%d" % [completed, total])

func _fit_practice_overlay() -> void:
	var canvas_sz := get_viewport().get_visible_rect().size
	if canvas_sz.x <= 1.0 or canvas_sz.y <= 1.0:
		canvas_sz = Vector2(1280.0, 720.0)
	var card_w := (canvas_sz.x - 24.0) if canvas_sz.x < 720.0 else minf(1040.0, canvas_sz.x - 80.0)
	_practice_card.custom_minimum_size = Vector2(card_w, 0.0)
	_practice_side.visible = canvas_sz.x >= 1000.0 and canvas_sz.y >= 560.0
	_practice_scroll.custom_minimum_size = Vector2(0.0, clampf(canvas_sz.y - 240.0, 160.0, 380.0))
	_practice_card.reset_size()
	if _practice_card.get_parent() is Container:
		(_practice_card.get_parent() as Container).queue_sort()

func _fit_practice_scroll_height() -> void:
	if _practice_scroll == null or _practice_stage == null or not _practice_active:
		return
	var canvas_sz := get_viewport().get_visible_rect().size
	if canvas_sz.x <= 1.0 or canvas_sz.y <= 1.0:
		canvas_sz = Vector2(1280.0, 720.0)
	var max_h := clampf(canvas_sz.y - 240.0, 140.0, 380.0)
	var content_h := _practice_stage.get_combined_minimum_size().y + 6.0
	_practice_scroll.custom_minimum_size = Vector2(0.0, clampf(content_h, 120.0, max_h))
	_practice_card.reset_size()
	if _practice_card.get_parent() is Container:
		(_practice_card.get_parent() as Container).queue_sort()

func _rebuild_practice_meta() -> void:
	for c in _practice_meta.get_children():
		_practice_meta.remove_child(c)
		c.queue_free()
	var act := _practice_activity
	if act.is_empty():
		return
	var mechanics: Dictionary = HomeActivities.get_mechanic_info(String(act.get("mechanic", "")), _loc())
	_add_cozy_pill(_practice_meta, _practice_skill_name(String(act.get("skill", ""))), Color(0.910, 0.961, 0.925), Color(0.129, 0.431, 0.263))
	_add_cozy_pill(_practice_meta, String(mechanics.get("label", "")), Color(0.961, 0.910, 0.827), Color(0.541, 0.322, 0.118))
	_add_cozy_pill(_practice_meta, _t("+%d XP keahlian · +%d Semangat" % [int(act.get("reward_skill_xp", 0)), int(act.get("reward_mood", 0))], "+%d skill XP · +%d Mood" % [int(act.get("reward_skill_xp", 0)), int(act.get("reward_mood", 0))]), Color(1.0, 0.973, 0.933), Color(0.361, 0.263, 0.188))
	_refresh_practice_side()

func _open_practice_activity(activity_id: String, from_phone: bool = false) -> void:
	if not HomeActivities.ACTIVITIES.has(activity_id):
		return
	_play_sfx(_wav_click)
	if _photo_mode:
		_set_photo_mode(false)
	if _modal_backdrop != null:
		_modal_backdrop.visible = false
	if _phone_os_wrap != null:
		_phone_os_wrap.visible = false
	_practice_from_phone = from_phone
	_practice_activity_id = activity_id
	_practice_activity = HomeActivities.ACTIVITIES[activity_id]
	_practice_mechanic = String(_practice_activity.get("mechanic", ""))
	_practice_round_index = 0
	_practice_round_count = 1
	match _practice_mechanic:
		"target", "stop", "hold":
			_practice_round_count = int(_practice_activity.get("rounds", 1))
		"sequence", "sort", "pick":
			_practice_round_count = (_practice_activity.get("rounds", []) as Array).size()
		"match":
			_practice_round_count = (_practice_activity.get("pairs_en", []) as Array).size()
	_practice_state = {"finished": false}
	_practice_active = true
	_practice_backdrop.visible = true
	_practice_title.text = String(_practice_activity["title_en"] if _loc() == "en" else _practice_activity["title_id"])
	_practice_subtitle.text = String(_practice_activity["desc_en"] if _loc() == "en" else _practice_activity["desc_id"])
	_practice_feedback.text = ""
	_practice_feedback.add_theme_color_override("font_color", Color(0.361, 0.263, 0.188))
	_apply_practice_style(String(_practice_activity.get("skill", "")))
	_rebuild_practice_meta()
	_fit_practice_overlay()
	_refresh_hud()
	_render_practice_round()

func _close_practice_activity() -> void:
	if not _practice_active:
		return
	_practice_active = false
	_practice_backdrop.visible = false
	_practice_quick_clear_stage()
	_practice_state = {}
	_practice_activity = {}
	_practice_activity_id = ""
	var reopen_phone := _practice_from_phone
	_practice_from_phone = false
	_play_sfx(_wav_click)
	if reopen_phone:
		_open_phone_os("skills")
	else:
		_refresh_hud()

func _practice_quick_clear_stage() -> void:
	if _practice_stage == null:
		return
	for c in _practice_stage.get_children():
		_practice_stage.remove_child(c)
		c.queue_free()
	_practice_buttons.clear()
	_practice_match_board = null
	_practice_dust_board = null
	_practice_fold_board = null
	_practice_stain_board = null
	_practice_spice_board = null
	_practice_count_board = null
	_practice_scene_board = null
	_practice_bar = null
	_practice_bar_label = null

func _practice_make_label(txt: String, font_size: int = UiScale.TYPE_BODY, centered: bool = false) -> Label:
	var lbl := Label.new()
	lbl.autowrap_mode = TextServer.AUTOWRAP_WORD_SMART
	lbl.text = txt
	lbl.add_theme_font_size_override("font_size", font_size)
	lbl.add_theme_color_override("font_color", Color(0.176, 0.129, 0.094))
	if centered:
		lbl.horizontal_alignment = HORIZONTAL_ALIGNMENT_CENTER
	lbl.size_flags_horizontal = Control.SIZE_EXPAND_FILL
	return lbl

func _practice_add_round_label() -> void:
	_practice_stage.add_child(_practice_make_label(_t("Ronde %d/%d" % [_practice_round_index + 1, maxi(1, _practice_round_count)], "Round %d/%d" % [_practice_round_index + 1, maxi(1, _practice_round_count)]), UiScale.TYPE_CAPTION))

func _practice_board_focus_only() -> void:
	if _practice_close_btn != null:
		_practice_close_btn.focus_mode = Control.FOCUS_NONE

func _practice_focus_first() -> void:
	if _practice_scene_board != null and is_instance_valid(_practice_scene_board):
		_defer_grab_focus(_practice_scene_board)
		return
	if _practice_count_board != null and is_instance_valid(_practice_count_board):
		_defer_grab_focus(_practice_count_board)
		return
	if _practice_spice_board != null and is_instance_valid(_practice_spice_board):
		_defer_grab_focus(_practice_spice_board)
		return
	if _practice_stain_board != null and is_instance_valid(_practice_stain_board):
		_defer_grab_focus(_practice_stain_board)
		return
	if _practice_fold_board != null and is_instance_valid(_practice_fold_board):
		_defer_grab_focus(_practice_fold_board)
		return
	if _practice_dust_board != null and is_instance_valid(_practice_dust_board):
		_defer_grab_focus(_practice_dust_board)
		return
	if _practice_match_board != null and is_instance_valid(_practice_match_board):
		_defer_grab_focus(_practice_match_board)
		return
	for b in _practice_buttons:
		if b is Button and is_instance_valid(b) and not (b as Button).disabled:
			_defer_grab_focus(b)
			return

func _practice_shuffled(items: Array, seed_val: int) -> Array:
	var out := items.duplicate()
	var rng := RandomNumberGenerator.new()
	rng.seed = seed_val
	for i in range(out.size() - 1, 0, -1):
		var j := rng.randi_range(0, i)
		var tmp: Variant = out[i]
		out[i] = out[j]
		out[j] = tmp
	return out

func _render_practice_round() -> void:
	_practice_quick_clear_stage()
	if _practice_feedback != null:
		_practice_feedback.text = ""
	if _practice_close_btn != null:
		_practice_close_btn.focus_mode = Control.FOCUS_ALL
	if _practice_activity.is_empty():
		return
	match _practice_mechanic:
		"target":
			_render_practice_target()
		"sequence":
			_render_practice_sequence()
		"sort", "pick":
			_render_practice_choice()
		"count":
			_render_practice_count()
		"stop":
			_render_practice_stop()
		"hold":
			_render_practice_hold()
		"match":
			_render_practice_match()
	_refresh_practice_progress()
	call_deferred("_practice_focus_first")
	call_deferred("_fit_practice_scroll_height")

func _render_practice_target() -> void:
	var act := _practice_activity
	var items: Array = act["items_en"] if _loc() == "en" else act["items_id"]
	_practice_round_count = int(act.get("rounds", 3))
	if not _practice_state.has("hits"):
		_practice_state["hits"] = 0
		_practice_state["target_index"] = 0
		_practice_state["target_timer"] = 0.0
	_practice_state["items"] = items
	_practice_state["found"] = []
	_practice_bar_label = _practice_make_label("", UiScale.TYPE_BODY, true)
	_practice_stage.add_child(_practice_bar_label)
	var dust_board := DustHuntBoardScene.new()
	dust_board.size_flags_horizontal = Control.SIZE_EXPAND_FILL
	_practice_stage.add_child(dust_board)
	_practice_board_focus_only()
	dust_board.configure(items, _practice_round_count)
	dust_board.target_pressed.connect(_practice_target_press)
	_practice_dust_board = dust_board
	_practice_update_target_visuals()

func _practice_update_target_visuals() -> void:
	var items: Array = _practice_state.get("items", [])
	if items.is_empty():
		return
	var target_idx := int(_practice_state.get("target_index", 0)) % items.size()
	var hits := int(_practice_state.get("hits", 0))
	var found: Array = _practice_state.get("found", [])
	if _practice_dust_board != null and is_instance_valid(_practice_dust_board):
		_practice_dust_board.set_state(target_idx, hits, _practice_round_count, found)
	if _practice_bar_label != null:
		_practice_bar_label.text = _t("Sasaran %d/%d · ketuk debu yang bersinar" % [hits, _practice_round_count], "Targets %d/%d · tap the glowing dust" % [hits, _practice_round_count])

func _practice_target_press(index: int) -> void:
	if not _practice_active or bool(_practice_state.get("finished", false)):
		return
	if index != int(_practice_state.get("target_index", -1)):
		_practice_feedback.add_theme_color_override("font_color", Color(0.55, 0.20, 0.12))
		_practice_feedback.text = _t("Belum kena. Perhatikan debu yang bersinar.", "Not quite. Watch for the glowing dust.")
		_play_sfx(_wav_buzz)
		return
	var hits := int(_practice_state.get("hits", 0)) + 1
	_practice_state["hits"] = hits
	var found: Array = _practice_state.get("found", [])
	if not found.has(index):
		found.append(index)
	_practice_state["found"] = found
	_practice_feedback.add_theme_color_override("font_color", Color(0.129, 0.431, 0.263))
	_practice_feedback.text = _t("Kena! Debu itu tidak lolos.", "Got it! That dust had nowhere to hide.")
	_play_sfx(_wav_coin)
	if hits >= _practice_round_count:
		_complete_practice_activity()
		return
	_practice_state["target_index"] = _practice_next_target_index(index + 1)
	_practice_state["target_timer"] = 0.0
	_practice_update_target_visuals()

func _practice_next_target_index(start: int) -> int:
	var items: Array = _practice_state.get("items", [])
	var found: Array = _practice_state.get("found", [])
	var count := items.size()
	if count <= 0:
		return 0
	for step in range(count):
		var candidate := posmod(start + step, count)
		if not found.has(candidate):
			return candidate
	return posmod(start, count)

func _render_practice_sequence() -> void:
	_practice_add_round_label()
	var rounds: Array = _practice_activity.get("rounds", [])
	if _practice_round_index < 0 or _practice_round_index >= rounds.size():
		return
	var round_d: Dictionary = rounds[_practice_round_index]
	var steps: Array = (round_d["steps_en"] if _loc() == "en" else round_d["steps_id"]).duplicate()
	_practice_state["correct_steps"] = steps.duplicate()
	_practice_state["progress"] = 0
	if _practice_activity_id == "fold_sequence":
		_practice_stage.add_child(_practice_make_label(_t("Pilih urutan lipatan dari awal sampai akhir.", "Pick the folding steps from first to last."), UiScale.TYPE_BODY, true))
		var fold_shuffled := _practice_shuffled(steps, hash(_practice_activity_id) + _practice_round_index * 37)
		var fold_board := FoldSequenceBoardScene.new()
		fold_board.size_flags_horizontal = Control.SIZE_EXPAND_FILL
		_practice_stage.add_child(fold_board)
		_practice_board_focus_only()
		fold_board.configure(fold_shuffled)
		fold_board.step_pressed.connect(_practice_fold_step_pressed)
		_practice_fold_board = fold_board
		return
	if _practice_activity_id == "guest_sequence" or _practice_activity_id == "kitchen_sequence":
		var is_kitchen := _practice_activity_id == "kitchen_sequence"
		if is_kitchen:
			_practice_stage.add_child(_practice_make_label(_t("Pilih langkah memasak dari awal sampai akhir.", "Pick the cooking steps from first to last."), UiScale.TYPE_BODY, true))
		else:
			_practice_stage.add_child(_practice_make_label(_t("Pilih langkah menyambut tamu dari awal sampai akhir.", "Pick the guest-welcome steps from first to last."), UiScale.TYPE_BODY, true))
		var scene_shuffled := _practice_shuffled(steps, hash(_practice_activity_id) + _practice_round_index * 37)
		var scene_board := SequenceSceneBoardScene.new()
		scene_board.size_flags_horizontal = Control.SIZE_EXPAND_FILL
		_practice_stage.add_child(scene_board)
		_practice_board_focus_only()
		var default_scene := "wok" if is_kitchen else "door"
		scene_board.configure(scene_shuffled, "kitchen" if is_kitchen else "guest", String(round_d.get("scene", default_scene)))
		scene_board.step_pressed.connect(_practice_order_step_pressed)
		_practice_scene_board = scene_board
		call_deferred("_defer_grab_focus", scene_board)
		return
	_practice_stage.add_child(_practice_make_label(_t("Pilih langkah dari awal sampai akhir.", "Pick each step from first to last."), UiScale.TYPE_BODY))
	var shuffled := _practice_shuffled(steps, hash(_practice_activity_id) + _practice_round_index * 37)
	for step in shuffled:
		var btn := Button.new()
		btn.text = String(step)
		btn.custom_minimum_size = Vector2(0, UiScale.BUTTON_MD)
		btn.size_flags_horizontal = Control.SIZE_EXPAND_FILL
		btn.set_meta("skip_auto_style", true)
		btn.set_meta("used_step", false)
		btn.add_theme_font_size_override("font_size", UiScale.TYPE_BODY)
		btn.pressed.connect(_practice_sequence_press.bind(String(step), btn))
		_style_btn(btn, Color(1.0, 1.0, 1.0), Color(0.84, 0.74, 0.62), Color(0.176, 0.129, 0.094))
		_practice_stage.add_child(btn)
		_practice_buttons.append(btn)

func _practice_sequence_press(step_label: String, btn: Button) -> void:
	if not _practice_active or bool(_practice_state.get("finished", false)) or bool(btn.get_meta("used_step", false)):
		return
	var correct: Array = _practice_state.get("correct_steps", [])
	var progress := int(_practice_state.get("progress", 0))
	if progress >= correct.size() or step_label != String(correct[progress]):
		_practice_feedback.add_theme_color_override("font_color", Color(0.55, 0.20, 0.12))
		_practice_feedback.text = _t("Urutan belum tepat. Mulai lagi dari langkah pertama.", "That order is not right. Start again from the first step.")
		_play_sfx(_wav_buzz)
		_render_practice_round()
		return
	progress += 1
	_practice_state["progress"] = progress
	btn.set_meta("used_step", true)
	btn.text = "✓ " + step_label
	_style_btn(btn, Color(0.129, 0.431, 0.263), Color(0.10, 0.35, 0.20), Color(1.0, 1.0, 1.0))
	_practice_feedback.add_theme_color_override("font_color", Color(0.129, 0.431, 0.263))
	_practice_feedback.text = _t("Langkah benar (%d/%d)." % [progress, correct.size()], "Correct step (%d/%d)." % [progress, correct.size()])
	_play_sfx(_wav_click)
	if progress >= correct.size():
		_practice_advance_round()

func _practice_fold_step_pressed(step_label: String) -> void:
	_practice_order_step_pressed(step_label)

func _practice_order_step_pressed(step_label: String) -> void:
	if not _practice_active or bool(_practice_state.get("finished", false)):
		return
	var correct: Array = _practice_state.get("correct_steps", [])
	var progress := int(_practice_state.get("progress", 0))
	if progress >= correct.size() or step_label != String(correct[progress]):
		_practice_feedback.add_theme_color_override("font_color", Color(0.55, 0.20, 0.12))
		_practice_feedback.text = _t("Urutan belum tepat. Mulai lagi dari langkah pertama.", "That order is not right. Start again from the first step.")
		_play_sfx(_wav_buzz)
		_practice_state["progress"] = 0
		_sync_order_boards()
		return
	progress += 1
	_practice_state["progress"] = progress
	_practice_feedback.add_theme_color_override("font_color", Color(0.129, 0.431, 0.263))
	_practice_feedback.text = _t("Langkah benar (%d/%d)." % [progress, correct.size()], "Correct step (%d/%d)." % [progress, correct.size()])
	_play_sfx(_wav_click)
	_sync_order_boards()
	if progress >= correct.size():
		_practice_advance_round()

func _sync_order_boards() -> void:
	_sync_fold_board()
	_sync_scene_board()

func _sync_fold_board() -> void:
	if _practice_fold_board == null or not is_instance_valid(_practice_fold_board):
		return
	var correct: Array = _practice_state.get("correct_steps", [])
	var progress := int(_practice_state.get("progress", 0))
	var done_labels: Array = []
	for i in range(mini(progress, correct.size())):
		done_labels.append(String(correct[i]))
	_practice_fold_board.set_progress(progress, done_labels)

func _sync_scene_board() -> void:
	if _practice_scene_board == null or not is_instance_valid(_practice_scene_board):
		return
	var correct: Array = _practice_state.get("correct_steps", [])
	var progress := int(_practice_state.get("progress", 0))
	var done_labels: Array = []
	for i in range(mini(progress, correct.size())):
		done_labels.append(String(correct[i]))
	_practice_scene_board.set_progress(progress, done_labels)

func _render_practice_choice() -> void:
	var rounds: Array = _practice_activity.get("rounds", [])
	if _practice_round_index < 0 or _practice_round_index >= rounds.size():
		return
	var rd: Dictionary = rounds[_practice_round_index]
	if _practice_activity_id == "laundry_sort":
		_practice_add_round_label()
		_practice_stage.add_child(_practice_make_label(_t("Seret pakaian ke keranjang yang tepat, atau ketuk keranjangnya.", "Drag the garment to the right basket, or tap a basket."), UiScale.TYPE_BODY, true))
		var board := LaundrySortBoardScene.new()
		board.size_flags_horizontal = Control.SIZE_EXPAND_FILL
		_practice_stage.add_child(board)
		_practice_board_focus_only()
		var drag_labels: Array = rd["options_en"] if _loc() == "en" else rd["options_id"]
		board.configure(String(rd["item_id"]), String(rd["item_en"] if _loc() == "en" else rd["item_id"]), drag_labels)
		board.sorted.connect(_practice_choice_press)
		call_deferred("_defer_grab_focus", board)
		return
	if _practice_activity_id == "fridge_sort":
		_practice_add_round_label()
		_practice_stage.add_child(_practice_make_label(_t("Seret makanan ke rak kulkas atau ke tempat sampah, atau ketuk zonanya.", "Drag the food to the fridge shelf or the bin, or tap a zone."), UiScale.TYPE_BODY, true))
		var fridge_board := FridgeSortBoardScene.new()
		fridge_board.size_flags_horizontal = Control.SIZE_EXPAND_FILL
		_practice_stage.add_child(fridge_board)
		_practice_board_focus_only()
		var fridge_labels: Array = rd["options_en"] if _loc() == "en" else rd["options_id"]
		fridge_board.configure(String(rd["item_id"]), String(rd["item_en"] if _loc() == "en" else rd["item_id"]), fridge_labels)
		fridge_board.sorted.connect(_practice_choice_press)
		call_deferred("_defer_grab_focus", fridge_board)
		return
	if _practice_activity_id == "stain_pick":
		_practice_add_round_label()
		var stain_question := String(rd["question_en" if _loc() == "en" else "question_id"])
		_practice_stage.add_child(_practice_make_label(stain_question, UiScale.TYPE_LABEL))
		var stain_board := StainPickBoardScene.new()
		stain_board.size_flags_horizontal = Control.SIZE_EXPAND_FILL
		_practice_stage.add_child(stain_board)
		_practice_board_focus_only()
		var stain_options: Array = rd["options_en"] if _loc() == "en" else rd["options_id"]
		stain_board.configure(stain_options, String(rd.get("stain", "oil")))
		stain_board.chosen.connect(_practice_choice_press)
		_practice_stain_board = stain_board
		call_deferred("_defer_grab_focus", stain_board)
		return
	if _practice_activity_id == "spice_pick":
		_practice_add_round_label()
		var spice_question := String(rd["question_en" if _loc() == "en" else "question_id"])
		_practice_stage.add_child(_practice_make_label(spice_question, UiScale.TYPE_LABEL))
		var spice_board := SpicePickBoardScene.new()
		spice_board.size_flags_horizontal = Control.SIZE_EXPAND_FILL
		_practice_stage.add_child(spice_board)
		_practice_board_focus_only()
		var spice_options: Array = rd["options_en"] if _loc() == "en" else rd["options_id"]
		spice_board.configure(spice_options)
		spice_board.chosen.connect(_practice_choice_press)
		_practice_spice_board = spice_board
		call_deferred("_defer_grab_focus", spice_board)
		return
	_practice_add_round_label()
	var is_sort := _practice_mechanic == "sort"
	var prompt := String(rd["item_en" if _loc() == "en" else "item_id"]) if is_sort else String(rd["question_en" if _loc() == "en" else "question_id"])
	_practice_stage.add_child(_practice_make_label(prompt, UiScale.TYPE_LABEL))
	var options: Array = rd["options_en"] if _loc() == "en" else rd["options_id"]
	for i in range(options.size()):
		var btn := Button.new()
		btn.text = String(options[i])
		btn.custom_minimum_size = Vector2(0, UiScale.BUTTON_MD)
		btn.size_flags_horizontal = Control.SIZE_EXPAND_FILL
		btn.set_meta("skip_auto_style", true)
		btn.add_theme_font_size_override("font_size", UiScale.TYPE_BODY)
		btn.pressed.connect(_practice_choice_press.bind(i))
		_style_btn(btn, Color(1.0, 1.0, 1.0), Color(0.84, 0.74, 0.62), Color(0.176, 0.129, 0.094))
		_practice_stage.add_child(btn)
		_practice_buttons.append(btn)

func _practice_choice_press(answer_idx: int) -> void:
	if not _practice_active or bool(_practice_state.get("finished", false)):
		return
	if not HomeActivities.round_answer_ok(_practice_activity_id, _practice_round_index, answer_idx):
		_practice_feedback.add_theme_color_override("font_color", Color(0.55, 0.20, 0.12))
		_practice_feedback.text = _t("Belum tepat. Perhatikan kembali pilihanmu.", "Not quite. Look at the choices once more.")
		_play_sfx(_wav_buzz)
		return
	_practice_feedback.add_theme_color_override("font_color", Color(0.129, 0.431, 0.263))
	_practice_feedback.text = _t("Tepat! Pengetahuan rumah tanggamu bertambah.", "Correct! Your household knowledge grows.")
	_play_sfx(_wav_coin)
	_practice_advance_round()

func _practice_advance_round() -> void:
	if _practice_round_index + 1 >= maxi(1, _practice_round_count):
		_complete_practice_activity()
		return
	_practice_round_index += 1
	_render_practice_round()

func _render_practice_count() -> void:
	var act := _practice_activity
	var target := int(act.get("target", 0))
	_practice_state["count"] = 0
	_practice_state["target"] = target
	_practice_state["unit"] = String(act["unit_en"] if _loc() == "en" else act["unit_id"])
	var is_rice := _practice_activity_id == "rice_count"
	var max_items := target
	if is_rice:
		max_items = target + 2
	var board := CountBoardScene.new()
	board.size_flags_horizontal = Control.SIZE_EXPAND_FILL
	_practice_stage.add_child(board)
	_practice_board_focus_only()
	var target_caption := _t("Target: %d %s" % [target, String(act["unit_id"])], "Target: %d %s" % [target, String(act["unit_en"])])
	board.configure("rice" if is_rice else "table", target, max_items, target_caption, _t("Konfirmasi", "Confirm"))
	board.count_changed.connect(_practice_count_board_changed)
	board.confirmed.connect(_practice_count_confirm)
	_practice_count_board = board
	call_deferred("_defer_grab_focus", board)

func _practice_count_board_changed(new_count: int) -> void:
	if not _practice_active or bool(_practice_state.get("finished", false)):
		return
	var target := int(_practice_state.get("target", 0))
	_practice_state["count"] = clampi(new_count, 0, target + 5)
	_play_sfx(_wav_click)

func _practice_count_change(delta_value: int) -> void:
	if not _practice_active or bool(_practice_state.get("finished", false)):
		return
	var target := int(_practice_state.get("target", 0))
	_practice_state["count"] = clampi(int(_practice_state.get("count", 0)) + delta_value, 0, target + 5)
	_play_sfx(_wav_click)
	_practice_update_count_label()

func _practice_update_count_label() -> void:
	var lbl := _practice_state.get("count_label", null) as Label
	if lbl != null:
		lbl.text = "%d %s" % [int(_practice_state.get("count", 0)), String(_practice_state.get("unit", ""))]
	if _practice_count_board != null and is_instance_valid(_practice_count_board):
		_practice_count_board.call("set_count", int(_practice_state.get("count", 0)))

func _practice_count_confirm() -> void:
	if not _practice_active or bool(_practice_state.get("finished", false)):
		return
	if int(_practice_state.get("count", 0)) != int(_practice_state.get("target", 0)):
		_practice_feedback.add_theme_color_override("font_color", Color(0.55, 0.20, 0.12))
		_practice_feedback.text = _t("Jumlahnya belum pas. Hitung perlahan lalu coba lagi.", "The count is not right yet. Count slowly and try again.")
		_play_sfx(_wav_buzz)
		return
	_practice_feedback.add_theme_color_override("font_color", Color(0.129, 0.431, 0.263))
	if _practice_activity_id == "rice_count":
		_practice_feedback.text = _t("Jumlahnya pas! Takaran beras siap dimasak.", "Exactly right! The rice is measured.")
	else:
		_practice_feedback.text = _t("Jumlahnya pas! Meja siap digunakan.", "Exactly right! The table is ready.")
	_play_sfx(_wav_coin)
	_complete_practice_activity()

func _render_practice_stop() -> void:
	var act := _practice_activity
	_practice_round_count = int(act.get("rounds", 2))
	if not _practice_state.has("hits"):
		_practice_state["hits"] = 0
		_practice_state["t"] = 0.0
		_practice_state["value"] = 0.0
	_practice_bar_label = _practice_make_label("", UiScale.TYPE_BODY, true)
	_practice_stage.add_child(_practice_bar_label)
	var gauge := PracticeGauge.new()
	gauge.custom_minimum_size = Vector2(0, 34)
	gauge.size_flags_horizontal = Control.SIZE_EXPAND_FILL
	gauge.zone_start = 0.42
	gauge.zone_end = 0.62
	gauge.show_fill = false
	gauge.marker_color = Color(0.23, 0.14, 0.07)
	gauge.value = float(_practice_state.get("value", 0.0))
	_practice_bar = gauge
	_practice_stage.add_child(_practice_bar)
	_practice_stage.add_child(_practice_make_label(_t("Zona hijau: 42%–62%.", "Green zone: 42%–62%."), UiScale.TYPE_CAPTION, true))
	var stop_btn := Button.new()
	stop_btn.text = _t("HENTIKAN", "STOP")
	stop_btn.custom_minimum_size = Vector2(0, UiScale.BUTTON_LG)
	stop_btn.size_flags_horizontal = Control.SIZE_EXPAND_FILL
	stop_btn.set_meta("skip_auto_style", true)
	stop_btn.pressed.connect(_practice_stop_press)
	_style_btn(stop_btn, Color(0.129, 0.431, 0.263), Color(0.10, 0.35, 0.20), Color(1.0, 1.0, 1.0))
	_practice_stage.add_child(stop_btn)
	_practice_buttons.append(stop_btn)
	_practice_update_stop_label()

func _practice_stop_press() -> void:
	if not _practice_active or bool(_practice_state.get("finished", false)):
		return
	var value := float(_practice_state.get("value", 0.0))
	if value < 0.42 or value > 0.62:
		_practice_feedback.add_theme_color_override("font_color", Color(0.55, 0.20, 0.12))
		_practice_feedback.text = _t("Waktunya belum pas. Coba lagi saat penanda di zona hijau.", "Not the right moment. Try again in the green zone.")
		_play_sfx(_wav_buzz)
		return
	var hits := int(_practice_state.get("hits", 0)) + 1
	_practice_state["hits"] = hits
	_play_sfx(_wav_coin)
	if hits >= _practice_round_count:
		_complete_practice_activity()
		return
	_practice_state["t"] = 0.0
	_practice_state["value"] = 0.0
	if _practice_bar != null:
		_practice_bar.value = 0.0
	_practice_feedback.add_theme_color_override("font_color", Color(0.129, 0.431, 0.263))
	_practice_feedback.text = _t("Tepat! Seduhan siap disajikan.", "Perfect! The brew is ready to serve.")
	_practice_update_stop_label()

func _practice_update_stop_label() -> void:
	if _practice_bar_label != null:
		_practice_bar_label.text = _t("Waktu tepat %d/%d · tekan HENTIKAN di zona hijau" % [int(_practice_state.get("hits", 0)), _practice_round_count], "Perfect timing %d/%d · press STOP in the green zone" % [int(_practice_state.get("hits", 0)), _practice_round_count])

func _render_practice_hold() -> void:
	var act := _practice_activity
	_practice_round_count = int(act.get("rounds", 2))
	if not _practice_state.has("hits"):
		_practice_state["hits"] = 0
		_practice_state["charge"] = 0.0
		_practice_state["holding"] = false
	_practice_bar_label = _practice_make_label("", UiScale.TYPE_BODY, true)
	_practice_stage.add_child(_practice_bar_label)
	var gauge := PracticeGauge.new()
	gauge.custom_minimum_size = Vector2(0, 34)
	gauge.size_flags_horizontal = Control.SIZE_EXPAND_FILL
	gauge.zone_start = 0.55
	gauge.zone_end = 0.85
	gauge.show_fill = true
	gauge.marker_color = Color(0.23, 0.14, 0.07)
	gauge.value = float(_practice_state.get("charge", 0.0))
	_practice_bar = gauge
	_practice_stage.add_child(_practice_bar)
	_practice_stage.add_child(_practice_make_label(_t("Zona hijau: 55%–85%.", "Green zone: 55%–85%."), UiScale.TYPE_CAPTION, true))
	var hold_btn := Button.new()
	hold_btn.text = _t("Tahan & Lepas", "Hold & Release")
	hold_btn.custom_minimum_size = Vector2(0, UiScale.BUTTON_LG)
	hold_btn.size_flags_horizontal = Control.SIZE_EXPAND_FILL
	hold_btn.set_meta("skip_auto_style", true)
	hold_btn.button_down.connect(_practice_hold_start)
	hold_btn.button_up.connect(_practice_hold_release)
	_style_btn(hold_btn, Color(0.129, 0.431, 0.263), Color(0.10, 0.35, 0.20), Color(1.0, 1.0, 1.0))
	_practice_stage.add_child(hold_btn)
	_practice_buttons.append(hold_btn)
	_practice_update_hold_label()

func _practice_hold_start() -> void:
	if not _practice_active or bool(_practice_state.get("finished", false)):
		return
	_practice_state["holding"] = true
	_practice_feedback.add_theme_color_override("font_color", Color(0.361, 0.263, 0.188))
	_practice_feedback.text = _t("Tahan... lepas saat isi bar memasuki zona hijau.", "Keep holding... release when the bar reaches the green zone.")

func _practice_hold_release() -> void:
	if not _practice_active or bool(_practice_state.get("finished", false)) or not bool(_practice_state.get("holding", false)):
		return
	_practice_state["holding"] = false
	var charge := float(_practice_state.get("charge", 0.0))
	if charge < 0.55 or charge > 0.85:
		_practice_state["charge"] = 0.0
		if _practice_bar != null:
			_practice_bar.value = 0.0
		_practice_feedback.add_theme_color_override("font_color", Color(0.55, 0.20, 0.12))
		_practice_feedback.text = _t("Tarikannya belum pas. Coba tahan sedikit lebih lama atau lebih singkat.", "That pull was off. Hold a little longer or shorter.")
		_play_sfx(_wav_buzz)
		_practice_update_hold_label()
		return
	var hits := int(_practice_state.get("hits", 0)) + 1
	_practice_state["hits"] = hits
	_practice_state["charge"] = 0.0
	if _practice_bar != null:
		_practice_bar.value = 0.0
	_play_sfx(_wav_coin)
	if hits >= _practice_round_count:
		_complete_practice_activity()
		return
	_practice_feedback.add_theme_color_override("font_color", Color(0.129, 0.431, 0.263))
	_practice_feedback.text = _t("Licin dan rapi! Lanjut ke tarikan berikutnya.", "Smooth and neat! On to the next pull.")
	_practice_update_hold_label()

func _practice_update_hold_label() -> void:
	if _practice_bar_label != null:
		_practice_bar_label.text = _t("Tahan & lepas %d/%d · lepas di zona hijau" % [int(_practice_state.get("hits", 0)), _practice_round_count], "Hold & release %d/%d · release in the green zone" % [int(_practice_state.get("hits", 0)), _practice_round_count])

func _render_practice_match() -> void:
	var act := _practice_activity
	var pairs: Array = act["pairs_en"] if _loc() == "en" else act["pairs_id"]
	var secrets: Array = []
	for pair in pairs:
		secrets.append(String(pair))
		secrets.append(String(pair))
	_practice_state = {"finished": false, "first": -1, "matched": [], "flip_timer": 0.0, "flip_a": -1, "flip_b": -1, "secrets": secrets, "labels": secrets.duplicate(), "remaining": pairs.size()}
	_practice_state["pair_total"] = pairs.size()
	_practice_stage.add_child(_practice_make_label(_t("Buka dua kartu. Temukan pasangan kaus kaki yang sama.", "Turn over two cards. Find the matching sock pairs."), UiScale.TYPE_BODY, true))
	var shuffled := _practice_shuffled(_practice_state["labels"], hash(_practice_activity_id))
	_practice_state["labels"] = shuffled
	_practice_state["secrets"] = shuffled.duplicate()
	var style_by_label := {}
	for i in range(pairs.size()):
		style_by_label[String(pairs[i])] = i
	var card_styles: Array = []
	for raw_label in shuffled:
		card_styles.append(int(style_by_label.get(String(raw_label), 0)))
	var board := SockMatchBoardScene.new()
	_practice_stage.add_child(board)
	_practice_board_focus_only()
	board.configure(shuffled, card_styles)
	board.card_pressed.connect(_practice_match_press)
	_practice_match_board = board

func _practice_match_face_up(index: int) -> void:
	if _practice_match_board != null and is_instance_valid(_practice_match_board):
		_practice_match_board.call("face_up", index)

func _practice_match_face_down(index: int) -> void:
	if _practice_match_board != null and is_instance_valid(_practice_match_board):
		_practice_match_board.call("face_down", index)

func _practice_match_mark_matched(index: int) -> void:
	if _practice_match_board != null and is_instance_valid(_practice_match_board):
		_practice_match_board.call("mark_matched", index)

func _practice_match_press(index: int) -> void:
	if not _practice_active or bool(_practice_state.get("finished", false)):
		return
	if float(_practice_state.get("flip_timer", 0.0)) > 0.0:
		return
	var matched: Array = _practice_state.get("matched", [])
	if index in matched:
		return
	var first := int(_practice_state.get("first", -1))
	if index == first:
		return
	_practice_match_face_up(index)
	_play_sfx(_wav_click)
	if first < 0:
		_practice_state["first"] = index
		_practice_feedback.add_theme_color_override("font_color", Color(0.361, 0.263, 0.188))
		_practice_feedback.text = _t("Kartu terbuka. Cari pasangan yang sama.", "Card turned. Find its matching pair.")
		return
	var secrets: Array = _practice_state.get("secrets", [])
	if String(secrets[first]) == String(secrets[index]):
		matched.append(first)
		matched.append(index)
		_practice_state["matched"] = matched
		_practice_match_mark_matched(first)
		_practice_match_mark_matched(index)
		_practice_state["first"] = -1
		_practice_state["remaining"] = int(_practice_state.get("remaining", 0)) - 1
		_practice_feedback.add_theme_color_override("font_color", Color(0.129, 0.431, 0.263))
		_practice_feedback.text = _t("Pasangan cocok! Sisa %d pasang." % int(_practice_state.get("remaining", 0)), "Matching pair! %d pairs to go." % int(_practice_state.get("remaining", 0)))
		_play_sfx(_wav_coin)
		if int(_practice_state.get("remaining", 0)) <= 0:
			_complete_practice_activity()
		return
	_practice_state["flip_a"] = first
	_practice_state["flip_b"] = index
	_practice_state["flip_timer"] = 0.75
	_practice_state["first"] = -1
	_practice_feedback.add_theme_color_override("font_color", Color(0.55, 0.20, 0.12))
	_practice_feedback.text = _t("Bukan pasangan. Ingat posisinya lalu coba lagi.", "Not a pair. Remember their spots and try again.")
	_play_sfx(_wav_buzz)

func _process_practice(delta: float) -> void:
	if not _practice_active or _practice_activity.is_empty():
		return
	if bool(_practice_state.get("finished", false)):
		return
	_refresh_practice_progress()
	match _practice_mechanic:
		"target":
			var timer := float(_practice_state.get("target_timer", 0.0)) + delta
			if timer >= 0.95:
				timer = 0.0
				var items: Array = _practice_state.get("items", [])
				if not items.is_empty():
					_practice_state["target_index"] = _practice_next_target_index(int(_practice_state.get("target_index", 0)) + 1)
					_practice_update_target_visuals()
			_practice_state["target_timer"] = timer
			if _practice_dust_board != null and is_instance_valid(_practice_dust_board):
				_practice_dust_board.set_pulse(timer)
		"stop":
			var t := float(_practice_state.get("t", 0.0)) + delta * 0.75
			_practice_state["t"] = t
			var phase := fmod(t, 2.0)
			var value := phase if phase <= 1.0 else 2.0 - phase
			_practice_state["value"] = value
			if _practice_bar != null:
				_practice_bar.value = value
		"hold":
			if bool(_practice_state.get("holding", false)):
				var charge := minf(1.0, float(_practice_state.get("charge", 0.0)) + delta * 0.70)
				_practice_state["charge"] = charge
				if _practice_bar != null:
					_practice_bar.value = charge
				if charge >= 0.96:
					_practice_state["holding"] = false
					_practice_state["charge"] = 0.0
					if _practice_bar != null:
						_practice_bar.value = 0.0
					_practice_feedback.add_theme_color_override("font_color", Color(0.55, 0.20, 0.12))
					_practice_feedback.text = _t("Terlalu lama menahan. Lepas saat bar di zona hijau.", "Held too long. Release while the bar is in the green zone.")
					_play_sfx(_wav_buzz)
		"match":
			var flip_timer := float(_practice_state.get("flip_timer", 0.0))
			if flip_timer > 0.0:
				flip_timer = maxf(0.0, flip_timer - delta)
				_practice_state["flip_timer"] = flip_timer
				if flip_timer <= 0.0:
					_practice_match_face_down(int(_practice_state.get("flip_a", -1)))
					_practice_match_face_down(int(_practice_state.get("flip_b", -1)))
					_practice_state["flip_a"] = -1
					_practice_state["flip_b"] = -1

func _complete_practice_activity() -> void:
	if bool(_practice_state.get("finished", false)):
		return
	_practice_state["finished"] = true
	_refresh_practice_progress()
	var res := HomeActivities.record_result(_save, _practice_activity_id, true, _today_date_str())
	_practice_quick_clear_stage()
	var rewarded := bool(res.get("rewarded", false))
	_live_track("practice_completed", {
		"activity": _practice_activity_id,
		"skill": String(res.get("skill", "")),
		"rewarded": rewarded,
		"day": int(_save.get("day", 1)),
	})
	if rewarded:
		_save = res["save"]
		_save = Settings.append_daily_log(_save, {
			"day": int(_save.get("day", 1)),
			"kind": "practice",
			"title_id": "Latihan: " + String(_practice_activity.get("title_id", "")),
			"title_en": "Practice: " + String(_practice_activity.get("title_en", "")),
			"delta_rp": 0,
		})
		SaveStore.save_to_slot(_save, _active_slot)
		_play_sfx(_wav_fanfare)
		var skill_name := _practice_skill_name(String(res.get("skill", "")))
		var success_lbl := _practice_make_label(_t("Latihan selesai!\n+%d XP %s · +%d Semangat" % [int(res.get("reward_skill_xp", 0)), skill_name, int(res.get("reward_mood", 0))], "Practice complete!\n+%d %s XP · +%d Mood" % [int(res.get("reward_skill_xp", 0)), skill_name, int(res.get("reward_mood", 0))]), UiScale.TYPE_SUBHEAD, true)
		success_lbl.add_theme_color_override("font_color", Color(0.129, 0.431, 0.263))
		_practice_stage.add_child(success_lbl)
		var note := _practice_make_label(_t("Keahlian ini akan terpakai saat shift nanti. Hadiah latihan ini sudah diambil untuk hari ini.", "This skill will serve you in upcoming shifts. Today's reward for this exercise has been collected."), UiScale.TYPE_BODY, true)
		_practice_stage.add_child(note)
		_practice_feedback.text = ""
	else:
		_play_sfx(_wav_coin)
		var repeat_lbl := _practice_make_label(_t("Latihan selesai!\nHadiah hari ini sudah kamu ambil.", "Practice complete!\nYou already collected today's reward."), UiScale.TYPE_SUBHEAD, true)
		repeat_lbl.add_theme_color_override("font_color", Color(0.129, 0.431, 0.263))
		_practice_stage.add_child(repeat_lbl)
		var repeat_note := _practice_make_label(_t("Latihan ulang tetap boleh untuk mengasah ingatan. Besok hadiahnya tersedia lagi.", "You can replay any time for extra practice. The reward returns tomorrow."), UiScale.TYPE_BODY, true)
		_practice_stage.add_child(repeat_note)
		_practice_feedback.text = ""
	_refresh_practice_side()
	var done_btn := Button.new()
	done_btn.text = _t("Selesai", "Done")
	done_btn.custom_minimum_size = Vector2(0, UiScale.BUTTON_MD)
	done_btn.size_flags_horizontal = Control.SIZE_EXPAND_FILL
	done_btn.set_meta("skip_auto_style", true)
	_style_btn(done_btn, Color(0.129, 0.431, 0.263), Color(0.10, 0.35, 0.20), Color(1.0, 1.0, 1.0))
	done_btn.pressed.connect(_close_practice_activity)
	_practice_stage.add_child(done_btn)
	_practice_buttons.append(done_btn)
	call_deferred("_practice_focus_first")
	call_deferred("_fit_practice_scroll_height")

func _do_capture() -> void:
	await RenderingServer.frame_post_draw
	var img := get_viewport().get_texture().get_image()
	img.save_png(_capture_path)
	print("MAIN_GAME CAPTURED:", _capture_path)
	get_tree().quit(0)
