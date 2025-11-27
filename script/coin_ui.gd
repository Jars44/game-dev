extends Label

func get_coin(coin: int) -> void:
	text = str("coin didapatkan:", coin)

func _ready() -> void:
	Controller.connect("my_coin", get_coin)
