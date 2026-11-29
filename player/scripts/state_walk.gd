class_name State_Walk extends State

@export var move_speed: float = 400.0

@onready var idle : State = $"../Idle"
@onready var attack: State = $"../Attack"
@onready var die: State = $"../Die"
@onready var block: State = $"../Block"

## What happens when the player enters this State?
func Enter() -> void:
	player.UpdateAnimation("walk")

	
func Physics( _delta : float) -> State:
	return null 
	
## What happens with input events in this State?
func Process( _delta : float ) -> State:
	if player.health <= 0:
		return die # the hero has been vanquished
		
	if player.direction == Vector2.ZERO: 
		return idle
	
	player.velocity = player.direction * move_speed
	
	if player.SetDirection():
		player.UpdateAnimation("walk")
	return null
	
func HandleInput( _event: InputEvent ) -> State:
	if _event.is_action_pressed("attack"):
		return attack
	if _event.is_action_pressed("block"):
		return block
	return null
	
	## What happens when the player exits this State?
func Exit() -> void:
	pass
