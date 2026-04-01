extends CanvasLayer

@onready var startbutton = $Button

func _ready() -> void:
	if Game.returned == true:
		$ButtonSound.play()

func _on_button_pressed() -> void:
	Game.next_level()
