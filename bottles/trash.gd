extends Node2D

@export var initial_spawn := 1          
var bottle_list = [
	preload("res://bottles/bottle.tscn"),
	preload("res://bottles/bottle_2.tscn")
]

var total_spawned := 0                  

func _ready() -> void:
	randomize()
	var first = min(initial_spawn, Globals.trash_count)
	for i in range(first):
		_spawn_one()

func _spawn_one() -> void:
	if total_spawned >= Globals.trash_count:
		return
	var idx = randi_range(0, bottle_list.size() - 1)
	var b = bottle_list[idx].instantiate()
	add_child(b)
	total_spawned += 1
	if b.has_signal("collected"):
		b.connect("collected", Callable(self, "_on_bottle_collected"))

func _on_bottle_collected() -> void:
	_spawn_one()
