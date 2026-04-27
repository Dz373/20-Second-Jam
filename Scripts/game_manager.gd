extends Node2D

@onready var ball = $Ball
@onready var timer_bar = $TimerBar
@onready var end_menu = $EndMenu

var timer = 20
var game_end := false
var shots = 0
var time = 0
@export var level = 0

func _ready() -> void:
	set_process(false)

func _process(delta: float) -> void:
	time += delta

func start_game():
	print("start")
	set_process(true)
	timer_bar.start_timer()
	await get_tree().create_timer(timer).timeout
	
	set_process(false)
	time = 20.00
	if !game_end:
		ball.velocity = Vector2.ZERO
		ball.mv_dir = Vector2.ZERO
		ball.aiming = false
		end_menu.nxt.visible = false
		end_game()

func end_game():
	game_end = true
	
	end_menu.visible = true
	end_menu.shot_counter.text = "Shots: " + str(ball.shots)
	end_menu.time_counter.text = "Time: %.2f" % time
	
	print("end")

func beat_game():
	print("win")
	ball.queue_free()
	
	if !game_end:
		end_menu.nxt.visible = true
		end_game()
