extends Node

# Global thing: holds stuff needed everywhere like player pos, medium for inter-scene signals

# LAYER GUIDE:
# 1: physical collision for environment
# 2: player exclusive, should only be read by things that aren't the player

signal display_text
