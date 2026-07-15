extends CharacterBody2D

var rotationSpeed = 0.05
var reloading = false
var reloadBoost = 1
var rotationAcelleration = 0.15

func _process(_delta: float) -> void:
	if Input.get_action_strength("reload") or Input.get_action_strength("chargeShot"): 
		reloading = true
	else:
		reloading = false
	if reloading == true:
		reloadBoost += rotationAcelleration
	else:
		reloadBoost -= rotationAcelleration / 2
	reloadBoost = clamp(reloadBoost,1.5,4)
	position = get_global_mouse_position()
	rotation += rotationSpeed * reloadBoost
