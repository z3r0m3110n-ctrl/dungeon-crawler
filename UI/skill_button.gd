class_name SkillButton extends Button

@export var skill: SkillData

# Called when the node enters the scene tree for the first time.
func _ready() -> void:	
	SetButtonStyle()

func SetButtonStyle() -> void:
	tooltip_text = "%s\n%s" % [skill.display_name, skill.description]
	
	# Status: Available
	var available_style = StyleBoxFlat.new()
	available_style.bg_color = Color("#0000")
	available_style.border_width_left = 4
	available_style.border_width_right = 4
	available_style.border_width_top = 4
	available_style.border_width_bottom = 4
	available_style.border_color = Color.WHITE
	# set hover style
	var available_hover_style = StyleBoxFlat.new()
	available_hover_style.bg_color = Color("#0000")
	available_hover_style.border_width_left = 4
	available_hover_style.border_width_right = 4
	available_hover_style.border_width_top = 4
	available_hover_style.border_width_bottom = 4
	available_hover_style.border_color = Color.SEA_GREEN
	
	# Status: Unlocked
	var unlocked_style = StyleBoxFlat.new()
	unlocked_style.bg_color = Color("#0000")
	unlocked_style.border_width_left = 4
	unlocked_style.border_width_right = 4
	unlocked_style.border_width_top = 4
	unlocked_style.border_width_bottom = 4
	unlocked_style.border_color = Color.GOLD
	
	# Status: Locked
	var locked_style = StyleBoxFlat.new()
	locked_style.bg_color = Color("#0000")
	locked_style.border_width_left = 4
	locked_style.border_width_right = 4
	locked_style.border_width_top = 4
	locked_style.border_width_bottom = 4
	locked_style.border_color = Color("#0000")

	# Apply styles
	if skill.status == SkillData.SkillStatus.AVAILABLE:
		add_theme_stylebox_override("normal", available_style)
		add_theme_stylebox_override("hover", available_hover_style)
		tooltip_text  += "\n(Available)"
	elif skill.status == SkillData.SkillStatus.UNLOCKED:
		add_theme_stylebox_override("normal", unlocked_style)
		add_theme_stylebox_override("hover", unlocked_style)
		tooltip_text  += "\n(Unlocked)"
	elif skill.status == SkillData.SkillStatus.LOCKED:
		add_theme_stylebox_override("normal", locked_style)
		add_theme_stylebox_override("hover", locked_style)
		disabled = true
	else:
		add_theme_stylebox_override("normal", locked_style)
		add_theme_stylebox_override("hover", locked_style)
		disabled = true

	 
