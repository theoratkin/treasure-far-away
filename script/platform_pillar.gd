extends "res://script/platform.gd"

export var min_height = 1

export var max_height = 10

var movement_speed = 10

var initial_height
var height

var swap_directions = false

var move

func bury():
	if height == min_height:
		return
	move.y += 8
	height -= 1


func elevate():
	if height == max_height:
		return
	move.y -= 8
	height += 1


func set_height(h):
	height = h
	move.y = _height_to_y(h)


func _ready():
	height = _y_to_height(position.y)
	initial_height = height
	move = position
	connect("on_platform_exit", self, "_on_platform_exit")


func _process(delta):
	position = position.move_toward(move, movement_speed * delta)
	if playerInside:
		player.snap = position != move


func _on_platform_exit():
	player.snap = false


func _on_player_jump():
	player.snap = false
	._on_player_jump()


func _y_to_height(y):
	return -y / 8


func _height_to_y(h):
	return -h * 8
