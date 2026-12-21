# loot_table.gd
class_name LootTable extends Resource

@export var drop_probability : float = 0.45 # chance of dropping an item
@export var enchantment_probability : float = 0 # chance of enchanted item
@export var entries: Array[ItemData]

func ChooseItem(level : int) -> ItemData:
# pick the item to drop
	if randf() > drop_probability:
		return null
	
	# find the items that match the player's level	
	var available = entries.filter(func(item) : return item.min_level <= level )
	
	
	if available.is_empty():
		return null
	# choose one of the available items
	#print("available loot: ", available)
	
	# TODO: Add possibility of random enchantment to dropped item
	return (available[randi_range(0, available.size()-1)])
	
	
