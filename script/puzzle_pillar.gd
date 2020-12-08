extends Node2D

var pillars = []
var pillar_reset

func _ready():
	for child in get_children():
		if "platform" in child.get_groups():
			if child.name != "reset":
				pillars.append(child)
				child.connect("on_platform_jump", self, "_on_platform_jump")
			else:
				pillar_reset = child
				pillar_reset.max_height = 2
				child.connect("on_platform_land", self, "reset")

func reset(_platform):
	pillar_reset.bury()
	for pillar in pillars:
		pillar.set_height(pillar.initial_height)

func _on_platform_jump(platform):
	if platform.height == 1:
		return
	pillar_reset.elevate()
	platform.bury()
	for pillar in pillars:
		if pillar != platform:
			pillar.elevate()
