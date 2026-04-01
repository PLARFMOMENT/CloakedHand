extends Area2D

func _on_area_entered(area: Area2D) -> void:
	Game.shoppable = true

func _on_area_exited(area: Area2D) -> void:
	Game.shoppable = false
