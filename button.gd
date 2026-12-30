extends Button

func _on_pressed() -> void:
	$"..".shake(5.0)
	var rect : Rect2 = $"../Area2D/CollisionShape2D".shape.get_rect()
	var x = randi_range(rect.position.x, rect.position.x+rect.size.x)
	var y = randi_range(rect.position.y, rect.position.y+rect.size.y)
	global_position = $"../Area2D/CollisionShape2D".global_position + Vector2(x, y)
