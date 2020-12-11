extends Camera2D


signal on_fade_finish


onready var player = get_node("/root/root/player")

onready var _fade = get_node("fade")


var _fade_name


func _process(_delta):
	position.x = player.position.x


func fade(name):
	_fade.play("fadein")
	_fade_name = name


func _on_fade_animation_finished(anim_name):
	if not anim_name == "fadein":
		return
	emit_signal("on_fade_finish", _fade_name)
	_fade.play("fadeout")
