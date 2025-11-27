extends Node2D

@export var key_id: String
@export var player: CharacterBody2D

func _ready():
	add_to_group("keys")

func _on_area_2d_body_entered(body: Node2D) -> void:
	if body.name == "player":
		Controller.add_key(key_id)
		hide()
