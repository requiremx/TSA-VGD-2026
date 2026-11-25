@tool # so it can work in editor trust trust trust (definitely didn't have to find gd docs for this)
extends Node2D

# Base abstract interactible class
# Plug and play! Just shove in EVERYTHING REQUIRED AAGGGHGHH

# these names are so helpful
@onready var player_detection_area = $PlayerDetector
@onready var physical_collider = $PhysicalCollider
@onready var sprite = $AnimatedSprite2D
@onready var tooltip = $AnimatedSprite2D/Tooltip

# great wall of exports
## If checked, interacting will trigger a dialogue sequence. 
@export var dialogue : bool = true
## The text to be displayed
@export_multiline var dialogue_text : String = "Wow, an object!"
## The shape used for the player detection & activation range
@export var detection_shape : Shape2D:
	set(new_shape):
		detection_shape = new_shape
		get_node("PlayerDetector/CollisionShape2D").shape = new_shape # godot doesn't like that static path

## If ticked, the object has physical collision and uses collision_shape as its shape
@export var collision_enabled : bool = true:
	set(new_val):
		get_node("PhysicalCollider/CollisionShape2D").set_deferred("disabled", !new_val)
		collision_enabled = new_val

## If collision_enabled is ticked, this is the collision shape that the object uses. 
@export var collision_shape : Shape2D:
	set(new_shape):
		collision_shape = new_shape
		get_node("PhysicalCollider/CollisionShape2D").shape = new_shape

## The string name of the input that activates the interactible
@export_custom(PROPERTY_HINT_INPUT_NAME, "show_builtin") var interaction_command = "interact" # thanks godot export docs
## The tooltip that appears when the player enters the activation area, providing a button hint. 
@export var tooltip_text : String = "SPACE"
## The animation set that the interactible uses. 
@export var animation : SpriteFrames

var is_player_detected := true

# show & hide tooltip when entering and stuff
func _player_entered(_body: Node2D) -> void:
	tooltip.visible = true
	is_player_detected = true

func _player_exited(_body: Node2D) -> void:
	tooltip.visible = false
	is_player_detected = false
	
# actually executes stuff/dialogue when interacted with
func _unhandled_key_input(event) -> void:
	if event.is_action("interact") and is_player_detected and !Global.dialogue_on:
		Global.create_dialogue.emit(dialogue_text)
