extends CanvasLayer

func _ready() -> void:
	visible = false

func _input(_event: InputEvent) -> void:
	
	if Input.is_action_just_pressed("pause"):
		if get_tree().paused:
			visible = false
			get_tree().paused = false
		else:
			visible = true
			get_tree().paused = true

func _on_resume_button_pressed() -> void:
	Game.player.buttonsound.play()
	visible = false
	get_tree().paused = false

func _on_return_to_title_button_pressed() -> void:
	visible = false
	get_tree().paused = false
	Game.return_to_title()
