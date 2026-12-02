extends CharacterBody2D

const SPEED = 300.0
const JUMP_VELOCITY = -600.0
const GRAVITY = 1500.0

var coyote_time = 0.1
var coyote_timer = 0.0

func _physics_process(delta):
if GameManager.is_game_over:
 = Vector2.ZERO
d_slide()


# Gravity
if not is_on_floor():
.y += GRAVITY * delta
ote_timer += delta
else:
ote_timer = 0.0

# Jump
if Input.is_action_just_pressed("jump") and coyote_timer <= coyote_time:
.y = JUMP_VELOCITY
ote_timer = coyote_time + 1.0

# Horizontal
var direction = Input.get_axis("move_left", "move_right")
if direction:
.x = direction * SPEED
else:
.x = move_toward(velocity.x, 0, SPEED)

move_and_slide()

# Fall death
if global_position.y > 1000:
ager.trigger_game_over()
