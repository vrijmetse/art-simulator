extends SceneTree

const QaMetrics := preload("res://tests/qa_metrics.gd")
var _qm: RefCounted

func _initialize() -> void:
	_qm = QaMetrics.new()
	var mode := "all"
	for a in OS.get_cmdline_user_args():
		if a == "--perf-only":
			mode = "perf"
		elif a == "--ui-only":
			mode = "ui"
	_qm.run_all(self, mode)
