extends CharacterBody2D

const SPEED = 300.0
const JUMP_VELOCITY = -600.0
const GRAVITY = 1500.0

var coyote_time = 0.1
var move_dir = 0.0
var jump_pressed = false
var coyote_timer = 0.0

func _physics_process(delta):
	if GameManager.is_game_over:
		velocity = Vector2.ZERO
		move_and_slide()
		return

	# Gravity
	if not is_on_floor():
		velocity.y += GRAVITY * delta
		coyote_timer += delta
	else:
		coyote_timer = 0.0

	# Jump
	if jump_pressed and coyote_timer <= coyote_time:
		velocity.y = JUMP_VELOCITY
		jump_pressed = false
		coyote_timer = coyote_time + 1.0

	# Horizontal
	var direction = move_dir
	if direction:
		velocity.x = direction * SPEED
	else:
		velocity.x = move_toward(velocity.x, 0, SPEED)

	move_and_slide()

	# Fall death
	if global_position.y > 1000:
		GameManager.trigger_game_over()
