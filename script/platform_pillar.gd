extends "res://script/platform.gd"

export var min_height = 1

export var max_height = 10

var initial_height
var height

var swap_directions = false

func bury():
	if height == min_height:
		return
	position.y += 8
	height -= 1


func elevate():
	if height == max_height:
		return
	position.y -= 8
	height += 1


func set_height(h):
	height = h
	position.y = _height_to_y(h)


func _ready():
	height = _y_to_height(position.y)
	initial_height = height


func _process(_delta):
	pass


func _y_to_height(y):
	return -y / 8


func _height_to_y(h):
	return -h * 8
