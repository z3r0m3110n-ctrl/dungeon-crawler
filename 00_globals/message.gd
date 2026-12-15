# message.gd
extends Node
# Pass and display messages to the player

signal message_bottomUI(text : String, duration : float)

func show_bottomUI(text : String, duration : float = 2.0) -> void:
	message_bottomUI.emit(text, duration)
