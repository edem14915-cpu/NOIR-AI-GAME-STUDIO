extends CharacterBody2D

const SPEED = 100.0
var direction = 1
var start_x = 0.0

func _ready():
start_x = position.x

func _physics_process(delta):
if GameManager.is_game_over:


position.x += SPEED * direction * delta

# Патруль туда-сюда
if position.x > start_x + 100:
 = -1
elif position.x < start_x - 100:
 = 1

func _on_body_entered(body):
if body.name == "Player":
ager.trigger_game_over()
