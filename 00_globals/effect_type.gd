extends Node
# defines the effect types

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

func GetWeaponResistance(armor : ArmorEnchantmentType) -> WeaponEnchantmentType:
	match armor:
		ArmorEnchantmentType.FIRERES:
			return WeaponEnchantmentType.FIRE
		ArmorEnchantmentType.ICERES:
			return WeaponEnchantmentType.ICE
		ArmorEnchantmentType.LIGHTNINGRES:
			return WeaponEnchantmentType.LIGHTNING
		ArmorEnchantmentType.HOLYRES:
			return WeaponEnchantmentType.HOLY
		ArmorEnchantmentType.ECLIPSERES:
			return WeaponEnchantmentType.ECLIPSE
		ArmorEnchantmentType.POISONRES:
			return WeaponEnchantmentType.POISON
		_:
			return WeaponEnchantmentType.NONE
		
	
