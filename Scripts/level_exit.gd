extends Area2D

@onready var sprite = $AnimatedSprite2D

var exitable : bool = false
var opened : bool = false

func _on_area_entered(area: Area2D) -> void:
	exitable = true

func _on_area_exited(area: Area2D) -> void:
	exitable = false

func _input(event: InputEvent) -> void:
	if Input.is_action_just_pressed("interact") and exitable == true:
		sprite.play("opened")
		$DoorSound.play()
		opened = true

func _on_animated_sprite_2d_animation_finished() -> void:
	if opened == true:
		Game.next_level()
