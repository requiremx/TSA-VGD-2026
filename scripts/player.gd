extends CharacterBody2D

@export var player_speed: float = 100
@export var player_friction: float = 800
@export var player_accel: float = 500

@onready var anim = $AnimatedSprite2D

# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	pass # Replace with function body.

# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta: float) -> void:
	var mov_vec: Vector2 = Input.get_vector("left", "right", "up", "down")
	if mov_vec.x != 0:
		velocity.x = move_toward(velocity.x, mov_vec.x * player_speed, player_accel * delta)
	else:
		velocity.x = move_toward(velocity.x, 0, player_friction * delta)
	if mov_vec.y != 0:
		velocity.y = move_toward(velocity.y, mov_vec.y * player_speed, player_accel * delta)
	else:
		velocity.y = move_toward(velocity.y, 0, player_friction * delta)
	
	if velocity.y > 0:
		anim.play("down")
	elif velocity.y < 0:
		anim.play("up")
	elif velocity.x > 0:
		anim.play("right")
	elif velocity.x < 0:
		anim.play("left")
	else:
		anim.stop()
	move_and_slide()
