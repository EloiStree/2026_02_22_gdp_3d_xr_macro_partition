
class_name MacroPressIntegerKey extends MacroAbstractKeyNode3D

enum PressionType{
	
	PRESS_AND_RELEASE,
	PRESS,
	RELEASE,
}
@export var integer_press_macro: int=1000
@export var pression_type: PressionType = PressionType.PRESS_AND_RELEASE

func get_press_integer_value()->int:
	if integer_press_macro < 1000:
		return integer_press_macro+1000
	return integer_press_macro

func get_release_integer_value()->int:
	if integer_press_macro < 1000:
		return integer_press_macro+2000
	if integer_press_macro < 2000:
		return integer_press_macro+1000
	push_error("integer_release_macro should be superior to 2000 if integer_press_macro is superior to 1000")
	return -1
