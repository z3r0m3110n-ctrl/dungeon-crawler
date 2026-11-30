class_name SlotUI extends Panel

@export var index : int = 0
@export var equip_slot: ItemData.EquipSlot = ItemData.EquipSlot.NONE
@export var kind: Inventory.Kind = Inventory.Kind.INVENTORY
@onready var icon: TextureRect = $Icon
@onready var quantity_label: Label = $QuantityLabel



func has_item() -> bool:
	return Inventory._get_stack(kind, index) != null


func refresh():
	#print("refresh ", kind, " ", index, " icon=", icon.texture if icon else "NO ICON NODE")
	var stack : ItemStack = Inventory._get_stack(kind,index)
	
	# there is no item to display
	#if stack == null:
	#	icon.texture = null
	icon.texture = null
	if stack:
		#print("refresh kind=", kind, " index=", index, " item=", stack.item.display_name,
				#" icon=", stack.item.icon, " icon_node_size=", icon.size,
				#" slot_size=", size, " slot_pos=", global_position)
		icon.texture = stack.item.icon
		
		if stack.quantity > 1: #don't display number if only one of them
			quantity_label.text = str(stack.quantity)
		tooltip_text = stack.item.CreateTooltip()
		#if stack.item.armor_enchantment == stack.item.ArmorEnchantmentType.NONE and stack.item.weapon_enchantment == stack.item.WeaponEnchantmentType.NONE:
			#tooltip_text = "%s\n%s" % [stack.item.display_name, stack.item.description] 
		#else:
			#tooltip_text = "Enchanted %s\n%s" % [stack.item.display_name, stack.item.description] 
			#

func _get_drag_data(_at: Vector2) -> Variant:
	var s: ItemStack = Inventory._get_stack(kind, index)
	#print("DRAG START kind=", kind, " index=", index, " stack=", s)
	if s == null: return null
	var preview := TextureRect.new()
	preview.texture = s.item.icon
	preview.size = Vector2(32, 32)
	set_drag_preview(preview)
	return {"kind": kind, "index": index}

#func GetStats() -> void:
	#var s: ItemStack = Inventory._get_stack(kind, index)
	#icon.texture = s.item.icon if s else null
	#quantity_label.text = str(s.qty) if s and s.qty > 1 else ""
#
	#if s != null:
		#ItemStats.emit(s.item)
		#print("this is being emitted")
	#else:
		#print("slot ", index, " is empty")

func _can_drop_data(_at: Vector2, data: Variant) -> bool:
	if not (data is Dictionary and data.has("index")):
		return false
	var carried: ItemStack = Inventory._get_stack(data.kind, data.index)
	var occupant: ItemStack = Inventory._get_stack(kind, index)
	var ok: bool = Inventory._accepts(kind, index, carried) \
			and Inventory._accepts(data.kind, data.index, occupant)
	return ok

func _drop_data(_at: Vector2, data: Variant) -> void:
	Inventory.move(data.kind, data.index, kind, index)

#func _create_tooltip(item : ItemData) -> String:
	#var st : String = "%s" % [item.display_name]
	#if item.type == item.ItemType.WEAPON:
		#if item.weapon_enchantment == item.WeaponEnchantmentType.NONE:
			#st = "%s\nDamage: %s" % [item.display_name, item.damage]
		#else:
			#match item.weapon_enchantment:
				#item.WeaponEnchantmentType.FIRE:
					#st = "Flaming %s\nDamage: %s" % [item.display_name, item.damage]
					#st += "\nFire Damage: 1"
				#item.WeaponEnchantmentType.ABSORBLIFE:
					#st = "%s of Vampirism\nDamage: %s" % [item.display_name, item.damage]
					#st += "\nAbsorbs life from enemy"
				#item.WeaponEnchantmentType.ICE:
					#st = "Freezing %s\nDamage: %s" % [item.display_name, item.damage]
					#st += "\nFrost Damage: 1"
				#item.WeaponEnchantmentType.POISON:
					#st = "Poisonous %s\nDamage: %s" % [item.display_name, item.damage]
					#st += "\nPoison Damage: 1" # TODO: lingering effect
				#item.WeaponEnchantmentType.CULLING:
					#st = "Reaper's %s\nDamage: %s" % [item.display_name, item.damage]
					#st += "\nInstantly kills monsters below level 3" # TODO: confirm level
				#item.WeaponEnchantmentType.LIGHTNING:
					#st = "Shocking %s\nDamage: %s" % [item.display_name, item.damage]
					#st += "\nLightning Damage: 1"
				#item.WeaponEnchantmentType.HOLY:
					#st = "Blessed %s\nDamage: %s" % [item.display_name, item.damage]
					#st += "\nHoly Damage: 1" 
				#item.WeaponEnchantmentType.ECLIPSE:
					#st = "Devil's %s\nDamage: %s" % [item.display_name, item.damage]
					#st += "\nEclipse Damage: 1" 
#
	#elif item.type == item.ItemType.ARMOR:
		#if item.armor_enchantment == item.ArmorEnchantmentType.NONE:
			#st = "%s\nProtection: %s" % [item.display_name, item.protection]
		#else:
			#match item.armor_enchantment:
				#item.ArmorEnchantmentType.THORNS:
					#st = "Thorny %s\nProtection: %s" % [item.display_name, item.protection]
					#st += "\n25% damage reflected back to enemies"
				#item.ArmorEnchantmentType.FIRERES:
					#st = "Crimson %s\nProtection: %s" % [item.display_name, item.protection]
					#st += "\nFire protection"
				#item.ArmorEnchantmentType.ICERES:
					#st = "Insulating %s\nProtection: %s" % [item.display_name, item.protection]
					#st += "\nIce protection"
				#item.ArmorEnchantmentType.LIGHTNINGRES:
					#st = "Rubber-Sealed %s\nProtection: %s" % [item.display_name, item.protection]
					#st += "\nLightning protection"
				#item.ArmorEnchantmentType.HOLYRES:
					#st = "Blasphemous %s\nProtection: %s" % [item.display_name, item.protection]
					#st += "\nHoly protection"
				#item.ArmorEnchantmentType.ECLIPSERES:
					#st = "%s of Prayers\nProtection: %s" % [item.display_name, item.protection]
					#st += "\nEclipse protection"
				#item.ArmorEnchantmentType.POISONRES:
					#st = "Apothcary's %s\nProtection: %s" % [item.display_name, item.protection]
					#st += "\nPoison protection"
				#item.ArmorEnchantmentType.SPEED:
					#st = "Winged %s\nProtection: %s" % [item.display_name, item.protection]
					#st += "\nPlayer can move faster"
				#item.ArmorEnchantmentType.MOREHEALTH:
					#st = "Reptilitan %s\nProtection: %s" % [item.display_name, item.protection]
					#st += "\nPlayer has more health"
				#item.ArmorEnchantmentType.IRONFIST:
					#st = "%s of the Brawler\nProtection: %s" % [item.display_name, item.protection]
					#st += "\nPlayer deals more unarmed damage"
				#item.ArmorEnchantmentType.STEALTH:
					#st = "%s of the Knave\nProtection: %s" % [item.display_name, item.protection]
					#st += "\nPlayer has a 25% chance to be undetected by enemies"
	#else:
		#st += "\n%s" % [item.description] 
	#return st
	
	
