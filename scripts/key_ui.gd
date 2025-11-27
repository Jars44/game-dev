extends Label

func get_key(key: int) -> void:
	text = str("kunci didapatkan:", key)

func _ready() -> void:
	Controller.connect("my_key", get_key)
