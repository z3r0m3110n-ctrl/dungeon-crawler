# health_bar.gd
class_name HealthBar extends ProgressBar
# The player's health bar

@onready var player = get_node("../../Player")
@onready var bar_blood: CPUParticles2D = $BarBlood


# Called when the node enters the scene tree for the first time.
func _ready():
	player.HealthChanged.connect(update)
	
	
func update(health_pct : int) -> void:
	var value_old = value
	value = health_pct #roundi((player.health*100) / player.max_health)
	print("health bar value: ",value)
	# show the dripping blood effect
	if value < value_old:
		bar_blood.one_shot = true
		bar_blood.amount = 10
		bar_blood.spread = 90
		bar_blood.scale_amount_min = 0.5
		bar_blood.scale_amount_max = 0.8
		bar_blood.lifetime = 0.5 # make this number bigger for a longer drip
		bar_blood.emitting = true
