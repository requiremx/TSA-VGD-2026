extends Control

@onready var dialoguetext = $CanvasLayer/Dialogue/MarginContainer/Panel/MarginContainer/RichTextLabel

# very simple for now
func display_text(text):
	# hide text, add text, then slowly show w/ visibletext thing
	dialoguetext.visible_characters = 0
	dialoguetext.text = text
	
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
	# signals to other nodes that dialogue is done
	Global.dialogue_on = false
	
func _ready() -> void:
	Global.create_dialogue.connect(display_text)
