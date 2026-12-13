class_name EnemyBase extends CharacterBody2D

@export var data : EnemyData # data resource


var health : int = 5
var player : Node2D

var speed_multiplier : float = 1.0 # speed effect

# map limits
var limit_left : int = 0
var limit_right : int = 0
var limit_top : int = 0
var limit_bottom : int = 0

@onready var animation_player: AnimationPlayer = $AnimationPlayer
@onready var cpu_particles_2d: CPUParticles2D = $CPUParticles2D
@onready var hit_box: HitBox = $HitBox
@onready var tilemap: LevelTileMap = $"../../Environment/Grass"
@onready var audio: AudioStreamPlayer2D = $AudioStreamPlayer2D

func _ready() -> void:
	health = randi_range(data.min_health,data.max_health) # set random amount of health
	$HitBox.Damaged.connect(TakeDamage)
	animation_player.play("idle_down")
	
	# find the player
	player = get_tree().get_first_node_in_group("Player")
	
	# get the level map limits
	LevelManager.TileMapBoundsChanged.connect(UpdateLimits)
	

func TakeDamage(damage : int, _damageEffect : EffectType.WeaponEnchantmentType) -> void:
	var tween : Tween
	
	modulate = Color.WHITE
	cpu_particles_2d.color = Color.WHITE
	cpu_particles_2d.texture = load("res://Tile Maps/particles/blast-dark.png")
	print("damage effect: ",_damageEffect)
	if _damageEffect == EffectType.WeaponEnchantmentType.FIRE:
		print(name ," burning")
		tween = create_tween()
		tween.tween_property(self, "modulate", Color.ORANGE, 0.2)
		tween.tween_property(self, "modulate", Color.WHITE, 0.2)
		damage += 1
		cpu_particles_2d.texture = load("res://Tile Maps/particles/fire.png")
	elif _damageEffect == EffectType.WeaponEnchantmentType.ABSORBLIFE:
		print("player absorbs health")
		tween = create_tween()
		tween.tween_property(self, "modulate", Color.BLUE_VIOLET, 0.2)
		tween.tween_property(self, "modulate", Color.WHITE, 0.2)
		cpu_particles_2d.texture = load("res://Tile Maps/particles/absorb-life.png")
		player.GetHurt(-damage)
	elif _damageEffect == EffectType.WeaponEnchantmentType.ICE:
		# shade slows down
		print(name, " freezing")
		cpu_particles_2d.texture = load("res://Tile Maps/particles/ice.png")
		tween = create_tween()
		tween.tween_property(self, "modulate", Color.AQUA, 0.2)
		tween.tween_property(self, "modulate", Color.WHITE, 0.2)
		speed_multiplier = 0.25
		animation_player.speed_scale = 0.25

	health -= damage
	print(name ," health: ", health)
	
	# make the particles explode
	cpu_particles_2d.amount = 30 #50
	cpu_particles_2d.scale_amount_min = 0.2
	cpu_particles_2d.scale_amount_max = 1.0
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
		if tween and tween.is_running():
			tween.kill()
		tween = create_tween()
		tween.tween_property(self, "modulate:a", 0.0, 1.0) #fade out
		await tween.finished
		queue_free() # he died

func UpdateLimits(bounds : Array[Vector2]) -> void:
	if bounds == []:
		return # there are no bounds
	limit_left = int(bounds[0].x)
	limit_top = int(bounds[0].y)
	limit_right = int(bounds[1].x)
	limit_bottom = int(bounds[1].y)
	
func play_sound(stream: AudioStream) -> void:
	if stream == null:
		return
	audio.stream = stream
	audio.pitch_scale = randf_range (0.5, 1.5)
	audio.play()
