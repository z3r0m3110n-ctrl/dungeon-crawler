class_name EnemyData extends Resource

# General information
@export var display_name : String = "Enemy"
@export var min_health : int = 1
@export var max_health : int = 5
@export var sound : AudioStream

# Combat stats
@export var hit_damage : int = 1 # how much damage the enemy does when it hits the player
@export var inflicts: Array[EffectType.WeaponEnchantmentType] = []
@export var weaknesses: Array[EffectType.WeaponEnchantmentType] = []
@export var resistances: Array[EffectType.WeaponEnchantmentType] = []

# TODO: Add default particles, different sounds
