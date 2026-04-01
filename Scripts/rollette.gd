extends "res://Scripts/enemy.gd"

#@onready var pushtimer = $PushTimer
#var pushtime = 0.5
var push = false

func _ready():
	health = 1
	damage = 0
	speed = 50

func pushed():
	push = true
	if push == true:
		if direction == 1:
			direction = -1
			push = false
			return
		if direction == -1:
			direction = 1
			push = false
			return

func _on_hit_box_area_entered(area: Area2D) -> void:
		if area.is_in_group("attack"):
			pushed()

#func reset_push() -> void:
	#push = false

func _physics_process(delta: float) -> void:
	if not onscreen.is_on_screen():
		return
	
	if not is_on_floor():
		velocity.y += gravity * delta
		if velocity.y == 100:
			velocity.y = 100
	
	velocity.x = direction * speed
	
	
	move_and_slide()
	
	if rayleft.is_colliding():

		for i in rayleft.get_collision_count():
			collided_with = rayleft.get_collider(i)
			if collided_with.is_in_group("player"):
				Game.player_damage()
			else:
				direction = 1
				sprite.position.x = 0
				sprite.flip_h = direction > 0
	
	if rayright.is_colliding():
		
		for i in rayright.get_collision_count():
			collided_with = rayright.get_collider(i)
			if collided_with.is_in_group("player"):
				Game.player_damage()
			else:
				direction = -1
				sprite.position.x = 0
				sprite.flip_h = direction > 0
