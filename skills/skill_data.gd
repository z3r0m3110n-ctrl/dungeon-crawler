# skill_data.gd
class_name SkillData extends Resource

enum SkillStatus {
	UNLOCKED,
	AVAILABLE,
	LOCKED
}

@export var id : String
@export var display_name : String # the display name
@export_multiline var description = ""
@export var status : SkillStatus = SkillStatus.LOCKED
@export var prerequisite : SkillData = null # assume need only one prerequisite skill
@export var value : float
