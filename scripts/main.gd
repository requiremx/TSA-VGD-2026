extends Control

var pending_maps : Array[String] = []
var loaded_maps : Array[Node] = []
var current_map : Node

func preload_map(map_path : String):
	ResourceLoader.load_threaded_request(map_path, "PackedScene")
	pending_maps.append(map_path)

func switch_map(map_path : String):
	$Transition/AnimationPlayer.play("fade_in")
	await $Transition/AnimationPlayer.animation_finished
	# Load map if already loaded, block thread until finished if not
	var new_map_packed : PackedScene = ResourceLoader.load_threaded_get(map_path)
	var map_node := new_map_packed.instantiate()
	# since all other pending maps are still in loaded resource form, loaded maps only pertains
	# to already loaded ones
	loaded_maps.append(map_node)
	
	add_child(map_node)
	# Map should have a list of adjacent maps that can be entered, keep those in memory
	# Map should also have a $PlayerStart node that is Node2D determining position
	
	assert("adjacent_maps" in map_node, "Map does not have an adjacent_maps list! 
	Make one and fill it with adjacent rooms/in need rooms as .tscn filepaths!")
	for map_to_be_loaded in map_node.adjacent_maps:
		preload_map(map_to_be_loaded)
	
	for map in loaded_maps: # for all added maps, hide & pause them
		# if map isn't in the adjacent_maps "keep on hand" list, it's booted out
		if map.scene_file_path in map_node.adjacent_maps or map == map_node:
			map.visible = false
			map.process_mode = Node.PROCESS_MODE_DISABLED
		else:
			map.queue_free()
			
	# set player up in correct location
	assert(map_node.get_node("PlayerStart"), "Map is missing a PlayerStart Node2D node!")
	$Player.global_position = map_node.get_node("PlayerStart").global_position
		
	map_node.visible = true
	map_node.process_mode = Node.PROCESS_MODE_PAUSABLE
	
	$Transition/AnimationPlayer.play("fade_out")
	
	current_map = map_node
	
func _ready() -> void:
	# connect signal bus
	Global.create_dialogue.connect($DialogueLayer/Dialogue.display_text)
	Global.switch_map.connect(switch_map)
	Global.show_popup.connect($PopupLayer/Popup.show_popup)
	
	preload_map("res://scenes/maps/demomap.tscn")
	switch_map("res://scenes/maps/demomap.tscn")
	$Transition/AnimationPlayer.play("fade_out")
