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

enum WeaponEnchantmentType {
	NONE,
	FIRE,
	ABSORBLIFE,
	ICE,
	POISON,
	CULLING, #instanly kills monsters below level xx
	LIGHTNING,
	HOLY,
	ECLIPSE
}

enum ArmorEnchantmentType {
	NONE,
	THORNS, # when damage is dealt to the player, xx% is reflected back to enemies
	FIRERES,
	ICERES,
	LIGHTNINGRES,
	HOLYRES,
	ECLIPSERES,
	POISONRES,
	SPEED,
	MOREHEALTH,
	IRONFIST, # unarmed strikes from the player deal more damage
	STEALTH, # monsters have xx% chance of detecting player
}

# This is the general information for the item
@export_multiline var description := ""
@export var id : String # the item id
@export var display_name : String # the display name
@export var icon : Texture2D
@export var type : ItemType = ItemType.GENERAL
@export var equip_slot: EquipSlot = EquipSlot.NONE

# How items in a stack?
@export var max_stack : int = 1

# WeaponStats
@export_group("Weapon")
@export var damage := 0
@export var weapon_enchantment : WeaponEnchantmentType = WeaponEnchantmentType.NONE


# Armor Stats
@export_group("Armor")
@export var protection := 0
@export var armor_enchantment : ArmorEnchantmentType = ArmorEnchantmentType.NONE
