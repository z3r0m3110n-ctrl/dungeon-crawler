# level_up_button.gd
extends Button

@onready var skill_tree_ui: CanvasLayer = $"../../../UI/SkillTreeUi"
@onready var hud: CanvasLayer = $"../.."




# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	visible = false
	disabled = true
	PlayerProgress.level_up.connect(NewLevelAvailable)
	
	# set button style
	var style = StyleBoxFlat.new()
	style.bg_color = Color("#51422b")
	style.corner_radius_top_left = 10
	style.corner_radius_top_right = 10
	style.corner_radius_bottom_left = 10
	style.corner_radius_bottom_right = 10
	style.border_width_left = 2
	style.border_width_right = 2
	style.border_width_top = 2
	style.border_width_bottom = 2
	style.border_color = Color("#c6a369")
	
	# set hover style
	var hover_style = StyleBoxFlat.new()
	hover_style.bg_color = Color("#51422b")
	hover_style.corner_radius_top_left = 10
	hover_style.corner_radius_top_right = 10
	hover_style.corner_radius_bottom_left = 10
	hover_style.corner_radius_bottom_right = 10
	hover_style.border_width_left = 2
	hover_style.border_width_right = 2
	hover_style.border_width_top = 2
	hover_style.border_width_bottom = 2
	hover_style.border_color = Color.WHITE

	# Apply styles
	add_theme_stylebox_override("normal", style)
	add_theme_stylebox_override("hover", hover_style)
	
	pressed.connect(OpenSkillTree)
	
func NewLevelAvailable(_new_level : int) -> void:
	# enable and show the level up button
	visible = true
	disabled = false

func OpenSkillTree() -> void:
	skill_tree_ui.show()
	hud.hide()
	get_tree().paused = true
