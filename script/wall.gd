extends "res://script/platform_pillar.gd"

onready var _initial_y = position.y

func takedown():
	move.y = -8
	_sound.play()

func buildup():
	move.y = _initial_y
	_sound.play()

func _enable_depending_on_player_level():
	pass
