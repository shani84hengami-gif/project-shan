extends Area2D

signal collected   

var margin = 75

func _ready() -> void:
	randomize()
	place_random()
	add_to_group("bottle")

func place_random():
	var limit = get_viewport_rect().size
	position.x = randi_range(margin,limit.x - margin)
	position.y = randi_range(margin,limit.y - margin)

func _on_body_entered(body: Node2D) -> void:
	if body.get_parent().name == "area" :
		Globals.collected_trash += 1
		emit_signal("collected")  
		queue_free()
