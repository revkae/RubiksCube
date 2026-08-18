extends MeshInstance3D

enum Colors {RED, BLUE, ORANGE, GREEN, WHITE, YELLOW}

var dict = {
	Colors.ORANGE: "ff8000", 
	Colors.RED: "ff0028",
	Colors.BLUE: "1139ff",
	Colors.GREEN: "61ff00",
	Colors.WHITE: "eeffe3",
	Colors.YELLOW: "fff222"
}

@export var color: Colors;
@export var side: RubicSide.SIDE;

@export var connected_sides: Array[Node3D];

var tween: Tween;

func _ready() -> void:
	if not material_override:
		material_override = StandardMaterial3D.new();
	
	var mat = material_override as StandardMaterial3D;
	mat.albedo_color = Color(dict.get(color, "ffffff"))
	
func rotate_twins(axis, rotation):
	var tween = create_tween()
	var target_rad = deg_to_rad(rotation_deg)
	
	var initial_transforms = []
	for part in connected_sides:
		initial_transforms.append(part.global_transform)
	
	if axis == Rotations.AXIS.X:
		for part in connected_sides:
			var offset: Vector3 = part.global_position - global_position;
			var part_tween: Tween;
			part_tween.tween_property(
			offset, 
			"rotation", 
			Vector3(self.rotation.x + deg_to_rad(rotation), self.rotation.y, self.rotation.z), 
			0.3);
			
			part.global_position = global_position + offset;
	elif axis == Rotations.AXIS.Y:
		for part in connected_sides:
			var offset: Vector3 = part.global_position - global_position;
			var part_tween: Tween;
			part_tween.tween_property(
			offset, 
			"rotation", 
			Vector3(self.rotation.x, self.rotation.y + deg_to_rad(rotation, self.rotation.z), 
			0.3);
			
			part.global_position = global_position + offset;
	elif axis == Rotations.AXIS.Z:
		for part in connected_sides:
			var offset: Vector3 = part.global_position - global_position;
			var part_tween: Tween;
			part_tween.tween_property(
			offset, 
			"rotation", 
			Vector3(self.rotation.x, self.rotation.y, self.rotation.z + deg_to_rad(rotation)), 
			0.3);
			
			part.global_position = global_position + offset;
		
		

func rotate_part(rotation, axis, event: InputEvent):
	if tween and tween.is_running(): 
		return;
		
	if Input.is_physical_key_pressed(KEY_SHIFT):
		rotation *= -1;
	
	tween = create_tween();
	
	if axis == Rotations.AXIS.X:
		tween.tween_property(
		self, 
		"rotation", 
		Vector3(self.rotation.x + deg_to_rad(rotation), self.rotation.y, self.rotation.z), 
		0.3);
	elif axis == Rotations.AXIS.Y:
		tween.tween_property(
		self, 
		"rotation", 
		Vector3(self.rotation.x, self.rotation.y + deg_to_rad(rotation), self.rotation.z), 
		0.3);
	elif axis == Rotations.AXIS.Z:
		tween.tween_property(
		self, 
		"rotation", 
		Vector3(self.rotation.x, self.rotation.y, self.rotation.z + deg_to_rad(rotation)), 
		0.3);
