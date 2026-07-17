extends CharacterBody2D
class_name Ball

var speed = 500.0
var diffculty_speed_inc: int = 0
@onready var hit_block: AudioStreamPlayer2D = $HitBlock
@onready var hit_player: AudioStreamPlayer2D = $Hit_player
@onready var lose_sound: AudioStreamPlayer2D = $Lose_sound
@onready var animation_player: AnimationPlayer = $AnimationPlayer
@onready var losetext: Label = %Losetext
@onready var score: Label = %Score
@onready var player: CharacterBody2D = $"../Player"
var current_score := 0
var game_over := false

var pause_after_sound := true

func _ready() -> void:
	velocity = Vector2(-200, 200).normalized() * speed

func _physics_process(delta: float) -> void:
	# Makes the ball bounce off
	var collision = move_and_collide(velocity * delta)
	if collision:
		velocity = velocity.bounce(collision.get_normal())
		#Get collision
		var node_collider = collision.get_collider()
		#Keeps the ball at the same angle
		var max_mag = max(abs(velocity.x), abs(velocity.y))
		velocity.x = sign(velocity.x) * max_mag
		velocity.y = sign(velocity.y) * max_mag
		#Checks for block collision
		if node_collider is StaticBody2D and not node_collider.is_in_group("world_bounds"):
			# Limit the speed in hard mode
			#Increases the ball speed each time it hits a block
			speed += diffculty_speed_inc
			update_velocity()
			print(velocity)
			# Vanishes the block and plays a sound
			node_collider.queue_free()
			hit_block.play()
			#Checks for collision with specific blocks and give points accordingly
			if node_collider.is_in_group("yellow_blocks"):
				current_score += 100
				score.text = str(current_score)
			elif node_collider.is_in_group("green_blocks"):
				current_score += 200
				score.text = str(current_score)
			elif node_collider.is_in_group("orange_blocks"):
				current_score += 300
				score.text = str(current_score)
			elif node_collider.is_in_group("red_blocks"):
				current_score += 500
				score.text = str(current_score)
		#Plays sound when ball hits the character
		elif node_collider is CharacterBody2D:
			hit_player.play()
		# Checks for gameover
		elif node_collider is StaticBody2D and node_collider.name == "Down":
			lose_sound.play()
			game_over_ball()
			losetext.show()
	if game_over == true:
		Game_Manager.game_over()
		
func update_velocity() -> void:
	velocity = velocity.normalized() * speed


func game_over_ball():
	game_over = true
	animation_player.play("Ball_lose")
	$"../Player".is_active = false
