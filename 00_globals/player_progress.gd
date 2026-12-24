# player_progress.gd
extends Node
# This controls the player levelling system

signal level_up(new_level : int)
signal levels_pending_changed(num_levels : int)
signal xp_update(progress_pct : float)

var level : int = 1 
var total_xp : int = 0 
var current_xp : int = 0 # the current xp towards the next level
var levels_pending : int = 0 # the number of levels with unclaimed skills

func add_xp(amount : int) -> void:
	total_xp += amount
	current_xp += amount
	
	# check for level up
	print("current_xp: ", current_xp)
	#print("xp needed: ", xp_to_next_level())
	xp_update.emit(level_progress_percent())
	
	#if current_xp >= xp_to_next_level():
	while current_xp >= xp_to_next_level(): # can have more than one level up at a time
		current_xp -= xp_to_next_level()
		levels_pending += 1
		
		levels_pending_changed.emit(levels_pending)
		
		# TODO: Add level up sound?
		# TODO: Add back this code to the skill tree after claimed levels
		#level += 1
		#level_up.emit(level)
		#xp_update.emit(level_progress_percent())
	
func xp_to_next_level() -> int:
	#return (50 * level) # 50 times current level xp needed
	return roundi((50 * pow((level), 1.3))) # easier to level up at lower levels
	

func level_progress_percent() -> float:
	return (float(current_xp)/float(xp_to_next_level())) * 100.0
	
func reset() -> void:
	level = 1
	total_xp = 0
	current_xp = 0
	level_up.emit(level)
	xp_update.emit(level_progress_percent())
	
