extends Node2D

@export var cols: int = 3
@export var rows: int = 3
@export var cell_size: Vector2 = Vector2(32, 32)

func _ready() -> void:
	_spawn_grid()

func _spawn_grid() -> void:
	var plot_scene: PackedScene = load("res://scenes/plot.tscn")
	if not plot_scene:
		push_error("Plot scene not found!")
		return
	
	# Add plots under the dedicated container if present
	var plots_parent: Node = self
	if has_node("Plots"):
		plots_parent = get_node("Plots")

	var start_offset := Vector2(-(cols - 1) * cell_size.x / 2, -(rows - 1) * cell_size.y / 2)

	for y in range(rows):
		for x in range(cols):
			var plot = plot_scene.instantiate()
			plot.position = start_offset + Vector2(x * cell_size.x, y * cell_size.y)
			plots_parent.add_child(plot)
