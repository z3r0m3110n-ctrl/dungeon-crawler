class_name State_Idle extends State

@onready var walk : State = $"../Walk"
@onready var attack: State = $"../Attack"
@onready var die: State = $"../Die"
@onready var block: State = $"../Block"
@onready var idle: State_Idle = $"."

## What happens when the player enters this State?
func Enter() -> void:
	player.UpdateAnimation("idle")

## What happens when the player exits this State?
func Exit() -> void:
	pass
	
	
func Physics( _delta : float) -> State:
	return null 
	
## What happens with input events in this State?
func Process( _delta : float ) -> State:
	if player.health <= 0:
		return die # the hero has been vanquished
	if player.direction != Vector2.ZERO:
		return walk 
	player.velocity = Vector2.ZERO
	return null
	
func HandleInput( _event: InputEvent ) -> State:
	if _event.is_action_pressed("attack"):
		return attack
	if _event.is_action_pressed("block"):
			return block
			
	return null
