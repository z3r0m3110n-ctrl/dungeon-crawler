# level_up_button.gd
extends Button

@onready var skill_tree_ui: CanvasLayer = $"../../../UI/SkillTreeUi"
@onready var hud: CanvasLayer = $"../.."
@onready var audio: AudioStreamPlayer2D = $"../../AudioStreamPlayer2D"

var lusound = preload("res://UI/audio/level_up.wav")


# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	visible = false
	disabled = true
	PlayerProgress.levels_pending_changed.connect(NewLevelAvailable)
	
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
	add_theme_stylebox_override("pressed", hover_style)
	
	pressed.connect(OpenSkillTree)
	
func NewLevelAvailable(num_levels : int) -> void:
	# enable and show the level up button
	if num_levels >= 1:
		visible = true
		disabled = false
		text = "Level Up"
		
		audio.stream = lusound
		audio.play()
		
		if PlayerProgress.level == 1:
			# Show bottom message for the first time
			Message.show_bottomUI("You levelled up! Click the button in the top right corner to claim a new skill",3.5)
		
		if num_levels > 1: # more than one level to claim
			text += " +" + str(num_levels)
	else:
		visible = false
		disabled = true
	

func OpenSkillTree() -> void:
	skill_tree_ui.show()
	hud.hide()
	get_tree().paused = true
