# orc.gd
class_name Orc extends EnemyBase


enum OrcState  {
	IDLE, 
	CHASING,
	ATTACKING,
	DEATH
} 

enum Facing {
	UP,
	UP_RIGHT,
	RIGHT,
	DOWN_RIGHT,
	DOWN,
	DOWN_LEFT,
	LEFT,
	UP_LEFT
}

var current_state : OrcState = OrcState.IDLE
var current_facing : Facing = Facing.DOWN

var in_danger : bool = false

var direction : Vector2 = Vector2.ZERO
const SPEED_IDLE : float = 0.0
const SPEED_CHASING : float = 250.0

var speed : float = 0.0
var animation_state : String = "idle"

var monster_sight = 500 # This is how far the enemy will see the player.
var the_prey_is_in_sight : bool = false

var sound_cooldown : int = 200
var sound_timer : int = 0

@onready var orc_sprite: Sprite2D = $Orc
@onready var attack_timer: Timer = $AttackTimer

func update_direction():
	if current_state == OrcState.IDLE:
		idling()
	elif current_state == OrcState.CHASING:
		chasing()
	
func _physics_process(_delta):
	if player == null:
		current_state = OrcState.IDLE
	
	else:
		var distance_to_player = global_position.distance_to(player.get_node("Sprite2D").global_position)
		#print("Distance: ", distance_to_player)
		
		if died:
			current_state = OrcState.DEATH
			return
		
		
		if current_state == OrcState.IDLE: 
			if distance_to_player < monster_sight: 
				current_state = OrcState.CHASING
		elif current_state == OrcState.CHASING:
				if distance_to_player > monster_sight + 100: 
					current_state = OrcState.IDLE
		elif current_state == OrcState.ATTACKING:
			if distance_to_player > 100: 
					current_state = OrcState.CHASING

	update_direction()
	move_and_slide()
		
	# Keep the orc on the grass tileset
	var margin = 70 # add a margin to the boundary
	global_position.x = clamp(global_position.x, limit_left + margin, limit_right - margin)
	global_position.y = clamp(global_position.y, limit_top + margin, limit_bottom - margin)


	if get_slide_collision_count() > 0: 
		var collided_with = get_slide_collision(0)
		#print("collided_with: ", collided_with.get_collider().name) 
		if collided_with.get_collider().name == "Player": 
			attack() 
			PlaySound(data.attack_sound)
		else: # collided with an object 
			# TODO: add some kind of unstuck logic
			current_state = OrcState.IDLE

	
func idling():
	animation_state = "idle"
	speed = SPEED_IDLE
	sound_timer -= 1
	if sound_timer <= 0:
		if randf() < 0.2: # sometimes make sound
			PlaySound(data.default_sound)
			sound_timer = sound_cooldown

func chasing():
	animation_state = "walk"
	speed = SPEED_CHASING * speed_multiplier
	
	direction = global_position.direction_to(player.get_node("Sprite2D").global_position)
	#print("direction: ", direction)
	var facing_step : float = 360.0/8 #360 degrees divided by 8 animations gives 45 degrees
	var facing_margin : float = 8.0 # use this value to keep from flipping back and forth
	if direction.length_squared() < 0.0001:
		return
		
	var angle = fposmod(rad_to_deg(Vector2.UP.angle_to(direction)), 360.0)
	#var angle = rad_to_deg(direction.angle()) #direction.angle()
	#print("angle: ", angle)
	
	var center : float = current_facing * facing_step
	var off := absf(fposmod(angle - center + 180.0, 360.0) - 180.0)

	# Check if within the flip margin
	if off < facing_step * 0.5 + facing_margin:
		return
	
	# make the angle match one of the 8 directions
	var new_facing: int = int(round(angle / facing_step)) % 8
	if new_facing < 0: new_facing += 8 #keep it within the enum
	#print("new_facing: ", new_facing)
	if new_facing != current_facing:
		current_facing = new_facing as Facing
		update_animation()

	
func attack ():
	speed = SPEED_IDLE
	animation_state = "attack"
	update_animation()
	
	if player != null and !died and attack_timer.is_stopped(): #don't attack the player if he's dead or you're dead
		player.GetHurt(data.hit_damage, data.inflicts, self)
		attack_timer.start()
		
		
func update_animation():
	if current_facing == Facing.UP:
		animation_player.play(animation_state + "_up")
		velocity = speed * Vector2.UP
	elif current_facing == Facing.UP_RIGHT:
		animation_player.play(animation_state + "_up_right")
		velocity = speed * Vector2(1, -1).normalized() # normalized to length 1 to keep same diagonal speed as straight line
	elif current_facing == Facing.RIGHT:
		velocity = speed * Vector2.RIGHT
		animation_player.play(animation_state + "_right")
	elif current_facing == Facing.DOWN_RIGHT:
		animation_player.play(animation_state + "_down_right")
		velocity = speed * Vector2(1, 1).normalized()
	elif current_facing == Facing.DOWN:
		velocity = speed * Vector2.DOWN
		animation_player.play(animation_state + "_down")
	elif current_facing == Facing.DOWN_LEFT:
		animation_player.play(animation_state + "_down_left")
		velocity = speed * Vector2(-1, 1).normalized()		
	elif current_facing == Facing.LEFT:
		animation_player.play(animation_state + "_left")
		velocity = speed * Vector2.LEFT
	elif current_facing == Facing.UP_LEFT:
		animation_player.play(animation_state + "_up_left")
		velocity = speed * Vector2(-1, -1).normalized()		

func DeathAnim() -> void:
	# Custom death animation for the orc
	#print("Orc death animation")
	speed = SPEED_IDLE
	animation_state = "death"
	update_animation()
	await animation_player.animation_finished
