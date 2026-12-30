extends Sprite2D

@export var orbit_radius: float = 150.0
@export var orbit_speed: float = 2.5

var angle: float = 0.0

func _process(delta: float) -> void:
	var button = get_parent() as Button
	if not button:
		return
		
	angle += orbit_speed * delta
	var button_center = button.size / 2.0
	
	var offset = Vector2(cos(angle), sin(angle)) * orbit_radius
	position = button_center + offset


func _on_button_pressed() -> void:
	orbit_speed += 1
