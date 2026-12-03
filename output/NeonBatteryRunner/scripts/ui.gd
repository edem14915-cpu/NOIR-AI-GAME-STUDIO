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
	
	# Подключаем кнопку старта
	$MenuScreen/StartButton.pressed.connect(_on_start_pressed)
	
	# Подключаем кнопки движения (нажатие и отпускание)
	left_btn.button_down.connect(func(): _on_move_pressed(-1))
	left_btn.button_up.connect(func(): _on_move_released())
	
	right_btn.button_down.connect(func(): _on_move_pressed(1))
	right_btn.button_up.connect(func(): _on_move_released())
	
	jump_btn.button_down.connect(_on_jump_pressed)
	
	# Скрываем кнопки до старта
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

# --- Логика кнопок ---
func _on_move_pressed(dir: float):
	if player:
		player.set_move(dir)

func _on_move_released():
	if player:
		player.set_move(0.0)

func _on_jump_pressed():
	if player:
		player.do_jump()
