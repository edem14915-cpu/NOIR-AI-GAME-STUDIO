extends CharacterBody2D

@onready var game_manager = get_node("/root/GameManager")
var patrol_distance = 150
var speed = 100
var start_position = Vector2()
var moving_right = true

func _ready():
    start_position = global_position

func _physics_process(delta):
    var target_x = start_position.x + (patrol_distance if moving_right else -patrol_distance)
    if moving_right and global_position.x >= target_x:
        moving_right = false
    elif not moving_right and global_position.x <= target_x:
        moving_right = true
    velocity.x = speed if moving_right else -speed
    velocity.y += 20
    move_and_slide()

func _on_body_entered(body):
    if body.is_in_group("Player"):
        game_manager.take_damage()
