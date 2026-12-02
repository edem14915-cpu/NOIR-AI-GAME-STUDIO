extends Node

signal score_changed(new_score)
signal hp_changed(new_hp)
signal state_changed(new_state)

enum State { MENU, PLAY, PAUSE, GAMEOVER, VICTORY }
var current_state = State.MENU
var score = 0
var hp = 3

func _ready():
    emit_signal("state_changed", current_state)

func start_game():
    score = 0
    hp = 3
    current_state = State.PLAY
    emit_signal("score_changed", score)
    emit_signal("hp_changed", hp)
    emit_signal("state_changed", current_state)

func add_score(amount):
    score += amount
    emit_signal("score_changed", score)

func take_damage():
    hp -= 1
    emit_signal("hp_changed", hp)
    if hp <= 0:
        game_over()

func game_over():
    current_state = State.GAMEOVER
    emit_signal("state_changed", current_state)

func victory():
    current_state = State.VICTORY
    emit_signal("state_changed", current_state)

func restart():
    start_game()