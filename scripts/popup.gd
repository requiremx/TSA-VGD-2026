extends MarginContainer

# Popups are handled in this way:
# connected to a signal in global
# when fired, sending node/interactible sends a node object with the signal
# node object should be a control, seized from its parents
# immediately appended to current node
# control is handed over
# when escape command is selected, return control, fade out, return to parent

func show_popup(node: Node, parent : Node):
	parent.remove_child(node)
	add_child(node)
	node.visible = true
	visible = true
	get_tree().paused = true
