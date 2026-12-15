class_name State_Block extends State

var blocking : bool = false

@onready var walk : State = $"../Walk"
@onready var idle: State = $"../Idle"
@onready var die: State = $"../Die"
@onready var attack: State = $"../Attack"

@onready var animation_player: AnimationPlayer = $"../../AnimationPlayer"

@onready var cooldown_timer: Timer = $"../../CooldownTimer"







## What happens when the player enters this State?
func Enter() -> void:
	if player.can_block:
		print("can block")
		player.UpdateAnimation("block")
		await get_tree().create_timer(0.6).timeout
		player.can_block = false
		cooldown_timer.start()
		print("block cooldown timer started")
	else:
		print("block cooldown timer left: ", cooldown_timer.time_left)
		Message.show_bottomUI("Block unavailable! You time need to recover.",2.0)



## What happens when the player exits this State?
func Exit() -> void:
	pass
	

	
func Physics( _delta : float) -> State:
	return null 
	
## What happens with input events in this State?
func Process( _delta : float ) -> State:
	
	if player.health <= 0: 
		return die # can't attack, you're dead
	
	if not player.can_block:
		if player.direction == Vector2.ZERO:
			return idle
		else:
			return walk
	
	return null
	
func HandleInput( _event: InputEvent ) -> State:
	if _event.is_action_pressed("attack"):
		return attack
	return
