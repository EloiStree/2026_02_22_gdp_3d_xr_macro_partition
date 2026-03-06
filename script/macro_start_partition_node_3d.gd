class_name MacroStartPartitionNode3D extends Node3D


@export_group("Position Debug")
@export var _world_position: Vector3
@export var _world_euler_rotation: Vector3
@export var _world_quaternion_rotation: Quaternion
@export var _world_direction: Vector3


func _process(delta):
	_world_position = get_world_position()
	_world_euler_rotation = get_world_euler_rotation()
	_world_quaternion_rotation = get_world_quaternion_rotation()
	_world_direction = get_world_direction()

func get_world_position()->Vector3:
	return global_transform.origin

func get_world_euler_rotation()->Vector3:
	return global_transform.basis.get_euler()

func get_world_quaternion_rotation()->Quaternion:
	return global_transform.basis.get_rotation_quaternion()

func get_world_direction()->Vector3:
	return -global_transform.basis.z.normalized()
