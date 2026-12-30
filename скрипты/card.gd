extends Control
class_name Card


signal replace_me


@export_group("Local References")
@export var card_text: RichTextLabel
@export var anim: AnimationPlayer


var revealed: bool = false
var mid_animation: bool = true


func _ready():
	revealed = false
	mid_animation = true
	anim.play("card_slideIn")


func _anim_finish(anim_name: StringName) -> void:
	match anim_name:
		"card_slideIn":
			pass
		"card_slideOut":
			replace_me.emit()
		"card_turnOver":
			revealed = true
	
	mid_animation = false


func _anim_start(anim_name: StringName) -> void:
	mid_animation = true
