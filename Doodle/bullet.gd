extends Area2D

@export var speed: float = 400.0  # скорость пули вверх

func _physics_process(delta: float) -> void:
	# Движение вверх
	position.y -= speed * delta

func _on_timer_timeout() -> void:
	queue_free()

func _on_body_entered(body: Node2D) -> void:
	queue_free()
