extends Area2D

func _on_body_entered(body: Node2D) -> void:
	if body is Player:
		Game.player.got_soup()
		Game.add_soup()
		queue_free()
