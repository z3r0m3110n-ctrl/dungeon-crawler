class_name HurtBox extends Area2D
# Area controls the damage that the player does

# Define default weapon stats. This is used if no weapon is equipped
const DEFAULT_DAMAGE : int = 1
const DEFAULT_DAMAGE_EFFECT : EffectType.WeaponEnchantmentType = EffectType.WeaponEnchantmentType.NONE

@export var damage : int = 0
@export var damageEffect : EffectType.WeaponEnchantmentType = EffectType.WeaponEnchantmentType.NONE
var bonus_damage : int = 0

#var max_damage : int = 3

# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	damage = DEFAULT_DAMAGE # this is the default weapon damage
	area_entered.connect(AreaEntered)
	Inventory.weapon_changed.connect(NewWeapon)


func AreaEntered(a : Area2D) -> void:
	if a is HitBox:
		a.TakeDamage(damage + bonus_damage, damageEffect)
		#print("Total damage: ", damage + bonus_damage)

func SetDamage(d : int) -> void:
	damage = d
	#clampi(damage, 0, max_damage)

func SetBonusDamage(d : int) -> void:
	bonus_damage = d
	
func IncreaseBonusDamage(d : int) -> void:
	bonus_damage += d

func SetDamageEffect(enchant : EffectType.WeaponEnchantmentType) -> void:
	damageEffect = enchant
		

func NewWeapon():
	print("New weapon detected")
	var weapon = Inventory.get_weapon()
	if weapon:
		SetDamage(weapon.damage)
		SetDamageEffect(weapon.weapon_enchantment)
	else:
		SetDamage(DEFAULT_DAMAGE)
		SetDamageEffect(DEFAULT_DAMAGE_EFFECT)
