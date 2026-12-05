extends Area2D

@export var speed: float = 340.0


func _ready() -> void:
	add_to_group("obstacles")
	body_entered.connect(_on_body_entered)


func _process(delta: float) -> void:
	position.x -= speed * delta
	if position.x < -100.0:
		queue_free()


func _on_body_entered(body: Node2D) -> void:
	if body.has_method("die"):
		body.die()
