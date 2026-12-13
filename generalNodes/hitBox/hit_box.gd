class_name HitBox extends Area2D

signal Damaged(damage : int, _damage_effect : EffectType.WeaponEnchantmentType)

func TakeDamage(damage : int, _damage_effect : EffectType.WeaponEnchantmentType) -> void:
	print("Take damage: ", damage) # amount of damage
	Damaged.emit(damage, _damage_effect)
	
