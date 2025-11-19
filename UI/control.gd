extends CanvasLayer

signal fish_saved

var start_time_msec: int = 0
var game_over: bool = false
var final_time_msec: int = 0

@export var live_timer_label_path: NodePath

func _ready() -> void:
	process_mode = PROCESS_MODE_ALWAYS
	start_time_msec = Time.get_ticks_msec()
	game_over = false
	final_time_msec = 0

func _process(_delta: float) -> void:
	if has_node("health bar"):
		$"health bar".value = Globals.health

	if has_node("ColorRect/trash count/found"):
		$"ColorRect/trash count/found".text = str(Globals.collected_trash)

	if has_node("ColorRect/trash count/all"):
		$"ColorRect/trash count/all".text = str(Globals.trash_count)

	var elapsed_msec: int
	if game_over:
		elapsed_msec = final_time_msec
	else:
		elapsed_msec = Time.get_ticks_msec() - start_time_msec

	if elapsed_msec < 0:
		elapsed_msec = 0

	var mm := int(elapsed_msec / 60000)
	var ss := int(elapsed_msec / 1000) % 60
	var cs := int(elapsed_msec / 10) % 100
	var time_str := "%02d:%02d:%02d" % [mm, ss, cs]

	if live_timer_label_path != NodePath():
		var live_lbl := get_node_or_null(live_timer_label_path)
		if live_lbl:
			live_lbl.text = time_str

	if not get_tree().paused and not game_over:
		check_fish_saved()
		check_game_lost()
		check_game_won()

func check_fish_saved() -> void:
	pass

func check_game_lost() -> void:
	if Globals.health <= 0:
		if has_node("endgame/game over"):
			$"endgame/game over".visible = true
		end_game()

func check_game_won() -> void:
	if Globals.collected_trash == Globals.trash_count:
		if has_node("endgame/you win"):
			$"endgame/you win".visible = true
		end_game()

func end_game() -> void:
	if game_over:
		return

	game_over = true
	final_time_msec = Time.get_ticks_msec() - start_time_msec
	if final_time_msec < 0:
		final_time_msec = 0

	var mm := int(final_time_msec / 60000)
	var ss := int(final_time_msec / 1000) % 60
	var cs := int(final_time_msec / 10) % 100
	var final_time_str := "%02d:%02d:%02d" % [mm, ss, cs]

	if has_node("endgame/ColorRect/time"):
		$"endgame/ColorRect/time".text = final_time_str

	if has_node("endgame/ColorRect"):
		$"endgame/ColorRect".visible = true

	get_tree().paused = true
