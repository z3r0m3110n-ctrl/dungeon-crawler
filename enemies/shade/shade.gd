class_name Shade extends CharacterBody2D
# TODO: What belongs in a generic enemy script?
# In WANDERING the shade will walk around the map, and occasionally idle. In CHASING the shade 
# will, upon seeing the player, re-use the same walking speed for "danger", until it reaches the 
# player and starts the ATTACKING phase upon reaching them, and claw the player until the player 
# lies dead. It will then return to WANDERING.
enum ShadeState  {
	WANDERING, 
	CHASING,
	ATTACKING
} 

enum Facing {
	DOWN,
	UP,
	RIGHT,
	LEFT
}

var current_state : ShadeState = ShadeState.WANDERING
var current_facing : Facing = Facing.DOWN

var health : int = 5
var in_danger : bool = false

var direction : Vector2 = Vector2.ZERO
const SPEED_WALK : float = 75.0
const SPEED_IDLE : float = 0.0
const SPEED_CHASING : float = 200.0
var speed_multiplier : float = 1.0 # speed effect
var speed : float = 0.0
var thug_wannabe : int = 10 # time in the same direction 
var random_direction : int = 1
var animation_state : String = "idle"

var limit_left : int = 0
var limit_right : int = 0
var limit_top : int = 0
var limit_bottom : int = 0

var hit_damage : int = 5 # how much damage the sprite does when it hits the player

var burn_time : float = 0.0

var monster_sight = 400 #300 # This is how far the enemy will see the player.
var the_prey_is_in_sight : bool = false

var target_position = Vector2.ZERO # drawing debug line

var hiss_sound = preload("res://enemies/audio/hiss.wav")

var player : Node2D

@onready var animation_player: AnimationPlayer = $AnimationPlayer
@onready var cpu_particles_2d: CPUParticles2D = $CPUParticles2D
@onready var shade_sprite: Sprite2D = $Shade
@onready var audio: AudioStreamPlayer2D = $AudioStreamPlayer2D
@onready var attack_timer: Timer = $AttackTimer
@onready var hit_box: HitBox = $HitBox
@onready var tilemap: LevelTileMap = $"../../Environment/Grass"



func _ready() -> void:
	health = randi_range(7,10) # set random amount of health
	$HitBox.Damaged.connect(TakeDamage)
	animation_player.play("idle_down")
	
	# find the player
	player = get_tree().get_first_node_in_group("Player")
	
	# get the level map limits
	LevelManager.TileMapBoundsChanged.connect(UpdateLimits)
	
func TakeDamage(damage : int, _damageEffect : ItemData.WeaponEnchantmentType) -> void:
	var tween : Tween
	
	modulate = Color.WHITE
	cpu_particles_2d.color = Color.WHITE
	cpu_particles_2d.texture = load("res://Tile Maps/particles/blast-dark.png")
	print("damage effect: ",_damageEffect)
	if _damageEffect == ItemData.WeaponEnchantmentType.FIRE:
		print(name ," burning")
		tween = create_tween()
		tween.tween_property(self, "modulate", Color.ORANGE, 0.2)
		tween.tween_property(self, "modulate", Color.WHITE, 0.2)
		damage += 1
		cpu_particles_2d.texture = load("res://Tile Maps/particles/fire.png")
	elif _damageEffect == ItemData.WeaponEnchantmentType.ABSORBLIFE:
		print("player absorbs health")
		tween = create_tween()
		tween.tween_property(self, "modulate", Color.BLUE_VIOLET, 0.2)
		tween.tween_property(self, "modulate", Color.WHITE, 0.2)
		cpu_particles_2d.texture = load("res://Tile Maps/particles/absorb-life.png")
		player.GetHurt(-damage)
	elif _damageEffect == ItemData.WeaponEnchantmentType.ICE:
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


func update_direction():
	if current_state == ShadeState.WANDERING:
		wandering()
	elif current_state == ShadeState.CHASING:
		chasing()
	

func _physics_process(_delta):
	if player == null:
		current_state = ShadeState.WANDERING
	
	else:
		var distance_to_player = global_position.distance_to(player.get_node("Sprite2D").global_position)
		#print("Distance: ", distance_to_player))
	
		if current_state == ShadeState.WANDERING: 
			if distance_to_player < monster_sight: 
				current_state = ShadeState.CHASING
		elif current_state == ShadeState.CHASING:
				if distance_to_player > monster_sight + 100: # stop this guy from flipping around
					current_state = ShadeState.WANDERING
	
	if not in_danger:
		update_direction()
		move_and_slide()
		
		# Keep the shade on the grass tileset
		var margin = 50 # add a margin to the boundary
		global_position.x = clamp(global_position.x, limit_left + margin, limit_right - margin)
		global_position.y = clamp(global_position.y, limit_top + margin, limit_bottom - margin)
		
	#if player != null: # this is just for testing
		#target_position = to_local(player.get_node("Sprite2D").global_position)
		#queue_redraw()

	# TODO: Check if this is the best way to do this
	if get_slide_collision_count() > 0: 
		var collided_with = get_slide_collision(0)
		#print("collided_with: ", collided_with.get_collider().name) 
		if collided_with.get_collider().name == "Player": 
			
			attack() 
			
			# play a hissing sound if the player is there
			audio.stream = hiss_sound
			audio.pitch_scale = randf_range (0.5, 1.5)
			audio.play() 
			in_danger = true # beat the he
			# wait to see if safe
			await get_tree().create_timer(0.5).timeout
			in_danger = false
		else: # collided with an object 
			thug_wannabe = 0 # get a new random direction if wandering
				


func wandering(): 	
	#print("wandering")
	thug_wannabe -= 1
	if thug_wannabe <= 0: # get new direction
		thug_wannabe = randi_range (50, 320)
		random_direction = randi_range (1, 4)
		if randf() < 0.4: # sometimes walk, sometimes idle
			animation_state = "idle"
			speed = SPEED_IDLE
			if randf() < 0.2: # sometimes the shade will make an ugly hiss
				audio.stream = hiss_sound
				audio.pitch_scale = randf_range (0.5, 1.5)
				audio.play() 
		else:
			animation_state = "walk"
			speed = SPEED_WALK * speed_multiplier
	
	shade_sprite.flip_h = false	
	if random_direction == 1: # down
		current_facing = Facing.DOWN
		update_animation()

	elif random_direction == 2: # up
		current_facing = Facing.UP
		update_animation()

	elif random_direction == 3: # right
		current_facing = Facing.RIGHT
		update_animation()

	elif random_direction == 4: # left
		current_facing = Facing.LEFT
		update_animation()

	else:
		current_facing = Facing.DOWN
		velocity = speed * Vector2.DOWN #  down

func chasing():
	animation_state = "walk"
	speed = SPEED_CHASING * speed_multiplier
	
	direction = global_position.direction_to(player.get_node("Sprite2D").global_position)
	#print("direction: ", direction)
	
	if abs(direction.y) > abs(direction.x) * 1.1: # mostly moving up or down
		if direction.y < 0: 
			#print("chasing up")
			current_facing = Facing.UP
			update_animation()
		else: 
			#print("chasing down")
			current_facing = Facing.DOWN
			update_animation()

	if abs(direction.x) > abs(direction.y) * 1.1: # moving left or right
		if direction.x < 0: 
			#print("chasing left")
			current_facing = Facing.LEFT
			update_animation()

		else: 
			#print("chasing right")
			current_facing = Facing.RIGHT
			update_animation()
				
				
#func _draw():
	## Figure out what is going on with the movement
	## Leave this for now in case things mess up again
	## Circle at enemy
	#draw_circle(Vector2.ZERO, 5.0, Color.RED)
	## Draw line towards player
	#draw_line(
		#Vector2.ZERO,
		#target_position,
		#Color.GREEN,
		#2.0
	#)
	## Circle at player
	#draw_circle(
		#target_position,
		#5.0,
		#Color.GREEN
	#)
	
func attack ():
	speed = SPEED_IDLE
	animation_state = "idle"
	update_animation()
	
	#await get_tree().create_timer(1).timeout
	if player != null and attack_timer.is_stopped(): #don't attack the player if he's dead
		player.GetHurt(hit_damage)
		attack_timer.start()
		
		
func update_animation():
	shade_sprite.flip_h = false
	if current_facing == Facing.UP:
		animation_player.play(animation_state + "_up")
		velocity = speed * Vector2.UP
	elif current_facing == Facing.LEFT:
		animation_player.play(animation_state + "_side")
		velocity = speed * Vector2.LEFT
		shade_sprite.flip_h = true
	elif current_facing == Facing.RIGHT:
		velocity = speed * Vector2.RIGHT
		animation_player.play(animation_state + "_side")
	elif current_facing == Facing.DOWN:
		velocity = speed * Vector2.DOWN
		animation_player.play(animation_state + "_down")
	
func UpdateLimits(bounds : Array[Vector2]) -> void:
	if bounds == []:
		return # there are no bounds
	limit_left = int(bounds[0].x)
	limit_top = int(bounds[0].y)
	limit_right = int(bounds[1].x)
	limit_bottom = int(bounds[1].y)
