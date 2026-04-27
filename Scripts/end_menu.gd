extends Control

@onready var shot_counter = $Shots
@onready var time_counter = $Time
@onready var game_manager = $".."
@onready var nxt = $NextLevel

func _on_button_button_down() -> void:
	get_tree().reload_current_scene()


func _on_next_level_button_down() -> void:
	var file = "res://Scenes/level%d.tscn" % (game_manager.level+1)
	get_tree().change_scene_to_file(file)
