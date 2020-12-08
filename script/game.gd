extends Node2D

onready var _player = get_node("/root/root/player")
onready var _camera = get_node("/root/root/camera")

var current_scene = null

func _ready():
	load_scene("old_man_dialogue1")

func load_scene(scene_name):
	var scene = load("res://scene/" + scene_name + ".tscn").instance()
	add_child(scene)
	if current_scene:
		remove_child(current_scene)
	current_scene = scene
	_player.position.x = _player.startx
	_camera.position.x = _player.position.x
	_camera.force_update_scroll()
	_camera.reset_smoothing()
