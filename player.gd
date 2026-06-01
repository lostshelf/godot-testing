extends CharacterBody2D

var max_speed = 200
var speed_step = 50
var jump = 400
var gravity = 750
var jump_cooldown = 0

func _physics_process(delta):
	var input_vector = Input.get_vector()
	
	velocity.x += input_vector.x * HORIZONTAL_ACCELERATION * delta
	if input_vector.x == 0:
		velocity.x = lerp(0, velocity.x, pow(2, -50 * delta))
		
	velocity.x = clamp(velocity.x, -MAX_HORIZONTAL_SPEED, MAX_HORIZONTAL_SPEED)
	
	if input_vector.y < 0 && (is_on_floor() || !coyote_timer.is_stopped()):
		velocity.y = input_vector.y * JUMP_SPEED
		jump_sound.play()

	if velocity.y < 0 && !Input.is_action_pressed("jump"):
		velocity.y += GRAVITY * JUMP_TERMINATION_MULTIPLIER * delta
	else:
		velocity.y += GRAVITY * delta
	
	velocity = move_and_slide(velocity, Vector2.UP)
