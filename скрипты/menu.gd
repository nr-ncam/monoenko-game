extends Node2D


@export_group("Local References")
@export var trans_anim: AnimationPlayer


var mid_transition: bool = false


func _input(e: InputEvent) -> void:
	if e is InputEventScreenTouch and e.is_pressed() and not mid_transition:
		mid_transition = true
		trans_anim.play("cam_trans")


func trans_to_gameplay():
	get_tree().change_scene_to_file("res://сцены/геймплей.tscn")
