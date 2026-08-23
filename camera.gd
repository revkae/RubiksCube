extends Camera3D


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
	
