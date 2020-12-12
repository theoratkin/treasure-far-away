extends "res://script/platform_pillar.gd"

onready var _initial_y = position.y

func takedown():
	move.y = -8

func buildup():
	move.y = _initial_y

func _enable_depending_on_player_level():
	pass
