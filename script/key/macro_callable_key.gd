
class_name MacroCallableKey extends MacroAbstractKeyNode3D


signal on_macro_is_called(macro_key: MacroCallableKey)
@export var last_time_called: int = 0

func call_macro():
	on_macro_is_called.emit()
	last_time_called = Time.get_ticks_msec()
