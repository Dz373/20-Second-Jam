extends Node2D

@onready var game_manager = $".."

@warning_ignore("unused_parameter")
func _on_area_2d_body_entered(body: Node2D) -> void:
	game_manager.beat_game()
