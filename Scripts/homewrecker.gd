extends Area2D

func _on_area_entered(area: Area2D) -> void:
	Game.obtained_homewrecker = true

func _physics_process(delta: float) -> void:
	if Game.obtained_homewrecker == true:
		Game.homewrecker_active = true
		Game.obtained_homewrecker = false
		print("test")
		Game.hometexture.texture = load("res://Sprites/Cards/homewreckercard.png")
		queue_free()
