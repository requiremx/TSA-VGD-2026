extends Control

var loaded_maps : Array[Node] = []
var current_map : Node

# Map loading 
func start_map(map_path: String):
	# This is only used when loading from blank/clearing out a LOT of memory
	var map = load(map_path) # has to be thread-blocking
	var map_node = await map.instantiate()
	# switch map assumes node is in tree, doesn't have to be but it's good prac
	add_child(map_node)
	switch_map(map_node)
	
func preload_map(map_path : String):
	var new_map_packed = load(map_path)
	var new_map = new_map_packed.instantiate()
	add_child(new_map) # loads the resource separately and hopes it finishes for the main thread to catch
	loaded_maps.append(new_map)
	return new_map 

func switch_map(map_node: Node):
	# 2D scene must have already been loaded previously
	# Map should have a list of adjacent maps that can be entered, keep those in memory
	# Map should also have a $PlayerStart node that is Node2D determining position
	# If not already loaded, load them in background, shouldn't impact gameplay
	# because current map is already usable
	for map in loaded_maps: # for all added maps, hide & pause them
		map.visible = false
		map.process_mode = Node.PROCESS_MODE_DISABLED
		
	map_node.visible = true
	map_node.process_mode = Node.PROCESS_MODE_PAUSABLE
	
	assert("adjacent_maps" in map_node, "Map does not have an adjacent_maps list! 
	Make one and fill it with adjacent rooms/in need rooms as .tscn filepaths!")
	for map_path in map_node.adjacent_maps:
		preload_map(map_path)
		
	current_map = map_node
	
func _ready() -> void:
	Global.create_dialogue.connect($DialogueLayer/Dialogue.display_text)
	start_map("res://scenes/maps/TestMap.tscn")
	
