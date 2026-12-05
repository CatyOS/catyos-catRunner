extends CharacterBody2D

signal hit_obstacle

@export var jump_velocity: float = -540.0
@export var gravity: float = 1500.0

@onready var animated_sprite: AnimatedSprite2D = $AnimatedSprite2D

var is_alive: bool = true


func _ready() -> void:
	animated_sprite.play("run")


func _physics_process(delta: float) -> void:
	if not is_alive:
		return

	if not is_on_floor():
		velocity.y += gravity * delta

	var jump_pressed := Input.is_action_just_pressed("jump") or Input.is_mouse_button_pressed(MOUSE_BUTTON_LEFT)
	if jump_pressed and is_on_floor():
		velocity.y = jump_velocity

	move_and_slide()
	_update_animation()


func _update_animation() -> void:
	if not is_on_floor():
		if animated_sprite.animation != "jump":
			animated_sprite.play("jump")
	else:
		if animated_sprite.animation != "run":
			animated_sprite.play("run")


func die() -> void:
	if not is_alive:
		return
	is_alive = false
	animated_sprite.play("idle")
	hit_obstacle.emit()
