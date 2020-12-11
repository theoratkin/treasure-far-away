extends Node2D


signal on_unpause


export(String,
	"intro",
	"puzzle1",
	"puzzle2",
	"puzzle3",
	"monastery") \
var first_scene

onready var player = get_node("/root/root/player")
onready var camera = get_node("/root/root/camera")

var current_scene = null

onready var _main_menu = get_node("gui/main")
onready var _pause_menu = get_node("gui/pause")
onready var _options_menu = get_node("gui/options")

var paused = false

func _ready():
	randomize()
	load_scene(first_scene)


func _a_menu_is_open():
	return get_node("gui/main").visible or \
		get_node("gui/pause").visible or \
		get_node("gui/options").visible or \
		get_node("gui/credits").visible


func _process(_delta):
	if Input.is_action_just_pressed("ui_cancel"):
		if not _a_menu_is_open():
			_pause()
		elif paused:
			if _options_menu.visible:
				_options_menu.back()
			else:
				_pause_menu.visible = false
				resume()


func _pause():
	_pause_menu.visible = true
	_pause_menu.focus()
	player.can_move = false
	paused = true


func _unpause():
	paused = false
	emit_signal("on_unpause")


func play():
	player.set_active(true)
	_unpause()


func resume():
	_unpause()
	if not get_node("gui/dialogue").visible:
		player.can_move = true


func reset():
	_unpause()
	player.set_active(false)
	load_scene(first_scene)


func load_scene(scene_name):
	player.position.x = player.startx
	camera.position.x = player.position.x
	camera.force_update_scroll()
	camera.reset_smoothing()
	var scene = load("res://scene/" + scene_name + ".tscn").instance()
	add_child(scene)
	if current_scene:
		current_scene.queue_free()
	current_scene = scene
