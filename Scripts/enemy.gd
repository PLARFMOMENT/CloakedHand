extends CharacterBody2D

var gravity = Game.gravity
var direction = -1
var speed : int = 70

var damage = 0
var health = 1
var collided_with
var last_anima

@onready var rayright = $RightCast
@onready var rayleft = $LeftCast
@onready var sprite = $AnimatedSprite2D
@onready var hitbox = $HitBox/HitShape
@onready var collision = $CollisionShape2D
@onready var onscreen = $VisibleOnScreenNotifier2D

func damaged():
	damage += 1

func die():
	hitbox.disabled = true
	rayleft.enabled = false
	rayright.enabled = false
	collision.disabled = true
	gravity = 0
	speed = 0

func _on_hit_box_area_entered(area: Area2D) -> void:
	if area.is_in_group("attack"):
		damaged()

func _physics_process(delta: float) -> void:
	if not onscreen.is_on_screen():
		return
	
	if not is_on_floor():
		velocity.y += gravity * delta
		if velocity.y == 100:
			velocity.y = 100
	
	velocity.x = direction * speed
	
	move_and_slide()
	
	if damage == health:
		die()
		sprite.play("damaged")
	
	if rayleft.is_colliding():
		direction = 1
		sprite.flip_h = direction > 0
		
		for i in rayleft.get_collision_count():
			collided_with = rayleft.get_collider(i)
			if collided_with.is_in_group("player"):
				Game.player_damage()
	
	if rayright.is_colliding():
		direction = -1
		sprite.flip_h = direction > 0
		
		for i in rayright.get_collision_count():
			collided_with = rayright.get_collider(i)
			if collided_with.is_in_group("player"):
				Game.player_damage()
