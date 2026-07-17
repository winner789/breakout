extends Node2D

@onready var game_manager: Node = %GameManager
@onready var breakout: Node2D = $"."
@onready var score: Label = %Score
@onready var ball: Ball = $Ball
@onready var wintext: Label = %Wintext
@onready var winsound: AudioStreamPlayer2D = $Winsound

var win_sound_played := false

func _ready() -> void:
	#GameManager.orange_blocks = $OrangeBlocks
	#GameManager.green_blocks = $GreenBlocks
	#GameManager.red_blocks = $RedBlocks
	#GameManager.yellow_blocks = $YellowBlocks


	#Loads game manager settings
	Game_Manager.ball = ball
	Game_Manager.score = score
	
	match Game_Manager.difficulty:
		"Easy":
			Game_Manager.setup_easy()
			print("Easy")
		"Normal": 
			Game_Manager.setup_normal()
			print("normal")
		"Hard":
			Game_Manager.setup_hard()
			print("Hard")

func _process(delta: float) -> void:
	#Limits the speed based on difficulty
	match Game_Manager.difficulty:
		"Easy":
			if abs(ball.velocity.x) > 500 or abs(ball.velocity.y) > 500:
				print("Reached The limit")
				ball.velocity.x = clamp(ball.velocity.x, -500, 500)
				ball.velocity.y = clamp(ball.velocity.y, -500, 500)
				ball.diffculty_speed_inc = 0
		"Normal":
			if abs(ball.velocity.x) > 750 or abs(ball.velocity.y) > 750:
				print("Reached The limit")
				ball.velocity.x = clamp(ball.velocity.x, -750, 750)
				ball.velocity.y = clamp(ball.velocity.y, -750, 750)
				ball.diffculty_speed_inc = 0
		"Hard":
			if abs(ball.velocity.x) > 1000 or abs(ball.velocity.y) > 1000:
				print("Reached The limit")
				ball.velocity.x = clamp(ball.velocity.x, -1000, 1000)
				ball.velocity.y = clamp(ball.velocity.y, -1000, 1000)
				ball.diffculty_speed_inc = 0
	#Checks if all blocks are clear
	if $Blocks.get_child_count() == 0:
		ball.hit_block.stop()
		ball.game_over_ball()
		wintext.show()
		play_win_sound_once()
	if ball.game_over == true:
		Game_Manager.game_over()
		
	
func play_win_sound_once():
	if not win_sound_played:
		winsound.play()
		win_sound_played = true
