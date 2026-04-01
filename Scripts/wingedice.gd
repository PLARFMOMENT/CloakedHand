extends "res://Scripts/enemy.gd"

@onready var raydown = $DownCast
@onready var swooptimer = $SwoopTimer

@onready var hitshape = $HitBox/HitShape

var swooptime = 1
var swooping = false
var doublespeed = speed * 2.2

func _ready():
	health = 1
	damage = 0
	speed = 60
	gravity = 0

func swoop():
	swooping = true

func _on_animation_finished() -> void:
	if last_anima == "damaged":
		queue_free()

func _on_hit_box_area_entered(area: Area2D) -> void:
	if area.is_in_group("attack"):
		gravity = 0
		damaged()

func _physics_process(delta: float) -> void:
	if not onscreen.is_on_screen():
		return
	
	if swooping == true:
		gravity = 100
	if swooping == false:
		gravity = 0
	
	if not is_on_floor():
		velocity.y += gravity * delta
		if velocity.y == 100:
			velocity.y = 100
	
	if is_on_wall():
		motion_mode = MOTION_MODE_GROUNDED
		speed = doublespeed
	
	velocity.x = direction * speed
	
	move_and_slide()
	
	if damage == health:
		die()
		sprite.play("damaged")
		last_anima = "damaged"
	
	if rayleft.is_colliding():
		direction = 1
		sprite.flip_h = direction > 0
		sprite.position.x = -7
		
		for i in rayleft.get_collision_count():
			collided_with = rayleft.get_collider(i)
			if collided_with.is_in_group("player"):
				Game.player_damage()
	
	if rayright.is_colliding():
		direction = -1
		sprite.flip_h = direction > 0
		sprite.position.x = 7
		
		for i in rayright.get_collision_count():
			collided_with = rayright.get_collider(i)
			if collided_with.is_in_group("player"):
				Game.player_damage()
				
	if raydown.is_colliding():
		for i in raydown.get_collision_count():
			collided_with = raydown.get_collider(i)
			if collided_with.is_in_group("player"):
				swoop()
