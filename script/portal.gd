extends Area2D

export(String) var level

onready var _root = get_node("/root/root")

func _ready():
	var err = connect("body_entered", self, "_body_entered")
	if err:
		print("Couldn't to connect body_entered signal!")
	_root.camera.limit_right = get_global_transform().origin.x - 18

func _body_entered(body):
	if "player" in body.get_groups():
		_root.load_scene(level)
