extends Area2D

func _ready():
	pass

func _on_TeleportCave_body_entered(body):
	if body.is_in_group("Player"):
		get_tree().call_deferred("change_scene_to_file", "res://scenes/Inicio.tscn")
	pass
