extends CanvasLayer

@onready var score_label = $ScoreLabel
@onready var game_over_label = $GameOverLabel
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
	GameManager.game_over.connect(_on_game_over)
	
	$MenuScreen/StartButton.pressed.connect(_on_start_pressed)
	
	left_btn.button_down.connect(_on_left_down)
	left_btn.button_up.connect(_on_left_up)
	
	right_btn.button_down.connect(_on_right_down)
	right_btn.button_up.connect(_on_right_up)
	
	jump_btn.button_down.connect(_on_jump_down)
	jump_btn.button_up.connect(_on_jump_up)
	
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

func _on_game_over():
	game_over_label.visible = true

func _on_left_down():
	if player:
		player.move_dir = -1.0

func _on_left_up():
	if player and player.move_dir < 0:
		player.move_dir = 0.0

func _on_right_down():
	if player:
		player.move_dir = 1.0

func _on_right_up():
	if player and player.move_dir > 0:
		player.move_dir = 0.0

func _on_jump_down():
	if player:
		player.jump_pressed = true

func _on_jump_up():
	if player:
		player.jump_pressed = false
