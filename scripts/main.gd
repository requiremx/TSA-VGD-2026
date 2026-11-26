extends Control

@onready var dialoguetext = $CanvasLayer/Dialogue/MarginContainer/Panel/MarginContainer/RichTextLabel
@onready var continuelabel = $CanvasLayer/Dialogue/MarginContainer/Panel/MarginContainer/Label

# very simple for now
func display_text(text):
	# hide text, add text, then slowly show w/ visibletext thing
	dialoguetext.visible_characters = 0
	dialoguetext.text = text
	$CanvasLayer/Dialogue.visible = true
	continuelabel.visible = false
	
	# tell others that dialogue is currently taken up
	Global.dialogue_on = true
	
	# since we want the speed between characters to be constant,
	# a simple iterator is probably better than a tweeeeeeeeeeeeeeeeeeeeeeeeeeeeeeeeeeeeeeeeeeeen
	# uses a timer for slowly displaying text, sets it once and lets it keep running
	dialoguetext.get_node("Timer").start()
	for i in text:
		dialoguetext.visible_characters += 1
		await dialoguetext.get_node("Timer").timeout
		
	dialoguetext.get_node("Timer").stop()
	continuelabel.visible = true
	
	await Global.advance_dialogue # wait for dialogue to advance before next
	
	# signals to other nodes that dialogue is done
	$CanvasLayer/Dialogue.visible = false
	Global.dialogue_on = false
	
func _ready() -> void:
	Global.create_dialogue.connect(display_text)
	
func _process(_delta) -> void:
	$MeshInstance3D.rotation += Vector3(0.01, -0.01, -0.01)
	
func _input(event) -> void:
	# "Why is it not unhandled_input? You have to consider the UI!" "I AM the UI."
	if event.is_action("interact") and Global.dialogue_on:
		# global so cutscenes can sync with dialogue advancing
		Global.advance_dialogue.emit()
		get_viewport().set_input_as_handled() # event.preventDefault();
