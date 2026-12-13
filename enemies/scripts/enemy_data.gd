class_name EnemyData extends Resource

# General information
@export var display_name : String = "Enemy"
@export var min_health : int = 1
@export var max_health : int = 5
@export var sound : AudioStream

@export var hit_damage : int = 1 # how much damage the sprite does when it hits the player
