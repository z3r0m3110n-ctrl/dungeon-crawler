# level_exit.gd
extends Area2D
# Using a collision shape to exit to the next scene


# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	body_entered.connect(_on_body_entered)


func _on_body_entered(body: Node2D) -> void:
	print("entered area")
	if body is Player:
		get_tree().current_scene.NextLevel()
