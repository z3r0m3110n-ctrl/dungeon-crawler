# inventory.gd
extends Node

signal inventory_changed
signal weapon_changed
signal armor_changed
signal item_dropped
signal inventory_full(item: ItemData)

enum Kind { INVENTORY, EQUIPMENT }
const INV_SIZE := 24
var slots: Array = []
var equip_layout: Array[ItemData.EquipSlot] = []
var equipment: Array = []

func _ready() -> void:
	slots.resize(INV_SIZE)
	

func setup_equipment(layout: Array[ItemData.EquipSlot]) -> void:
	equip_layout = layout
	equipment.clear()
	equipment.resize(layout.size())
	
func add_item(item: ItemData, quantity : int = 1) -> int:
	# for now, just add the item to a new slot
	for i in INV_SIZE:
		if quantity == 0: 
			break
		if slots[i] == null:
			slots[i] = ItemStack.new(item, quantity)
			quantity -= 1
	if quantity > 0: # the inventory is full
		inventory_full.emit(item)
	inventory_changed.emit()
	return quantity

	#print("add_item: ", item.display_name if item else "NULL")
	#for i in INV_SIZE:
		#if slots[i]: print("  bag slot ", i, ": ", slots[i].item.display_name)			

func _get_stack(kind: Kind, i: int) -> ItemStack:
	var arr := slots if kind == Kind.INVENTORY else equipment
	if i < 0 or i >= arr.size():
		return null
	return arr[i]
	
func _set_stack(kind: Kind, i: int, s: ItemStack) -> void:
	if kind == Kind.INVENTORY:
		slots[i] = s
	else:
		equipment[i] = s
		# check if there is a new weapon equipped
		if equip_layout[i] == ItemData.EquipSlot.MAIN_HAND:
			weapon_changed.emit()
			#print("weapon changed")
		# check if there is a new armor equipped
		if equip_layout[i] == ItemData.EquipSlot.TORSO:
			armor_changed.emit()
			#print("armor changed")

func get_player() -> Node:
	return get_tree().get_first_node_in_group("player")

func activate(index: int) -> void:
	var s: ItemStack = slots[index]
	if s == null:
		return
	match s.item.type:
		ItemData.ItemType.WEAPON, ItemData.ItemType.ARMOR:
			var target := _find_equip_slot(s.item)
			if target >= 0:
				move(Kind.INVENTORY, index, Kind.EQUIPMENT, target)

func _find_equip_slot(item: ItemData) -> int:
	var first_match := -1
	for i in equip_layout.size():
		if equip_layout[i] == item.equip_slot:
			if equipment[i] == null:
				return i                       # prefer an empty slot
			if first_match < 0:
				first_match = i
	return first_match 
	
func _accepts(kind: Kind, i: int, s: ItemStack) -> bool:
	if s == null or kind == Kind.INVENTORY:
		return true
	if i < 0 or i >= equip_layout.size():
		return false
	return s.item.equip_slot == equip_layout[i]	
	
func move(from_kind: Kind, from_i: int, to_kind: Kind, to_i: int) -> void:
	var a := _get_stack(from_kind, from_i)
	var b := _get_stack(to_kind, to_i)

	if b and from_kind == Kind.INVENTORY and to_kind == Kind.INVENTORY \
			and a.item == b.item and a.item.max_stack > 1:
		var moved := mini(a.qty, a.item.max_stack - b.qty)
		b.qty += moved
		a.qty -= moved
		if a.qty <= 0:
			slots[from_i] = null
	else:
		_set_stack(to_kind, to_i, a)
		_set_stack(from_kind, from_i, b)
		
	inventory_changed.emit()

# Return the current weapon
func get_weapon() -> ItemData:
	for i in equip_layout.size():
		if equip_layout[i] == ItemData.EquipSlot.MAIN_HAND:
			var s: ItemStack = equipment[i]
			return s.item if s else null
	return null
	
# Return the current armor
func get_armor() -> ItemData:
	for i in equip_layout.size():
		if equip_layout[i] == ItemData.EquipSlot.TORSO:
			var s: ItemStack = equipment[i]
			return s.item if s else null
	return null

# Drop an item from the inventory
func drop(kind: Kind, index: int) -> void:
	#print("this is the drop function")
	var s := _get_stack(kind, index)
	if s == null: # don't try to drop if the slot is empty
		return
		
	# Only drop one item at a time
	item_dropped.emit(s.item, 1)
	s.quantity -= 1
	if s.quantity <= 0: 
		_set_stack(kind, index, null)
		
	inventory_changed.emit() # refresh the view


	
	
