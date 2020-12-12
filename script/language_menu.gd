extends Control


func _ready():
	get_node("buttons/en").grab_focus()
	
func _process(_delta):
	if not visible:
		return
	if Input.is_action_just_pressed("ui_accept"):
		_handle_button(get_focus_owner())

func _handle_button(button):
	get_node("../options").set_language(button.name)
	visible = false
	get_node("../main").visible = true
	get_node("../main").focus()
