class_name ItemData extends Resource

enum ItemType {
	WEAPON,
	ARMOR,
	HELMET,
	GAUNTLETS,
	GREAVES,
	BOOTS,
	PAULDRONS,
	OFFHAND,
	CONSUMABLE,
	GENERAL
}
enum EquipSlot {
	NONE,
	MAIN_HAND,
	TORSO,
	HEAD,
}

#enum WeaponEnchantmentType {
	#NONE,
	#FIRE,
	#ABSORBLIFE,
	#ICE,
	#POISON,
	#CULLING, #instanly kills monsters below level xx
	#LIGHTNING,
	#HOLY,
	#ECLIPSE
#}
#
#enum ArmorEnchantmentType {
	#NONE,
	#THORNS, # when damage is dealt to the player, xx% is reflected back to enemies
	#FIRERES,
	#ICERES,
	#LIGHTNINGRES,
	#HOLYRES,
	#ECLIPSERES,
	#POISONRES,
	#SPEED,
	#MOREHEALTH,
	#IRONFIST, # unarmed strikes from the player deal more damage
	#STEALTH, # monsters have xx% chance of detecting player
#}

# This is the general information for the item
@export_multiline var description := ""
@export var id : String # the item id
@export var display_name : String # the display name
@export var icon : Texture2D
@export_file("*.tscn") var scene : String # the scene for this item
@export var type : ItemType = ItemType.GENERAL
@export var equip_slot: EquipSlot = EquipSlot.NONE

# How items in a stack?
@export var max_stack : int = 1

# WeaponStats
@export_group("Weapon")
@export var damage := 0
@export var weapon_enchantment : EffectType.WeaponEnchantmentType = EffectType.WeaponEnchantmentType.NONE


# Armor Stats
@export_group("Armor")
@export var protection := 0
@export var armor_enchantment : EffectType.ArmorEnchantmentType = EffectType.ArmorEnchantmentType.NONE

func CreateTooltip() -> String:
	var st : String = "%s" % [display_name]
	if type == ItemType.WEAPON:
		if weapon_enchantment == EffectType.WeaponEnchantmentType.NONE:
			st = "%s\nDamage: %s" % [display_name, damage]
		else:
			match weapon_enchantment:
				EffectType.WeaponEnchantmentType.FIRE:
					st = "Flaming %s\nDamage: %s" % [display_name, damage]
					st += "\nFire Damage: 1"
				EffectType.WeaponEnchantmentType.ABSORBLIFE:
					st = "%s of Vampirism\nDamage: %s" % [display_name, damage]
					st += "\nAbsorbs life from enemy"
				EffectType.WeaponEnchantmentType.ICE:
					st = "Freezing %s\nDamage: %s" % [display_name, damage]
					st += "\nFrost Damage: 1"
				EffectType.WeaponEnchantmentType.POISON:
					st = "Poisonous %s\nDamage: %s" % [display_name, damage]
					st += "\nPoison Damage: 1" # TODO: lingering effect
				EffectType.WeaponEnchantmentType.CULLING:
					st = "Reaper's %s\nDamage: %s" % [display_name, damage]
					st += "\nInstantly kills monsters below level 3" # TODO: confirm level
				EffectType.WeaponEnchantmentType.LIGHTNING:
					st = "Shocking %s\nDamage: %s" % [display_name, damage]
					st += "\nLightning Damage: 1"
				EffectType.WeaponEnchantmentType.HOLY:
					st = "Blessed %s\nDamage: %s" % [display_name, damage]
					st += "\nHoly Damage: 1" 
				EffectType.WeaponEnchantmentType.ECLIPSE:
					st = "Devil's %s\nDamage: %s" % [display_name, damage]
					st += "\nEclipse Damage: 1" 

	elif type == ItemType.ARMOR:
		if armor_enchantment == EffectType.ArmorEnchantmentType.NONE:
			st = "%s\nProtection: %s" % [display_name, protection]
		else:
			match armor_enchantment:
				EffectType.ArmorEnchantmentType.THORNS:
					st = "Thorny %s\nProtection: %s" % [display_name, protection]
					st += "\n25% damage reflected back to enemies"
				EffectType.ArmorEnchantmentType.FIRERES:
					st = "Crimson %s\nProtection: %s" % [display_name, protection]
					st += "\nFire protection"
				EffectType.ArmorEnchantmentType.ICERES:
					st = "Insulating %s\nProtection: %s" % [display_name, protection]
					st += "\nIce protection"
				EffectType.ArmorEnchantmentType.LIGHTNINGRES:
					st = "Rubber-Sealed %s\nProtection: %s" % [display_name, protection]
					st += "\nLightning protection"
				EffectType.ArmorEnchantmentType.HOLYRES:
					st = "Blasphemous %s\nProtection: %s" % [display_name, protection]
					st += "\nHoly protection"
				EffectType.ArmorEnchantmentType.ECLIPSERES:
					st = "%s of Prayers\nProtection: %s" % [display_name, protection]
					st += "\nEclipse protection"
				EffectType.ArmorEnchantmentType.POISONRES:
					st = "Apothcary's %s\nProtection: %s" % [display_name, protection]
					st += "\nPoison protection"
				EffectType.ArmorEnchantmentType.SPEED:
					st = "Winged %s\nProtection: %s" % [display_name, protection]
					st += "\nPlayer can move faster"
				EffectType.ArmorEnchantmentType.MOREHEALTH:
					st = "Reptilitan %s\nProtection: %s" % [display_name, protection]
					st += "\nPlayer has more health"
				EffectType.ArmorEnchantmentType.IRONFIST:
					st = "%s of the Brawler\nProtection: %s" % [display_name, protection]
					st += "\nPlayer deals more unarmed damage"
				EffectType.ArmorEnchantmentType.STEALTH:
					st = "%s of the Knave\nProtection: %s" % [display_name, protection]
					st += "\nPlayer has a 25% chance to be undetected by enemies"
	else:
		st += "\n%s" % [description] 
	return st
	
func CreateShortName() -> String:
	var long_name : String = CreateTooltip()
	return long_name.split("\n")[0]
