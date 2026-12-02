extends CanvasLayer

@onready var score_label = $HUD/ScoreLabel
@onready var start_button = $HUD/StartButton
@onready var game_over_screen = $HUD/GameOverScreen
@onready var victory_screen = $HUD/VictoryScreen
@onready var left_btn = $HUD/LeftButton
@onready var right_btn = $HUD/RightButton
@onready var jump_btn = $HUD/JumpButton
@onready var game_manager = get_node("/root/GameManager")

func _ready():
    start_button.pressed.connect(_on_start_pressed)
    left_btn.button_down.connect(_on_left_pressed)
    left_btn.button_up.connect(_on_left_released)
    right_btn.button_down.connect(_on_right_pressed)
    right_btn.button_up.connect(_on_right_released)
    jump_btn.button_down.connect(_on_jump_pressed)
    jump_btn.button_up.connect(_on_jump_released)
    game_manager.score_changed.connect(_on_score_changed)
    game_manager.state_changed.connect(_on_state_changed)
    set_process_input(true)

func _on_start_pressed():
    game_manager.start_game()
    start_button.visible = false

func _on_score_changed(new_score):
    score_label.text = "Score: %d" % new_score

func _on_state_changed(new_state):
    match new_state:
        GameManager.State.MENU:
            start_button.visible = true
            game_over_screen.visible = false
            victory_screen.visible = false
        GameManager.State.PLAY:
            game_over_screen.visible = false
            victory_screen.visible = false
        GameManager.State.GAMEOVER:
            game_over_screen.visible = true
        GameManager.State.VICTORY:
            victory_screen.visible = true

func _on_left_pressed():
    Input.action_press("ui_left")

func _on_right_pressed():
    Input.action_press("ui_right")

func _on_jump_pressed():
    Input.action_press("ui_up")

func _on_left_released():
    Input.action_release("ui_left")

func _on_right_released():
    Input.action_release("ui_right")

func _on_jump_released():
    Input.action_release("ui_up")
