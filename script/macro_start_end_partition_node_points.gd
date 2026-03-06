class_name MacroStartToEndPartitionNodePoints extends Node

@export var start_point: MacroStartPartitionNode3D
@export var end_point:MacroEndPartitionNode3D


func get_distance_start_to_end()->float:
	return start_point.get_world_position().distance_to(end_point.get_world_position()) 

func get_direction_start_to_end(normalized: bool = true)->Vector3:
	var direction = end_point.get_world_position() - start_point.get_world_position()
	return direction.normalized() if normalized else direction

func get_start_position()->Vector3:
	return start_point.get_world_position()

func get_end_position()->Vector3:
	return end_point.get_world_position()
	
func get_distance_from_start_to_point(point:Vector3)->float:
	return start_point.get_world_position().distance_to(point)


	
