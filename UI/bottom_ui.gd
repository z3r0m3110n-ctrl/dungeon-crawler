class_name BottomUI extends Control

@onready var system_message: RichTextLabel = $SystemMessage

var tween : Tween

# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	Inventory.inventory_full.connect(InventoryFull)


func InventoryFull(item: ItemData) -> void:
	# Show the bottom UI with an inventory full message
	system_message.text = "Inventory full: cannot pick up %s" % item.CreateShortName()
	modulate.a = 1.0   # show the HUD
	show()
	
	if tween:
		tween.kill()
	tween = create_tween()
	tween.tween_interval(2.0) # show the bar over two seconds
	tween.tween_property(self, "modulate:a", 0.0, 1.0) #fad eout
	tween.tween_callback(hide)	
