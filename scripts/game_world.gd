extends Node2D

signal score_changed(new_score: int)
signal game_over

@export var obstacle_scene: PackedScene
@export var base_speed: float = 340.0
@export var speed_increase_per_second: float = 8.0
@export var min_spawn_time: float = 0.85
@export var max_spawn_time: float = 1.9

@onready var spawn_point: Marker2D = $SpawnPoint
@onready var spawn_timer: Timer = $SpawnTimer
@onready var player_cat: CharacterBody2D = $PlayerCat

var current_speed: float = 340.0
var score: float = 0.0
var is_running: bool = true


func _ready() -> void:
	current_speed = base_speed
	player_cat.hit_obstacle.connect(_on_player_hit)
	_schedule_next_spawn()


func _process(delta: float) -> void:
	if not is_running:
		return
	current_speed += speed_increase_per_second * delta
	score += delta * 10.0
	score_changed.emit(int(score))


func _schedule_next_spawn() -> void:
	spawn_timer.wait_time = randf_range(min_spawn_time, max_spawn_time)
	spawn_timer.start()


func _on_spawn_timer_timeout() -> void:
	if not is_running or obstacle_scene == null:
		return
	var obstacle := obstacle_scene.instantiate()
	obstacle.position = spawn_point.position
	obstacle.speed = current_speed
	add_child(obstacle)
	_schedule_next_spawn()


func _on_player_hit() -> void:
	if not is_running:
		return
	is_running = false
	spawn_timer.stop()
	for child in get_children():
		if child.is_in_group("obstacles"):
			child.set_process(false)
	game_over.emit()
