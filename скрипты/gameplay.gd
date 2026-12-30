extends Node2D


@export var possible_words: Array[String]


@export var card_scene: PackedScene
var cur_card: Card


@export_group("Local References")
@export var card_container: VBoxContainer
@export var back_butt: TextureButton
@export var cam_trans_anim: AnimationPlayer


func _ready() -> void:
	load_words()
	spawn_card()


func load_words():
	var word_path = "res://ассеты/words.txt"
	var word_txt = FileAccess.open(word_path, FileAccess.READ).get_as_text()
	for s in word_txt.split("\n"):
		possible_words.append(s)


func replace_card():
	card_container.remove_child(cur_card)
	spawn_card()


func spawn_card():
	cur_card = card_scene.instantiate((PackedScene.GEN_EDIT_STATE_DISABLED))
	cur_card.card_text.text = possible_words.pick_random()
	cur_card.replace_me.connect(replace_card)
	card_container.add_child(cur_card)


func _unhandled_input(e: InputEvent) -> void:
	if e is InputEventScreenTouch and e.is_pressed():
		if cur_card.mid_animation:
			return
		
		if not cur_card.revealed:
			cur_card.anim.play("card_turnOver")
		else:
			cur_card.anim.play("card_slideOut")


func _back_butt_press() -> void:
	cur_card.mid_animation = true
	cam_trans_anim.play("cam_transOut")
	

func trans_to_menu():
	get_tree().change_scene_to_file("res://сцены/меню.tscn")
