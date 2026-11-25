extends Control

@onready var dialoguetext = $Dialogue/MarginContainer/Panel/MarginContainer/RichTextLabel

# very simple for now
func display_text(text):
	# hide text, add text, then slowly show w/ visibletext thing
	dialoguetext.visible_characters = 0
	dialoguetext.text = text
	
	
