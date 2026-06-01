extends CharacterBody2D

const GRAVITY = 1000
const MAX_HORIZONTAL_SPEED = 140
const HORIZONTAL_ACCELERATION = 2000
const JUMP_SPEED = 360
const JUMP_TERMINATION_MULTIPLIER = 5

func get_input_vector():
	var input_vector = Input.get_vector("left", "right", "down", "up")
	input_vector.x = Input.get_action_strength("right") - Input.get_action_strength("left")
	input_vector.y = -1 if Input.is_action_just_pressed("up") else 0
	return input_vector

func _physics_process(delta):
	var input_vector = get_input_vector()
	
	velocity.x += input_vector.x * HORIZONTAL_ACCELERATION * delta
	if input_vector.x == 0:
		velocity.x = lerp(0.0, velocity.x, pow(2.0, -50.0 * delta))
		
	velocity.x = clamp(velocity.x, -MAX_HORIZONTAL_SPEED, MAX_HORIZONTAL_SPEED)
	
	if input_vector.y < 0 && is_on_floor():
		velocity.y = input_vector.y * JUMP_SPEED

	if velocity.y < 0 && !Input.is_action_pressed("up"):
		velocity.y += GRAVITY * JUMP_TERMINATION_MULTIPLIER * delta
	else:
		velocity.y += GRAVITY * delta
	
	move_and_slide()
