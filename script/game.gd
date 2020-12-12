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
var player_force_stop = false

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
	#player.set_active(true)
	get_node("preface").start_dialogue()
	_unpause()


func resume():
	_unpause()
	if not get_node("gui/dialogue").visible and not player_force_stop:
		player.can_move = true


func reset():
	_unpause()
	player.set_active(false)
	player_force_stop = false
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


func _on_dialogue_end(index):
	if index == 1:
		player.set_active(true)
	if index == 3:
		get_node("monastery/door").play("open")
		get_node("monastery/monks/guard1").play("point")
	if index == 4:
		player.can_move = false
		player_force_stop = true
		get_node("monastery/monks/guide1").connect("on_stop", self, "_on_monk_stop")
		get_node("monastery/monks/guide1").walk(860)
		get_node("monastery/monks/guide2").walk(860)


func _on_monk_stop():
	player.can_move = true
	player_force_stop = false
	get_node("monastery/monks/guide1").queue_free()
	get_node("monastery/monks/guide2").queue_free()


func _on_dialogue_choice(key):
	if key == "d1_b4_r1_g5":
		player.set_gender("f")
	if key == "d1_b4_r2_g6":
		player.set_gender("m")


func _on_dialogue_proceed(key):
	if key == "d4_b1_c3":
		get_node("monastery/monks/guide1").play("unhood")
		get_node("monastery/monks/guide2").play("unhood")
	if key == "d4_b1_c9":
		get_node("monastery/monks/guide1").play("point")
	if key == "d4_b1_c10":
		get_node("monastery/monks/guide1").play("idle")
	if key == "d5_b6_c1":
		get_node("treasury/monks/guide1").jump(true)
		get_node("treasury/monks/guide2").jump(true)
	if key == "d5_b6_c2":
		get_node("treasury/monks/guide1").jump(false)
		get_node("treasury/monks/guide2").jump(false)
