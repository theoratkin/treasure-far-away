extends Control


onready var game = get_node("/root/root")


var last_selected

func _ready():
	if name == "main":
		last_selected = get_node("buttons/play")
	else:
		last_selected = get_node("buttons/continue")
	if visible:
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
	if button == "chapter":
		get_node("../chapters").focus()
		get_node("../chapters").visible = true
		visible = false
	if button == "continue":
		visible = false
		game.resume()
	if button == "skip":
		last_selected = get_node("buttons/continue")
	if button == "options":
		get_node("../options").focus()
		get_node("../options").visible = true
		visible = false
	if button == "credits":
		get_node("../credits").focus()
		get_node("../credits").visible = true
		visible = false
	if button == "go_to_main":
		last_selected = get_node("buttons/continue")
		visible = false
		get_node("../main").visible = true
		get_node("../main").focus()
		get_node("../dialogue").visible = false
		game.reset()
	if button == "exit":
		get_tree().quit()
