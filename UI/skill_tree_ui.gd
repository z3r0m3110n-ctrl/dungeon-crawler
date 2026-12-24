# skill_tree_ui.gd
class_name SkillTreeUI extends CanvasLayer
# Shows the skill tree and lets the player select their skills

@onready var close_button: Button = $SkillTreePanel/CloseButton
@onready var hud: CanvasLayer = $"../../HUD"
@onready var number: Label = $SkillTreePanel/Number



# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	process_mode = Node.PROCESS_MODE_ALWAYS 
	hide()
	close_button.pressed.connect(close)
	PlayerProgress.levels_pending_changed.connect(SetNumberMessage)


func close() -> void:
	hide()
	hud.show()
	get_tree().paused = false

func SetNumberMessage(num_levels : int) -> void:
	# set message
	number.text = "Choose " + str(num_levels) + " skills"
