extends CharacterBody2D

@export var bounce_velocity: float = -700.0  

func _on_top_area_body_entered(body: Node2D) -> void:
	if body.name == "Player":
		body.velocity.y = bounce_velocity
		queue_free()

func _on_bottom_area_area_entered(area: Area2D) -> void:
	if area.is_in_group("Bullets"):
		queue_free()	
