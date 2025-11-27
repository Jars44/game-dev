extends Node

var coin: int = 0
var key: int = 0
var collected_coins = []
var collected_keys = []

signal my_coin(coin: int)
signal my_key(key: int)

func add_coin(coin_id: String) -> void:
	if coin_id in collected_coins:
		return
	
	collected_coins.append(coin_id)
	coin += 1
	emit_signal("my_coin", coin)

func add_key(key_id: String) -> void:
	if key_id in collected_keys:
		return

	collected_keys.append(key_id)
	key += 1
	emit_signal("my_key", key)

func reset_progress():
	coin = 0
	key = 0
	collected_coins.clear()
	collected_keys.clear()
	emit_signal("my_coin", coin)
	emit_signal("my_key", key)
