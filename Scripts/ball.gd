extends CharacterBody2D

var game_start := false
var aiming := false 
var moving := false
var mv_dir := Vector2.ZERO
var shots = 0

@export var velocity_mult : int
@export var deceleration : int
@export var max_arrow_dist : int

@onready var arrow = $DirectionArrow
@onready var game_manager = $".."
@onready var wall = $"../Wall"

func _ready() -> void:
	arrow.max_dist = max_arrow_dist/2.0

@warning_ignore("unused_parameter")
func _on_input_event(viewport: Node, event: InputEvent, shape_idx: int) -> void:
	if game_manager.game_end:
		return
	if !moving and event is InputEventMouseButton and event.is_pressed():
		aiming = true

func _input(event: InputEvent) -> void:
	if aiming and event is InputEventMouseButton and event.is_released():
		if !game_start:
			game_start = true
			game_manager.start_game()
		
		mv_dir = dir_velocity(position - get_global_mouse_position())*5
		velocity = mv_dir
		mv_dir = mv_dir.normalized()*deceleration
		
		aiming = false
		moving = true
		arrow.update_line(Vector2.ZERO)
		shots += 1

@warning_ignore("unused_parameter")
func _process(delta: float) -> void:
	if aiming:
		arrow.update_line((position - get_global_mouse_position()))

func _physics_process(delta: float) -> void:
	#Decelerationg of ball
	if mv_dir != Vector2.ZERO:
		if mv_dir.x < 0:
			velocity.x -= mv_dir.x*delta
			
			if velocity.x >= 0:
				velocity.x = 0
				mv_dir.x = 0

		if mv_dir.x > 0:
			velocity.x -= mv_dir.x*delta
			
			if velocity.x <= 0:
				velocity.x = 0
				mv_dir.x = 0
				
		if mv_dir.y < 0:
			velocity.y -= mv_dir.y*delta
			
			if velocity.y >= 0:
				velocity.y = 0
				mv_dir.y = 0
		
		if mv_dir.y > 0:
			velocity.y -= mv_dir.y*delta
			
			if velocity.y <= 0:
				velocity.y = 0
				mv_dir.y = 0
	else:
		moving = false
	
	#Wall collisions
	var collision_info = move_and_collide(velocity * delta)
	if collision_info:
		if collision_info.get_collider().get_class() == "TileMapLayer":
			#get tile at collision
			var local_pos = wall.to_local(collision_info.get_position())
			var map_pos = wall.local_to_map(local_pos)
			var tile = wall.get_cell_tile_data(map_pos)
			if !tile:
				#tile does not exist at collision due to round error, so find surrounding cells
				var tiles = wall.get_surrounding_cells(map_pos)
				for t in tiles:
					var new_tile = wall.get_cell_tile_data(t)
					if new_tile:
						tile = new_tile
						break
			if !tile:
				return
			
			if tile.get_custom_data("bounce") != 1:
				velocity *= tile.get_custom_data("bounce")
		
		if collision_info.get_collider().get_class() == "AnimatableBody2D":
			position -= mv_dir.normalized()*10
		
		velocity = velocity.bounce(collision_info.get_normal())
		mv_dir = mv_dir.bounce(collision_info.get_normal())

func dir_velocity(dir:Vector2)->Vector2:
	if Vector2.ZERO.distance_to(dir) > max_arrow_dist:
		return dir.normalized()*max_arrow_dist
	else:
		return dir
