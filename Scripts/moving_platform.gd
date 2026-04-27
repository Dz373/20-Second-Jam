extends Path2D
class_name MovingPlatform

@export var spd_scale = 1.0

@onready var animation = $AnimationPlayer

func _ready() -> void:
	animation.speed_scale = spd_scale
