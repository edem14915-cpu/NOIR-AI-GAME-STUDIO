extends CanvasLayer

@onready var score_label = $ScoreLabel
@onready var game_over_label = $GameOverLabel
@onready var left_btn = $LeftButton
@onready var right_btn = $RightButton
@onready var jump_btn = $JumpButton

func _ready():
GameManager.score_changed.connect(_on_score_changed)
GameManager.game_over.connect(_on_game_over)

left_btn.button_down.connect(func(): Input.action_press("move_left"))
left_btn.button_up.connect(func(): Input.action_release("move_left"))

right_btn.button_down.connect(func(): Input.action_press("move_right"))
right_btn.button_up.connect(func(): Input.action_release("move_right"))

jump_btn.button_down.connect(func(): Input.action_press("jump"))
jump_btn.button_up.connect(func(): Input.action_release("jump"))

func _on_score_changed(new_score):
score_label.text = "Score: %d" % new_score

func _on_game_over():
game_over_label.visible = true
