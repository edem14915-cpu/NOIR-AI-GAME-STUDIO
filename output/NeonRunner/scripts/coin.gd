extends Area2D

func _ready():
body_entered.connect(_on_body_entered)

func _on_body_entered(body):
if body.name == "Player":
GameManager.add_score(10)
queue_free()
