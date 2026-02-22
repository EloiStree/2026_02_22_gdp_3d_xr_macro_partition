

class_name MacroPartitionTimedStartEndWithChildrens
extends Node3D

## Where the partition Start and end
@export var start_to_end: MacroStartToEndPartitionNodePoints

## From start to end how many time should the macro last.
@export var time_in_milliseconds_for_partition:int=3000

## Where the childrens are store ? 
@export var parent_of_childrens_to_overwatch:Array[Node3D]


@export var refresh_list_of_macro_keys_in_childrens_on_ready: bool = true
@export var list_of_macro_keys_in_childrens:Array[MacroAbstractKeyNode3D] = []



func _ready():
	if refresh_list_of_macro_keys_in_childrens_on_ready:
		refresh_list_of_macro_keys_in_childrens()
	generate_text_macro()

func get_distance_start_to_end()->float:
	return start_to_end.get_distance_start_to_end()

func get_direction_start_to_end(normalized: bool = true)->Vector3:
	return start_to_end.get_direction_start_to_end(normalized)

func get_start_position()->Vector3:
	return start_to_end.get_start_position()

func get_end_position()->Vector3:
	return start_to_end.get_end_position()

func get_time_in_milliseconds_for_partition()->int:
	return time_in_milliseconds_for_partition

func refresh_list_of_macro_keys_in_childrens():
	list_of_macro_keys_in_childrens = get_all_macro_abstract_keys()

func get_all_macro_abstract_keys()->Array[MacroAbstractKeyNode3D]:
	var macro_keys: Array[MacroAbstractKeyNode3D] = []
	for parent in parent_of_childrens_to_overwatch:
		_collect_macro_keys_recursive(parent, macro_keys)
		
	# Remove double
	var unique_macro_keys: Array[MacroAbstractKeyNode3D] = []
	for key in macro_keys:
		if key not in unique_macro_keys:
			unique_macro_keys.append(key)
	return unique_macro_keys

func _collect_macro_keys_recursive(node: Node, macro_keys: Array[MacroAbstractKeyNode3D]) -> void:
	if node is MacroAbstractKeyNode3D:
		macro_keys.append(node)
	for child in node.get_children():
		_collect_macro_keys_recursive(child, macro_keys)
	



var press_char: String = "+"
var release_char: String = "-"
var press_release_char: String = "="
var for_relative_time_of_char: String = "_"
var at_abstract_time_of_char: String = "|"

var milliseconds_between_press_release :int=70
 
func get_macro_time_in_milliseconds_for_key(macro_key: MacroAbstractKeyNode3D)->int:
	var time_for_key: int = 0
	var distance_between_start_and_key: float = start_to_end.get_distance_from_start_to_point(macro_key.global_transform.origin)
	var total_distance_start_to_end: float =start_to_end.get_distance_start_to_end()
	if total_distance_start_to_end > 0:
		var distance_ratio: float = distance_between_start_and_key / total_distance_start_to_end
		time_for_key = int(distance_ratio * time_in_milliseconds_for_partition)
	return time_for_key

@export var last_generated_text_macro: String = ""

func _sort_by_distance_from_start(a: MacroAbstractKeyNode3D, b: MacroAbstractKeyNode3D) -> int:
	var a_ms = get_macro_time_in_milliseconds_for_key(a)
	var b_ms = get_macro_time_in_milliseconds_for_key(b)
	if a_ms < b_ms:
		return true
	return false

func generate_text_macro()->String:
	list_of_macro_keys_in_childrens.sort_custom(_sort_by_distance_from_start)
	
	var text_macro: String = ""
	for key in list_of_macro_keys_in_childrens:
		var time_for_key_in_milliseconds: int = get_macro_time_in_milliseconds_for_key(key)
		var end= at_abstract_time_of_char+str(time_for_key_in_milliseconds)
		if key is MacroWordKey:
			text_macro += key.get_word_value() + end
		elif key is MacroSingleIntegerKey:
			text_macro += str(key.get_integer_value()) + end
		elif key is MacroPressIntegerKey:
			if key.pression_type == MacroPressIntegerKey.PressionType.PRESS_AND_RELEASE:
				text_macro +=  str(key.get_press_integer_value())+press_release_char + end
			elif key.pression_type == MacroPressIntegerKey.PressionType.PRESS:
				text_macro +=  str(key.get_press_integer_value())+press_char + end
			elif key.pression_type == MacroPressIntegerKey.PressionType.RELEASE:
				text_macro +=  str(key.get_release_integer_value())+release_char + end
		elif key is MacroPressReleaseIntegerKey:
			if key.pression_type == MacroPressReleaseIntegerKey.PressionType.PRESS_AND_RELEASE:
				text_macro +=  str(key.get_press_integer_value())+press_char + end
				var end_and_press= at_abstract_time_of_char+str(time_for_key_in_milliseconds+milliseconds_between_press_release)
				text_macro+= " "
				text_macro+= str(key.get_release_integer_value())+release_char+end_and_press
				text_macro+= " "
				
			elif key.pression_type == MacroPressReleaseIntegerKey.PressionType.PRESS:
				text_macro +=  str(key.get_press_integer_value())+press_char + end
			elif key.pression_type == MacroPressReleaseIntegerKey.PressionType.RELEASE:
				text_macro +=  str(key.get_release_integer_value())+release_char + end
		text_macro +=" "
	last_generated_text_macro = text_macro
	return text_macro	
	
