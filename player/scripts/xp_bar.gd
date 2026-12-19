class_name XPBar extends ProgressBar

@onready var level_label: Label = $LevelLabel


# Called when the node enters the scene tree for the first time.
func _ready():
	PlayerProgress.level_up.connect(update_level)
	PlayerProgress.xp_update.connect(update_xp)
	
func update_level(level : int) -> void:
	level_label.text = "Level " + str(level)

func update_xp(display_pct) -> void:
	value = display_pct
