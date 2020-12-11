extends Control


onready var game = get_node("/root/root")


var last_selected

func _ready():
	last_selected = get_node("buttons/play")
	focus()


func focus():
	last_selected.grab_focus()


func _process(_delta):
	if not visible:
		return
	if Input.is_action_just_pressed("ui_accept"):
		last_selected = get_focus_owner()
		_handle_button(last_selected.name)


func _handle_button(button):
	if button == "play":
		visible = false
		game.play()
	if button == "options":
		get_node("../options").focus()
		get_node("../options").visible = true
		visible = false
	if button == "credits":
		print("Credits!")
	if button == "exit":
		get_tree().quit()
