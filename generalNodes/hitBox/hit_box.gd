# hit_box.gd
class_name HitBox extends Area2D

signal Damaged(damage : int, damage_effect : EffectType.WeaponEnchantmentType)

func TakeDamage(damage : int, damage_effect : EffectType.WeaponEnchantmentType = EffectType.WeaponEnchantmentType.NONE) -> void:
	print("Take damage: ", damage) # amount of damage
	Damaged.emit(damage, damage_effect)
	
