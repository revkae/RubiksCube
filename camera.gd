extends Node3D

var dragging = false
@export var sensitivity := 0.005
var last_mouse_position: Vector2
@onready var camera_3d: Camera3D = $Camera3D

# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	pass # Replace with function body.


# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta: float) -> void:
	if Input.is_action_pressed("W"):
		rotate_z(0.001)
	if Input.is_action_pressed("S"):
		rotate_z(-0.001)
	if Input.is_action_pressed("A"):
		rotate_z(-0.001)

func _input(event):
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
	

