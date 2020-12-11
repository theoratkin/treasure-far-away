extends Control

onready var game = get_node("/root/root")

onready var play_button = get_node("buttons/play")
onready var options_button = get_node("buttons/options")
onready var credits_button = get_node("buttons/credits")
onready var exit_button = get_node("buttons/exit")

var focused

func _ready():
	focused = play_button
	focused.grab_focus()

func _process(_delta):
	if not visible:
		return
	if Input.is_action_just_pressed("ui_accept"):
		_handle_button(get_focus_owner().name)

func _handle_button(button):
	if button == "play":
		visible = false
		game.play()
	if button == "options":
		print("Options!")
	if button == "credits":
		print("Credits!")
	if button == "exit":
		get_tree().quit()
