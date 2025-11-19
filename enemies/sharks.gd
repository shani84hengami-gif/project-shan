extends Node2D

var shark = preload("res://enemies/shark_1.tscn")

# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	randomize()
	for i in range(Globals.shark_count) :
		$".".add_child(shark.instantiate())
