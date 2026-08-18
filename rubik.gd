extends Node3D

var tween: Tween;

func add_shortcut(button: Button, key: Key):
	var key_event = InputEventKey.new();
	key_event.keycode = key;
	var shortcut = Shortcut.new();
	shortcut.events = [key_event];
	button.shortcut = shortcut;
	
func add_shortcut_shift(button: Button, key: Key):
	var key_event = InputEventKey.new();
	key_event.keycode = key;
	key_event.shift_pressed = true;
	var shortcut = Shortcut.new();
	shortcut.events = [key_event];
	button.shortcut = shortcut;	

func _ready() -> void:
	add_shortcut($"../Control/VBoxContainer/HBoxContainer/U", KEY_U);
	add_shortcut_shift($"../Control/VBoxContainer/HBoxContainer/Shift + U", KEY_U);
	add_shortcut($"../Control/VBoxContainer/HBoxContainer2/D", KEY_D);
	add_shortcut_shift($"../Control/VBoxContainer/HBoxContainer2/D2", KEY_D)
	add_shortcut($"../Control/VBoxContainer/HBoxContainer3/R", KEY_R);
	add_shortcut_shift($"../Control/VBoxContainer/HBoxContainer3/R2", KEY_R)
	add_shortcut($"../Control/VBoxContainer/HBoxContainer4/L", KEY_L);
	add_shortcut_shift($"../Control/VBoxContainer/HBoxContainer4/L2", KEY_L)
	add_shortcut($"../Control/VBoxContainer/HBoxContainer5/F", KEY_F);
	add_shortcut_shift($"../Control/VBoxContainer/HBoxContainer5/F2", KEY_F)
	add_shortcut($"../Control/VBoxContainer/HBoxContainer6/B", KEY_B);
	add_shortcut_shift($"../Control/VBoxContainer/HBoxContainer6/B2", KEY_B)

func _input(event):
	if event.is_action_pressed("U"):
		$Top.rotate_part(-90, Rotations.AXIS.Y, event)
	if event.is_action_pressed("D"):
		$Bottom.rotate_part(90, Rotations.AXIS.Y, event)
	if event.is_action_pressed("R"):
		$Right.rotate_part(-90, Rotations.AXIS.X, event)
	if event.is_action_pressed("L"):
		$Left.rotate_part(90, Rotations.AXIS.X, event)
	if event.is_action_pressed("F"):
		$Back.rotate_part(-90, Rotations.AXIS.Z, event)
	if event.is_action_pressed("B"):
		$Forward.rotate_part(90, Rotations.AXIS.Z, event)
