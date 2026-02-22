class_name MacroLineBetweenPoints
extends MeshInstance3D

@export var point_a: Node3D
@export var point_b: Node3D

@export var radius: float = 0.05
@export var radial_segments: int = 12
@export var color: Color = Color.WHITE

var _cylinder := CylinderMesh.new()
var _material := StandardMaterial3D.new()


func _ready() -> void:
	# Configure the mesh once
	_cylinder.top_radius = radius
	_cylinder.bottom_radius = radius
	_cylinder.radial_segments = radial_segments
	mesh = _cylinder

	# Simple material
	_material.albedo_color = color
	material_override = _material


func _process(_delta: float) -> void:
	if not is_instance_valid(point_a) or not is_instance_valid(point_b):
		return

	var start = point_a.global_position if point_a!=null else Vector3.ZERO
	var end = point_b.global_position if point_b!=null else Vector3.ZERO
	_update_transform(start, end)


func _update_transform(a: Vector3, b: Vector3) -> void:
	var direction := b - a
	var midpoint := (a + b) * 0.5
	var length := direction.length()

	# Avoid NaNs when both points overlap
	if length < 0.0001:
		length = 0.0001
	_cylinder.height = length


	# Build a basis that points Y toward B
	var y_axis := direction.normalized()
	var x_axis := Vector3.UP.cross(y_axis)

	# Handle the rare case where the line is vertical
	if x_axis.length_squared() < 0.0001:
		x_axis = Vector3.RIGHT.cross(y_axis)

	x_axis = x_axis.normalized()
	var z_axis := x_axis.cross(y_axis).normalized()

	var basis := Basis(x_axis, y_axis, z_axis)

	global_transform = Transform3D(basis, midpoint)
