extends Camera2D


onready var player = get_node("/root/root/player")


# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(_delta):
	position.x = player.position.x
