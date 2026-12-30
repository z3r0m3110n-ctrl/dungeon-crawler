# player.gd
class_name Player extends CharacterBody2D
# All about the player

var cardinal_direction : Vector2 = Vector2.DOWN
var direction : Vector2 = Vector2.ZERO

# Player characteristics
const BASE_HEALTH = 100
@export var player_level : int = 1
@export var max_health: int = BASE_HEALTH
var health : int = max_health

# Combat
var protection: int = 0
var armor : ItemData
var can_block : bool = true


# Screen limits
var limit_left : int = 0
var limit_right : int = 0
var limit_top : int = 0
var limit_bottom : int = 0

@onready var animation_player: AnimationPlayer = $AnimationPlayer
@onready var sprite : Sprite2D = $Sprite2D
@onready var state_machine : PlayerStateMachine = $StateMachine
#@onready var tilemap: LevelTileMap = $"../Environment/Grass"
@onready var particles: CPUParticles2D = $CPUParticles2D
@onready var hurt_box: HurtBox = $Interactions/HurtBox
@onready var cooldown_timer: Timer = $CooldownTimer
@onready var hurt_box_shape: CollisionShape2D = $Interactions/HurtBox/CollisionShape2D


signal DirectionChanged(new_direction : Vector2)
signal HealthChanged(health_pct : int)

# Called when the node enters the scene tree for the first time.
func _ready():
	state_machine.Initialize(self)
	LevelManager.TileMapBoundsChanged.connect(UpdateLimits)
	Inventory.armor_changed.connect(NewArmor)
	PlayerProgress.level_up.connect(LevelUp)
	

# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process( _delta ):
	direction = Vector2(
		Input.get_axis("left","right"),
		Input.get_axis("up","down")
	).normalized()

	
func _physics_process(_delta):
	if health <= 0:
		return

	move_and_slide()
	
	# Keep the player on the grass tileset
	var margin = 50 # add a margin to the boundary
	global_position.x = clamp(global_position.x, limit_left + margin, limit_right - margin)
	global_position.y = clamp(global_position.y, limit_top + margin, limit_bottom - margin)
	
func SetDirection() -> bool:
	var new_dir : Vector2 = cardinal_direction
	if direction == Vector2.ZERO:
		return false
	
	if direction.y == 0:
		new_dir = Vector2.LEFT if direction.x < 0 else Vector2.RIGHT
	elif direction.x == 0:
		new_dir = Vector2.UP if direction.y < 0 else Vector2.DOWN
	
	if new_dir == cardinal_direction:
		return false
	
	cardinal_direction = new_dir
	DirectionChanged.emit(new_dir)
	sprite.scale.x = -2.0 if cardinal_direction == Vector2.LEFT else 2.0
	return true
	
func UpdateAnimation( state : String ) -> void:
	animation_player.play(state + "_" + AnimDirection())


func AnimDirection() -> String:
	if cardinal_direction == Vector2.DOWN:
		return "down"
	elif cardinal_direction == Vector2.UP:
		return "up"
	else:
		return "side"


func GetHurt(damage : int, damage_effect : Array[EffectType.WeaponEnchantmentType] = [], attacker: EnemyBase = null) -> void:	
	var tween : Tween
	if state_machine.current_state.name == "Block":
		damage = 0 # damage is blocked
		print("Damage blocked")
	else:
		# protection is the armor general defense value
		damage = roundi(damage * (100 - protection) / 100.0)
		
		# check for resistances to enemy enchantment damage types
		if armor and armor.armor_enchantment:
			if armor.armor_enchantment == EffectType.ArmorEnchantmentType.THORNS:
				# Reflect 25% damage back
				if attacker:
					attacker.TakeDamage(roundi(0.25*damage)) 
					Message.show_bottomUI(attacker.data.display_name + " damaged by " + armor.CreateShortName(),2.0)
				
			if EffectType.WeaponEnchantmentType.FIRE in damage_effect:
				if  EffectType.GetWeaponResistance(armor.armor_enchantment) == EffectType.WeaponEnchantmentType.FIRE:
					print("Player resisted burning")
					Message.show_bottomUI(armor.CreateShortName() + " armor resisted burning",2.0)
		else:
			if EffectType.WeaponEnchantmentType.FIRE in damage_effect:
				print("Player burning")
				damage += 1 # normal damage amount
				
				tween = create_tween()
				tween.tween_property(self, "modulate", Color.CORAL, 0.2)
				tween.tween_property(self, "modulate", Color.WHITE, 0.2)

		# show blood particle effect
		if state_machine.current_state.name != "Die" and damage > 0:
			particles.amount = 20 #50
			particles.scale_amount_min = 0.2
			particles.scale_amount_max = 0.5
			particles.gravity = Vector2.ZERO
			particles.one_shot = true
			particles.explosiveness = 1.0
			particles.direction = Vector2.RIGHT
			particles.spread = 180.0 #360.0
			particles.initial_velocity_min = 30.0;
			particles.initial_velocity_max = 60.0;
			particles.radial_accel_min = 0.0;
			particles.radial_accel_max = 20.0;
			particles.tangential_accel_min = 0.0;
			particles.tangential_accel_max = 20.0;
			particles.damping_min = 30.0;
			particles.damping_max = 0.0;
			particles.lifetime = 0.6
			particles.emitting = true
		
		
	health  -= damage # lose health if damage is positive, otherwise gain health
	health = clampi(health, 0, max_health)
	
	
	print ("Player Max Health: ", max_health, ", Current Health: ", health)
	HealthChanged.emit(HealthPercentage())
	
	
func SetWeaponBonusDamage(damage : int) -> void:
	hurt_box.SetBonusDamage(damage)
	
func IncreaseWeaponBonusDamage(damage : int) -> void:
	hurt_box.IncreaseBonusDamage(damage)
	
func UpdateLimits(bounds : Array[Vector2]) -> void:
	if bounds == []:
		return # there are no bounds
	limit_left = int(bounds[0].x)
	limit_top = int(bounds[0].y)
	limit_right = int(bounds[1].x)
	limit_bottom = int(bounds[1].y)

func NewArmor():
	armor = Inventory.get_armor()
	if armor:
		SetProtection(armor.protection)
	else:
		SetProtection(0)
	
func SetProtection(p : int) -> void:
	protection = p

func _on_cooldown_timer_timeout():
	can_block = true
	print("block cooldown timer over")

func HealthPercentage() -> float:
	return round(100.0*float(health)/float(max_health))
	
func LevelUp(_new_level : int) -> void:
	# Add to the total health and fill the health up
	max_health = BASE_HEALTH + 10*_new_level
	health = max_health
	#print("player level up called")
	HealthChanged.emit(HealthPercentage())

func SetHurtBoxArea(multiplier : float) -> void:
	# scales the hurt box circular area
	hurt_box_shape.apply_scale((Vector2(multiplier, multiplier)))
