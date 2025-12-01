extends Node2D
signal house_clicked

func _ready():
	$Area2D.input_pickable = true
	$Area2D.mouse_entered.connect(func(): get_viewport().set_input_as_handled())
	$Area2D.input_event.connect(_on_input_event)

func _on_input_event(_viewport, event, _shape_idx):
	if event is InputEventMouseButton and event.pressed and event.button_index == MOUSE_BUTTON_LEFT:
		house_clicked.emit()
		# Example: open a simple shop UI
		get_tree().call_group("ui", "open_shop")  # or instantiate a Shop.tscn
