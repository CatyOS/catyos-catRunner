extends Control

@onready var game_world: Node2D = $SubViewportContainer/SubViewport/GameWorld
@onready var score_label: Label = $HUD/ScoreLabel
@onready var game_over_label: Label = $HUD/GameOverLabel

var is_game_over: bool = false


func _ready() -> void:
	game_over_label.visible = false
	game_world.score_changed.connect(_on_score_changed)
	game_world.game_over.connect(_on_game_over)


func _process(_delta: float) -> void:
	if is_game_over and (Input.is_action_just_pressed("jump") or Input.is_key_pressed(KEY_R)):
		get_tree().reload_current_scene()


func _on_score_changed(new_score: int) -> void:
	score_label.text = "Score: %d" % new_score


func _on_game_over() -> void:
	is_game_over = true
	game_over_label.visible = true
