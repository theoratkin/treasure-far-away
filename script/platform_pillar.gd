extends "res://script/platform.gd"


var max_height = 8

var initial_height
var height


func bury():
	if height == 1:
		return
	position.y += 8
	player.position.y += 8
	height -= 1


func elevate():
	if height == max_height:
		return
	position.y -= 8
	height += 1


func set_height(height):
	self.height = height
	position.y = _height_to_y(height)


func _ready():
	height = _y_to_height(position.y)
	initial_height = height


func _process(delta):
	pass


func _y_to_height(y):
	return (128 - y) / 8 - 3


func _height_to_y(height):
	return -((height + 3) * 8 - 128)
