extends Node2D

var fish_list = [
	preload("res://fishes/fish1.tscn"),
	preload("res://fishes/fish2.tscn"),
	preload("res://fishes/fish3.tscn"),
	preload("res://fishes/fish4.tscn")
]

var fish_count = randi_range(6, 8)

func _ready() -> void:
	randomize()
	for i in range(fish_count):
		var num = randi_range(0, fish_list.size() - 1)
		var fish = fish_list[num].instantiate()
		add_child(fish)


func _on_control_fish_saved() -> void:
	var num = randi_range(0, fish_list.size() - 1)
	var fish = fish_list[num].instantiate()
	add_child(fish)
