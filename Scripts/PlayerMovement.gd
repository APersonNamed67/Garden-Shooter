extends CharacterBody2D

var moveX = 0
var moveY = 0
var move : Vector2
var moveSpeed = 500

func _process(_delta: float) -> void:
	if Input.get_action_strength("up"):
		moveY = -moveSpeed
	elif Input.get_action_strength("down"):
		moveY = moveSpeed
	else:
		moveY = 0
	if Input.get_action_strength("left"):
		moveX = -moveSpeed
	elif Input.get_action_strength("right"):
		moveX = moveSpeed
	else:
		moveX = 0
	move = Vector2(moveX,moveY)

func _physics_process(_delta: float) -> void:
	velocity = move
	move_and_slide()
