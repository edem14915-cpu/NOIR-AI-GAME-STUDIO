extends CanvasLayer

@onready var score_label = $ScoreLabel
@onready var menu_screen = $MenuScreen
@onready var left_btn = $LeftButton
@onready var right_btn = $RightButton
@onready var jump_btn = $JumpButton

var player = null

func _process(_delta):
	if not player:
		player = get_tree().get_first_node_in_group("player")

func _ready():
	GameManager.score_changed.connect(_on_score_changed)
	
	$MenuScreen/StartButton.pressed.connect(_on_start_pressed)
	
	left_btn.button_down.connect(_on_left_down)
	left_btn.button_up.connect(_on_left_up)
	
	right_btn.button_down.connect(_on_right_down)
	right_btn.button_up.connect(_on_right_up)
	
	jump_btn.button_down.connect(_on_jump_down)
	
	left_btn.visible = false
	right_btn.visible = false
	jump_btn.visible = false
	score_label.visible = false

func _on_start_pressed():
	menu_screen.visible = false
	left_btn.visible = true
	right_btn.visible = true
	jump_btn.visible = true
	score_label.visible = true

func _on_score_changed(new_score):
	score_label.text = "Score: %d" % new_score

func _on_left_down():
	if player:
		player.set_move(-1.0)
	else:
		print("PLAYER IS NULL (Left)")

func _on_left_up():
	if player:
		player.set_move(0.0)

func _on_right_down():
	if player:
		player.set_move(1.0)
	else:
		print("PLAYER IS NULL (Right)")

func _on_right_up():
	if player:
		player.set_move(0.0)

func _on_jump_down():
	if player:
		player.do_jump()
	else:
		print("PLAYER IS NULL (Jump)")
