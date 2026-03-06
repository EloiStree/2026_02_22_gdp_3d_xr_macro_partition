
class_name MacroPressReleaseIntegerKey extends MacroAbstractKeyNode3D


@export var integer_press_macro: int=1000
@export var integer_release_macro: int=2000
@export var pression_type: PressionType = PressionType.PRESS_AND_RELEASE

enum PressionType{
	
	PRESS_AND_RELEASE,
	PRESS,
	RELEASE,
}

func get_press_integer_value()->int:
	return integer_press_macro

func get_release_integer_value()->int:
	return integer_release_macro
	
