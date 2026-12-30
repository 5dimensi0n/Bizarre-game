extends Node2D
var _shake_strength: float = 0.0
var _decay_rate: float = 5.0

func shake(strength: float, decay: float = 5.0) -> void:
	_shake_strength = max(_shake_strength, strength)
	_decay_rate = decay

func _process(delta: float) -> void:
	var cam := get_viewport().get_camera_2d()
	if _shake_strength > 0.01:
		cam.offset = Vector2(
			randf_range(-_shake_strength, _shake_strength),
			randf_range(-_shake_strength, _shake_strength)
		)
		_shake_strength = lerp(_shake_strength, 0.0, _decay_rate * delta)
	else:
		_shake_strength = 0.0
		cam.offset = Vector2.ZERO
	
