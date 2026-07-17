extends CharacterBody2D

const SPEED = 1000.0
var is_active := true
@onready var boostballtimer: Timer = $Boostballtimer

func _physics_process(_delta: float) -> void:
	if is_active == true:
		_on_boostballtimer_timeout()
		# Get the input direction and handle the movement/deceleration
		var direction := Input.get_axis("move_left", "move_right")
		if direction:
			velocity.x = direction * SPEED
		else:
			velocity.x = move_toward(velocity.x, 0, SPEED)

		move_and_slide()

func _process(_delta: float) -> void:
	#if Input.is_action_just_pressed("Start"):
		#get_tree().paused = false
	pass


func _on_boostballtimer_timeout() -> void:
	position.y = 1031
