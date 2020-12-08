extends Node2D


var playerInside = false
var playerJumpedOnPlatform = false

onready var player = get_node("/root/root/player")


func on_platform_jump():
	pass


func _ready():
	player.connect("on_jump", self, "_on_player_jump")


func _on_player_jump():
	playerJumpedOnPlatform = false
	if playerInside:
		playerJumpedOnPlatform = true


func _on_Area2D_body_entered(body):
	var groups = body.get_groups()
	if "player" in groups:
		playerInside = true
		if playerJumpedOnPlatform:
			on_platform_jump()
			playerJumpedOnPlatform = false


func _on_Area2D_body_exited(body):
	var groups = body.get_groups()
	if "player" in groups:
		playerInside = false
