# enemy_base.gd
class_name EnemyBase extends CharacterBody2D
# The base enemy class

@export var data : EnemyData # data resource defined in enemy_data.gd

var health_range: int = 5
var health : int = 5
var player : Node2D

var speed_multiplier : float = 1.0 # speed effect
var died : bool = false


# map limits
var limit_left : int = 0
var limit_right : int = 0
var limit_top : int = 0
var limit_bottom : int = 0

@onready var animation_player: AnimationPlayer = $AnimationPlayer
@onready var cpu_particles_2d: CPUParticles2D = $CPUParticles2D
@onready var hit_box: HitBox = $HitBox
#@onready var tilemap: LevelTileMap = $"../../Environment/Grass"
@onready var audio: AudioStreamPlayer2D = $AudioStreamPlayer2D
@onready var healthbar: ProgressBar = $Healthbar

func _ready() -> void:
	health_range = randi_range(data.min_health,data.max_health) # set random amount of health
	health = health_range
	healthbar.value = roundi(100.0*float(health)/float(health_range))
	healthbar.visible = false
	
	var style = StyleBoxFlat.new()
	style.bg_color = Color("b20000ff")

	healthbar.add_theme_stylebox_override("background", style)


	$HitBox.Damaged.connect(TakeDamage)
	animation_player.play("idle_down")
	
	# find the player
	player = get_tree().get_first_node_in_group("Player")
	
	# get the level map limits
	LevelManager.TileMapBoundsChanged.connect(UpdateLimits)
	UpdateLimits(LevelManager.current_tilemap_bounds)

func TakeDamage(damage : int, damageEffect : EffectType.WeaponEnchantmentType = EffectType.WeaponEnchantmentType.NONE) -> void:
	var tween : Tween
	healthbar.visible = true
	if !died:
		modulate = Color.WHITE
		if PlayerProgress.owned_skills.has("RendSkill"):
			cpu_particles_2d.color = Color.RED
		else:
			cpu_particles_2d.color = Color.WHITE
		cpu_particles_2d.texture = data.default_particle
		print("damage effect: ",damageEffect)
		
		if damageEffect == EffectType.WeaponEnchantmentType.FIRE:
			if damageEffect in data.resistances:
				print(name ," reisted burning")
			else:
				print(name ," burning")
				damage += 1 # normal damage amount
				cpu_particles_2d.amount = 20
				if damageEffect in data.weaknesses:
					print(name ," weakness to burning")
					damage += 1 # weakness adds more damage
					cpu_particles_2d.amount = 50
				tween = create_tween()
				tween.tween_property(self, "modulate", Color.ORANGE, 0.2)
				tween.tween_property(self, "modulate", Color.WHITE, 0.2)
				cpu_particles_2d.color = Color.WHITE
				cpu_particles_2d.texture = load("res://Tile Maps/particles/fire.png")
		elif damageEffect == EffectType.WeaponEnchantmentType.ABSORBLIFE:
			print("player absorbs health")
			tween = create_tween()
			tween.tween_property(self, "modulate", Color.BLUE_VIOLET, 0.2)
			tween.tween_property(self, "modulate", Color.WHITE, 0.2)
			cpu_particles_2d.color = Color.WHITE
			cpu_particles_2d.texture = load("res://Tile Maps/particles/absorb-life.png")
			cpu_particles_2d.amount = 20
			player.GetHurt(-damage)
		elif damageEffect == EffectType.WeaponEnchantmentType.ICE:
			if damageEffect in data.resistances:
				print(name ," reisted freezing")
			else:
				print(name ," freezing")
				damage += 1 # normal damage amount
				if damageEffect in data.weaknesses:
					print(name ,"weakness to freezing")
					damage += 1 # weakness adds more damage
					cpu_particles_2d.amount = 50
				cpu_particles_2d.color = Color.WHITE
				cpu_particles_2d.texture = load("res://Tile Maps/particles/ice.png")
				tween = create_tween()
				tween.tween_property(self, "modulate", Color.AQUA, 0.2)
				tween.tween_property(self, "modulate", Color.WHITE, 0.2)
				# shade slows down
				speed_multiplier = 0.25
				animation_player.speed_scale = 0.25
			
		# apply damage to health
		health -= damage
		print("Total damage: ", damage)
		healthbar.value = roundi(100.0*float(health)/float(health_range))
		print(name ," health: ", health)
		
		# make the particles explode
		cpu_particles_2d.scale_amount_min = 0.5
		cpu_particles_2d.scale_amount_max = 1.1
		cpu_particles_2d.gravity = Vector2.ZERO
		cpu_particles_2d.one_shot = true
		cpu_particles_2d.explosiveness = 1.0
		cpu_particles_2d.direction = Vector2.RIGHT
		cpu_particles_2d.spread = 180.0 #360.0
		cpu_particles_2d.initial_velocity_min = 100.0;
		cpu_particles_2d.initial_velocity_max = 200.0;
		cpu_particles_2d.radial_accel_min = 100.0;
		cpu_particles_2d.radial_accel_max = 150.0;
		cpu_particles_2d.tangential_accel_min = 200.0;
		cpu_particles_2d.tangential_accel_max = 250.0;
		cpu_particles_2d.damping_min = 0.0;
		cpu_particles_2d.damping_max = 0.0;
		cpu_particles_2d.lifetime = 1.0
		cpu_particles_2d.emitting = true

		
		if health <= 0:
			died = true
			if tween and tween.is_running():
				tween.kill()
			await DeathAnim() # show death animation
			PlayerProgress.add_xp(data.xp_reward)
			DropLoot()
			queue_free() # the enemy is gone

func UpdateLimits(bounds : Array[Vector2]) -> void:
	if bounds == []:
		return # there are no bounds
	limit_left = int(bounds[0].x)
	limit_top = int(bounds[0].y)
	limit_right = int(bounds[1].x)
	limit_bottom = int(bounds[1].y)
	
func PlaySound(stream: AudioStream) -> void:
	if stream == null:
		return
	audio.stream = stream
	audio.pitch_scale = randf_range (0.5, 1.5)
	audio.play()

func DropLoot() -> void:
	var loot_item = data.loot_table.ChooseItem(PlayerProgress.level)
	
	if loot_item:
		var loot_scene = load(loot_item.scene).instantiate()
	
		# Add the loot up to the level
		#get_tree().current_scene.add_child(loot_scene)
		#get_tree().current_scene.add_child.call_deferred(loot_scene)
		get_parent().add_child.call_deferred(loot_scene)
		loot_scene.global_position = global_position

func DeathAnim() -> void:
	print("Default death animation")
	var tween = create_tween()
	tween.tween_property(self, "modulate:a", 0.0, 1.0) #fade out
	await tween.finished
	
