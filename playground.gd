class_name Playground extends Node2D

@onready var game_over_screen: Node2D = $UI/GameOver
@onready var player: Player = $Player
@onready var hud: CanvasLayer = $HUD
@onready var world_items: Node2D = $WorldItems


# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	game_over_screen.hide()
	hud.show()
	# Set the player starting position
	#player.global_position = Vector2(randi_range(0,700),randi_range(000,500))#Vector2(500, 300)
	player.HealthChanged.connect(GameOver)
	Inventory.item_dropped.connect(DropItem)
	

func GameOver(_health_pct : int) -> void:
	if player.state_machine.current_state.name == "Die": # an inglorious defeat
		print("game over")
		await get_tree().create_timer(2).timeout # pause before showing game over screen
		game_over_screen.show()
		hud.hide()
		get_tree().paused = true
		
# Puts a dropped item back into the environment
func DropItem(item: ItemData, _quantity: int) -> void:
	print("trying to drop ", item.display_name, " back into the world!")
	#print("scene path: ", item.scene)

	if item.scene:
		var object_scene = load(item.scene) as PackedScene
		#if object_scene == null:
			#return
		
		var object = object_scene.instantiate()
	
		# Drop it close to the player
		var drop_distance = 100 #20
		var margin = 75 # add a margin to the boundary
		
		object.global_position = player.global_position + Vector2(drop_distance, 0)
		# drop it depending on where the player is standing
		object.global_position = player.global_position + drop_distance * player.cardinal_direction
		
		# Check that it isn't being dropped out of bounds
		object.global_position.x = clamp(object.global_position.x, player.limit_left + margin, player.limit_right - margin)
		object.global_position.y = clamp(object.global_position.y, player.limit_top + margin, player.limit_bottom - margin)
		#print(object.global_position)
		world_items.add_child(object)
