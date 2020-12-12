extends Node2D


const SPEED = 10


var _move


func _ready():
	_move = position


func _process(delta):
	position = position.move_toward(_move, SPEED * delta)


func takedown():
	_move.y = 0
