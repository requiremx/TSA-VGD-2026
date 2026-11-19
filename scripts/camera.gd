extends Camera2D
@export var path: NodePath
var player: CharacterBody2D

# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	if path != null:
		player = get_node(path)


# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta: float) -> void:
	position = lerp(position, player.position, 0.5)
