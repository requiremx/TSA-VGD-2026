extends Node

# Global thing: holds stuff needed everywhere like player pos, medium for inter-scene signals

# LAYER GUIDE:
# 1: physical collision for environment
# 2: player exclusive, should only be read by things that aren't the player

@warning_ignore_start("unused_signal")
signal create_dialogue(text)
# when dialogue is used, player input is halted and other dialogue reqs are suppressed
var dialogue_on = false
signal advance_dialogue

signal switch_map(map_path: String)

signal show_popup(node: Node, parent: Node)
