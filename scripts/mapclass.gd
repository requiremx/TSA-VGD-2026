extends Node2D 
class_name Map

# Couple of base functions for making maps.

func switch_to_map(map_path: String):
	Global.switch_map.emit(map_path)
	
func show_popup(node_path: NodePath):
	# Godot won't like it but please 
	Global.show_popup.emit(get_node(node_path), self)
