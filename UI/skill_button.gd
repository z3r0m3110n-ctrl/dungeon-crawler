class_name SkillButton extends Button

@export var skill: SkillData
var power_sound = preload("res://props/audio/heart_collect.wav")

@onready var player: Player = $"../../../../Player"
@onready var skill_tree_ui: SkillTreeUI = $"../.."
@onready var audio: AudioStreamPlayer2D = $"../../AudioStreamPlayer2D"

# Called when the node enters the scene tree for the first time.
func _ready() -> void:	
	SetButtonStyle()
	pressed.connect(AddSkill)

func SetButtonStyle() -> void:
	tooltip_text = "%s\n%s" % [skill.display_name, skill.description]
	#print("SET BUTTON STYLE: ", skill.display_name, ", status: ", skill.status, ", disabled: ", disabled)
	
	# Status: Available
	var available_style = StyleBoxFlat.new()
	available_style.bg_color = Color("#0000")
	available_style.border_width_left = 4
	available_style.border_width_right = 4
	available_style.border_width_top = 4
	available_style.border_width_bottom = 4
	available_style.border_color = Color.SEA_GREEN
	# set hover style
	var available_hover_style = StyleBoxFlat.new()
	available_hover_style.bg_color = Color("#0000")
	available_hover_style.border_width_left = 4
	available_hover_style.border_width_right = 4
	available_hover_style.border_width_top = 4
	available_hover_style.border_width_bottom = 4
	available_hover_style.border_color = Color.WHITE
	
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
		disabled = false
	elif skill.status == SkillData.SkillStatus.UNLOCKED:
		add_theme_stylebox_override("normal", unlocked_style)
		add_theme_stylebox_override("hover", unlocked_style)
		tooltip_text  += "\n(Unlocked)"
		disabled = false
	elif skill.status == SkillData.SkillStatus.LOCKED:
		add_theme_stylebox_override("normal", locked_style)
		add_theme_stylebox_override("hover", locked_style)
		disabled = true
	else:
		add_theme_stylebox_override("normal", locked_style)
		add_theme_stylebox_override("hover", locked_style)
		disabled = true
	
	
# Skill Functions
func HasSkill(s : SkillData) -> bool:
	# Return true if skill is unlocked
	return s.status == SkillData.SkillStatus.UNLOCKED

func PrerequisiteCheck() ->bool:
	# Return true if the required prerequisite is met
	if skill.prerequisite == null or HasSkill(skill.prerequisite):
		return true
	else:
		return false
		
func AddSkill() -> void:
	if skill.status == SkillData.SkillStatus.UNLOCKED:
		# Let the player know they don't have enough skill points
		var dialog = AcceptDialog.new()
		dialog.title = "Already unlocked"
		dialog.dialog_text = "You own the " + skill.display_name + " skill"
		add_child(dialog)
		dialog.popup_centered()
		return
		
	if PlayerProgress.levels_pending < 1:
		# Let the player know they don't have enough skill points
		var dialog = AcceptDialog.new()
		dialog.title = "Not enough points"
		dialog.dialog_text = "You need to level up before you can select another skill"

		add_child(dialog)
		dialog.popup_centered()
		return
		
	if skill.status == SkillData.SkillStatus.AVAILABLE and PrerequisiteCheck() and PlayerProgress.levels_pending >= 1:
		# TODO: Message box verify - maybe?
		
		# add the skill
		call(skill.id)
		skill.status = SkillData.SkillStatus.UNLOCKED
		PlayerProgress.owned_skills.append(skill.id)
		PlayerProgress.level_claimed()
		skill_tree_ui.refresh()
		
		# play sound
		audio.stream = power_sound
		audio.play() 
		#await audio.finished
		#queue_free()
	#print("ADD SKILL skill: ", skill.display_name, ", status: ", skill.status, ", disabled: ", disabled)
	
		
func UpdateStatus() -> void:
	if PlayerProgress.level == 1:
		skill.status = SkillData.SkillStatus.LOCKED
	
	if skill.status == SkillData.SkillStatus.LOCKED and PrerequisiteCheck():
		skill.status = SkillData.SkillStatus.AVAILABLE
		disabled = false
	#print("UPDATE STATUS skill: ", skill.display_name, ", status: ", skill.status, ", disabled: ", disabled)
	

func RendSkill() -> void:
	print("Rend skill unlocked")
	# Increase damage
	player.SetWeaponBonusDamage(int(skill.value))
	
func CleaveSkill() -> void:
	print("Cleave skill unlocked")
	# Increase the hurt box area
	player.SetHurtBoxArea(skill.value)
	
func reset() -> void:
	skill.status = SkillData.SkillStatus.LOCKED

	 
