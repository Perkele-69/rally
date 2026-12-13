extends Node3D

var sentensivity : float = 0.005
var enabled : bool = true

func onoff() -> void:
	if enabled:
		enabled = false
	else:
		enabled = true

func _input(event: InputEvent) -> void:
	if enabled:
		if event is InputEventMouseMotion:
			rotation.y -= event.relative.x * sentensivity
			rotation.x -= event.relative.y * sentensivity
		
		rotation.x = clampf(rotation.x, deg_to_rad(-80), deg_to_rad(80))
