extends CharacterBody2D

func _process(_delta: float) -> void:
	look_at(get_global_mouse_position())
	rotation_degrees = wrap(rotation_degrees,0,360)
	if rotation_degrees < 270 and rotation_degrees > 90:
		scale.y = -1
	else:
		scale.y = 1
