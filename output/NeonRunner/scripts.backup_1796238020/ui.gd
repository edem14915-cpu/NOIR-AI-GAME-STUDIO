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
    left_btn.pressed.connect(_on_left_pressed)
    right_btn.pressed.connect(_on_right_pressed)
    jump_btn.pressed.connect(_on_jump_pressed)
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
        game_manager.State.MENU:
            start_button.visible = true
            game_over_screen.visible = false
            victory_screen.visible = false
        game_manager.State.PLAY:
            game_over_screen.visible = false
            victory_screen.visible = false
        game_manager.State.GAMEOVER:
            game_over_screen.visible = true
        game_manager.State.VICTORY:
            victory_screen.visible = true

func _on_left_pressed():
    Input.action_press("ui_left")

func _on_right_pressed():
    Input.action_press("ui_right")

func _on_jump_pressed():
    Input.action_press("ui_up")

func _unhandled_input(event):
    if event is InputEventScreenTouch and not event.pressed:
        Input.action_release("ui_left")
        Input.action_release("ui_right")
        Input.action_release("ui_up")
