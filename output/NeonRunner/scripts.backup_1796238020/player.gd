extends CharacterBody2D

@onready var sprite = $Sprite
@onready var camera = $Camera2D
@onready var game_manager = get_node("/root/GameManager")

var speed = 200
var jump_velocity = -400
var coyote_time = 0.15
var coyote_timer = 0.0
var direction = 0

func _physics_process(delta):
    var input_dir = 0
    if Input.is_action_pressed("ui_left"):
        input_dir -= 1
    if Input.is_action_pressed("ui_right"):
        input_dir += 1
    direction = input_dir
    velocity.x = direction * speed
    if not is_on_floor():
        coyote_timer += delta
    else:
        coyote_timer = 0.0
    if Input.is_action_just_pressed("ui_up") and coyote_timer <= coyote_time:
        velocity.y = jump_velocity
    velocity.y += 20 # gravity
    move_and_slide()

func _on_Pickup_body_entered(body):
    if body == self:
        game_manager.add_score(1)
        $Pickup.queue_free()

func _on_Enemy_body_entered(body):
    if body == self:
        game_manager.take_damage()
        # optional knockback
