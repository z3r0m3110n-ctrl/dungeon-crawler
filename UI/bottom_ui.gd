# bottom_ui.gd
class_name BottomUI extends Control

@onready var system_message: RichTextLabel = $SystemMessage

var tween : Tween

# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	Message.message_bottomUI.connect(UIMessage)
	Inventory.inventory_full.connect(InventoryFull)


func InventoryFull(item: ItemData) -> void:
	# Show the bottom UI with an inventory full message
	UIMessage("Inventory full: cannot pick up %s" % item.CreateShortName(), 2.0)
	

func UIMessage(message : String, duration : float) -> void:
	# Show the bottom UI with an inventory full message
	system_message.text = message
	modulate.a = 1.0   # show the HUD
	show()
	
	if tween:
		tween.kill()
	tween = create_tween()
	tween.tween_interval(duration) # show the bar over duration seconds
	tween.tween_property(self, "modulate:a", 0.0, 1.0) #fade out
	tween.tween_callback(hide)	
