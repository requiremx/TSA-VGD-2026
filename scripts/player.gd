extends CharacterBody2D

const player_speed = 100

# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	pass # Replace with function body.

# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta: float) -> void:
	var mov_vec: Vector2 = Input.get_vector("left", "right", "up", "down")
	velocity = mov_vec * player_speed * delta * 60
	move_and_slide()
