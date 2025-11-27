extends TileMapLayer

@export var gate_position: Vector2i = Vector2i(248, -703.5)
var has_key = false

func remove_collision():
	if has_key:
		var layer = 4
