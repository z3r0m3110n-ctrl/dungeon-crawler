# skill_tree_ui.gd
class_name SkillTreeUI extends CanvasLayer
# Shows the skill tree and lets the player select their skills


@onready var close_button: Button = $SkillTreePanel/CloseButton
@onready var hud: CanvasLayer = $"../../HUD"
@onready var number: Label = $SkillTreePanel/Number
@onready var panel: Panel = $SkillTreePanel



# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	process_mode = Node.PROCESS_MODE_ALWAYS
	refresh()
	hide()
	close_button.pressed.connect(close)
	PlayerProgress.levels_pending_changed.connect(SetNumberMessage)


func close() -> void:
	hide()
	hud.show()
	get_tree().paused = false	
			

func SetNumberMessage(num_levels : int) -> void:
	# set message
	if num_levels <= 0:
		number.text = "No skill points to spend"
	elif num_levels == 1:
		number.text = "Choose " + str(num_levels) + " skill"
	else:
		number.text = "Choose " + str(num_levels) + " skills"

func refresh() -> void:
	# refresh all of the buttons
	for child in panel.get_children():
		if child is SkillButton:
			child.UpdateStatus()
			child.SetButtonStyle()
	SetNumberMessage(PlayerProgress.levels_pending)
