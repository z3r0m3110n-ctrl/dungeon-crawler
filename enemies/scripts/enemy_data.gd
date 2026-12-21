# enemy_data.gd
class_name EnemyData extends Resource
# Stores general data about enemies

# General information
@export var display_name : String = "Enemy"
@export var min_health : int = 1
@export var max_health : int = 5
@export var xp_reward : int = 20
@export var loot_table : LootTable

# Effects
@export_group("Effects")
@export var default_sound : AudioStream
@export var attack_sound : AudioStream
@export var default_particle : Texture2D

# Combat stats
@export_group("Combat")
@export var hit_damage : int = 1 # how much damage the enemy does when it hits the player
@export var inflicts: Array[EffectType.WeaponEnchantmentType] = [EffectType.WeaponEnchantmentType.NONE]
@export var weaknesses: Array[EffectType.WeaponEnchantmentType] = [EffectType.WeaponEnchantmentType.NONE]
@export var resistances: Array[EffectType.WeaponEnchantmentType] = [EffectType.WeaponEnchantmentType.NONE]
