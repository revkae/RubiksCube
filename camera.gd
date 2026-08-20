extends Node3D

var dragging = false
@export var sensitivity := 0.005
var last_mouse_position: Vector2
@onready var camera_3d: Camera3D = $Camera3D

func _input(event):
	if event is InputEventMouseButton and event.button_index == MOUSE_BUTTON_LEFT:
		if event.is_pressed():
			dragging = true
			last_mouse_position = event.position
		else:
			dragging = false
		
	
	if event is InputEventMouseButton and event.is_pressed():
		if event.button_index == MOUSE_BUTTON_WHEEL_DOWN:
			print("Down")
			camera_3d.position = camera_3d.position.move_toward(Vector3.BACK, -0.5)
		if event.button_index == MOUSE_BUTTON_WHEEL_UP:
			print("Up")
			camera_3d.position = camera_3d.position.move_toward(Vector3.FORWARD, 0.5)
	if event is InputEventMouseMotion and dragging:
		var delta: Vector2 = event.position - last_mouse_position
		rotation.y -= delta.x * sensitivity
		rotation.x -= delta.y * sensitivity
		rotation.x = clamp(rotation.x, -PI / 2, PI / 2)
		last_mouse_position = event.position
