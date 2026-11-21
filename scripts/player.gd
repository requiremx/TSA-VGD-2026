extends CharacterBody2D

# if they ain't gonna be decimals use an int trust
@export var player_speed: int = 100
@export var player_friction: int = 800
@export var player_accel: int = 500

@onready var animationSprite = $AnimatedSprite2D

# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	pass # Replace with function body.

# physics process works better with a lot of stuff
func _physics_process(delta: float) -> void:
	# Get movement vector based on input, apply to movement
	var mov_vec: Vector2 = Input.get_vector("left", "right", "up", "down")

	if mov_vec.length() != 0:
		velocity = velocity.move_toward(mov_vec * player_speed, player_accel * delta)
	else:
		velocity = velocity.move_toward(Vector2.ZERO, player_friction * delta)
	
	# handle animation
	if velocity.y > 0:
		animationSprite.play("down")
	elif velocity.y < 0:
		animationSprite.play("up")
	elif velocity.x > 0:
		animationSprite.play("right")
	elif velocity.x < 0:
		animationSprite.play("left")
	else:
		animationSprite.stop()
	
	move_and_slide()
