extends Node

@export var ball: Ball
@export var score: Label

var difficulty := "Normal"
var current_score: int = 0
var block_scores := {"yellow_blocks" : 100, "green_blocks" : 200, "orange_blocks" : 300, "red_blocks" : 500}


var orange_blocks
var green_blocks
var red_blocks
var yellow_blocks

var audio_stream_player_2d

# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	#get_tree().paused = true
	pass


# Difficulties
func setup_easy():
	if ball:
		ball.diffculty_speed_inc = 5
		print(ball.diffculty_speed_inc)
func setup_normal():
	if ball:
		ball.diffculty_speed_inc = 10
		print(ball.diffculty_speed_inc)
		
func setup_hard():
	if ball:
		ball.diffculty_speed_inc = 15
		print(ball.diffculty_speed_inc)
		
		
func add_score(block_color: String):
	Game_Manager.score = $"Score"
	current_score += block_scores.get(block_color)
	if score:
		score.something_score(current_score)

func check_win_condition():
	if yellow_blocks.get_child_count() == 0 and \
	green_blocks.get_child_count() == 0 and \
	orange_blocks.get_child_count() == 0 and \
	red_blocks.get_child_count() == 0:
		audio_stream_player_2d.play()
		get_tree().paused = true
		
func game_over():
	$/root/Breakout/bars/main_menu.visible = true
	$/root/Breakout/bars/reload.visible = true
	if Input.is_action_just_pressed("Start"):
		get_tree().reload_current_scene()
	elif Input.is_action_just_pressed("return_to_main_menu"):
		get_tree().change_scene_to_file("res://Scenes/start&difficulty_screen.tscn")
