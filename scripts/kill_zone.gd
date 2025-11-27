extends Area2D

@export var countdown: Label
@export var respawn_position: Vector2
@export var player: CharacterBody2D

signal player_fell

func _on_body_entered(body):
	if body.name == "player":
		Controller.reset_progress()
		reset_coins_and_keys()
		
		set_deferred("monitoring", false)
		
		body.velocity = Vector2.ZERO
		body.process_mode = Node.PROCESS_MODE_DISABLED
		
		emit_signal("player_fell")
		if countdown:
			for i in range(3, 0, -1):
				countdown.text = str(i)
				countdown.show()
				await get_tree().create_timer(1.0).timeout

			countdown.hide()
		countdown.hide()
	body.global_position = respawn_position
	body.process_mode = Node.PROCESS_MODE_INHERIT

	await get_tree().create_timer(0.5).timeout
	set_deferred("monitoring", true)

func reset_coins_and_keys():
	for coin in get_tree().get_nodes_in_group("coins"):
		coin.show()
	for key in get_tree().get_nodes_in_group("keys"):
		key.show()
