extends Node2D


export(String,
	"old_man_dialogue1",
	"puzzle1",
	"puzzle2",
	"puzzle3",
	"monastery") \
var first_scene

onready var player = get_node("/root/root/player")
onready var camera = get_node("/root/root/camera")

var current_scene = null


func _ready():
	randomize()
	load_scene(first_scene)


func play():
	player.set_active(true)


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
