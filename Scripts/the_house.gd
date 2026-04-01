extends "res://Scripts/enemy.gd"

@onready var statetimer = $StateTimer
@onready var halttimer = $HaltTimer
@onready var proceedtimer = $ProceedTimer
@onready var pausetimer = $UnpauseTimer
@onready var smallcollision = $SmallCollision2D

@export var jump_power : int = 100

@onready var frame = sprite.frame
@onready var animation = sprite.animation

var chip = preload("res://Scenes/Enemies/chip.tscn")
var roulette = preload("res://Scenes/Enemies/roulette.tscn")
var rollette = preload("res://Scenes/Enemies/rollette.tscn")
var wingedice = preload("res://Scenes/Enemies/wingedice.tscn")
var homewrecker = preload("res://Scenes/LevelStuff/homewrecker.tscn")

var statetime = 4
var halttime = 1
var proceedtime = 1

var halted : bool = false

var playdizzy : bool = true
var playbell : bool = true
var playdeath : bool = true

var changestate : bool = true
var spawnenemy : bool = false
var enemy
var homewrecker_card
var attack_three : int = 0

var random = RandomNumberGenerator.new()
var randomstate : int
var randomenemy : int

var animloop = 0
var animloop2 = 0
var animloop3 = 0

enum States {
	IDLE,
	WALK,
	STOMP,
	DASH_READY,
	DASH,
	POST_DASH,
	JUMP_READY,
	JUMP,
	JUMP_FALL,
	POINT,
	POINT_END,
	TIRED,
	DEATH
}

var current_state : States = States.IDLE
var last_state : States = States.IDLE

var damagable: bool = false

func _ready():
	health = 4
	damage = 0
	speed = 60

func unpause_house():
	if damage != health:
		$HurtSound.play()
		if damagable == false:
			pass
		else:
			current_state = States.IDLE
			playdizzy = true
			attack_three = 0
	elif damage == health:
		current_state = States.DEATH
	else:
		return

func damaged():
	print("ow!")
	if damage != health:
		damage += 1

func die():
	if playdeath == true:
		playdeath = false
		$DeathSound.play()
	hitbox.disabled = true
	rayleft.enabled = false
	rayright.enabled = false
	collision.disabled = true
	smallcollision.disabled = true
	speed = 0
	velocity.x = 0
	sprite.play("death")
	last_anima = "death"

func _on_hit_box_area_entered(area: Area2D) -> void:
		if area.is_in_group("homewrecker") and damagable == true:
			damaged()
			pausetimer.start(3)
		if area.is_in_group("attack") and damagable == true:
			attack_three += 1
			if attack_three == 3:
				damaged()
				pausetimer.start(3)

func _on_frame_changed() -> void:
	if sprite:
		frame = sprite.frame
		animation = sprite.animation
		
		if animation == "stomp" and (frame == 3 or frame == 9):
			$StompSound.play()

		if animation == "stomp" and frame == 10:
			halt()
		if animation == "jump_ready":
			halt()
		if animation == "dash_ready":
			halt()
		if animation == "point":
			playbell = true
			spawnenemy = true
		if animation == "dash_end" and frame == 2:
			current_state = States.TIRED

func _on_animation_changed() -> void:
	animloop = 0
	animloop2 = 0
	animloop3 = 0

func _on_animation_finished() -> void:
	if last_anima == "jump_ready":
		current_state = States.JUMP
	
	if last_anima == "jump":
		current_state = States.JUMP_FALL
	
	if last_anima == "dash_start":
		current_state = States.DASH
	
	#if last_anima == "dash_end":
		#current_state = States.IDLE
	
	if last_anima == "point":
		current_state = States.POINT_END


func _on_animation_looped() -> void:
	animloop += 1
	animloop2 += 1
	animloop3 += 1
	
	if animloop == 1:
		if current_state == States.TIRED:
			spawn_homewrecker()
	
	if animloop2 >= 2:
		if current_state == States.STOMP:
			current_state = States.IDLE
		if current_state == States.POINT_END:
			current_state = States.IDLE
	
	if animloop3 >= 3:
		if current_state == States.DASH:
			current_state = States.POST_DASH

func change_state() -> void:
	changestate = true
	if current_state != States.TIRED and current_state != States.DEATH:
		randomstate = random.randi_range(1, 9)
		if randomstate == 1:
			current_state = States.WALK
		if randomstate == 2:
			current_state = States.STOMP
		if randomstate == 3:
			current_state = States.JUMP_READY
		if randomstate == 4:
			current_state = States.DASH_READY
		if randomstate == 5:
			current_state = States.POINT
		if randomstate == 6:
			current_state = States.WALK
		if randomstate == 7:
			current_state = States.STOMP
		if randomstate == 8:
			current_state = States.JUMP_READY
		if randomstate == 9:
			current_state = States.POINT

func halt():
	halted = true
	sprite.pause()
	speed = 0
	velocity.x = 0
	proceedtimer.start(proceedtime)

func proceed():
	halted = false
	if current_state == States.STOMP:
		stomp()

func walk():
	sprite.play("walk")
	last_anima = "walk"
	speed = 60
	velocity.x = direction * speed

func stomp():
	if halted == false:
		sprite.play("stomp")
		speed = 50
		velocity.x = direction * speed

func ready_dash():
	sprite.play("dash_start")
	last_anima = "dash_start"

func dash():
	sprite.play("dash")
	last_anima = "dash"
	speed = 150
	velocity.x = direction * speed

func post_dash():
	speed = 10
	sprite.play("dash_end")
	last_anima = "dash_end"
	velocity.x = direction * speed

func ready_jump():
	sprite.play("jump_ready")
	last_anima = "jump_ready"

func jump():
	if(is_on_floor()):
		$JumpSound.play()
		speed = 100
		velocity.y -= jump_power
		sprite.play("jump")
		last_anima = "jump"
	velocity.x = direction * speed

func jump_fall():
	if(not is_on_floor()):
		sprite.play("jump_fall")
		last_anima = "jump_fall"
	velocity.x = direction * speed

func point():
	if not $DoorbellSound.playing and playbell == true:
		$DoorbellSound.play()
		playbell = false
	sprite.play("point")
	last_anima = "point"
	velocity.x = 0
	
	if spawnenemy == true:
		randomenemy = random.randi_range(1, 4)
		if randomenemy == 1:
			enemy = chip.instantiate()
		if randomenemy == 2:
			enemy = chip.instantiate()
		if randomenemy == 3:
			enemy = roulette.instantiate()
		if randomenemy == 4:
			enemy = wingedice.instantiate()
		get_parent().add_child(enemy)
		enemy.global_position = self.global_position + Vector2(50 * direction, 0)

func point_end():
	playbell = false
	sprite.play("point_end")
	last_anima = "point_end"

func tired():
	if not $DizzySound.playing and playdizzy == true:
		$DizzySound.play()
		playdizzy = false
	velocity.x = 0
	collision.disabled = true
	smallcollision.disabled = false
	rayleft.enabled = false
	rayright.enabled = false
	sprite.play("tired")

func spawn_homewrecker():	
	homewrecker_card = homewrecker.instantiate()
	get_parent().add_child(homewrecker_card)
	homewrecker_card.global_position = self.global_position + (Vector2(50 * direction, 25))

func _physics_process(delta: float) -> void:
	if not onscreen.is_on_screen():
		return
	
	if not is_on_floor():
		velocity.y += gravity * delta
		if velocity.y == 100:
			velocity.y = 100
	
	move_and_slide()
	
	if changestate == true:
		changestate = false
		statetimer.start(statetime)
	if current_state == States.DEATH:
		die()
	if current_state == States.WALK:
		walk()
	if current_state == States.STOMP and halted == false:
		stomp()
		last_anima = "stomp"
	if current_state == States.DASH_READY:
		ready_dash()
	if current_state == States.DASH:
		dash()
	if current_state == States.POST_DASH:
		post_dash()
	if current_state == States.JUMP_READY:
		ready_jump()
	if current_state == States.JUMP:
		jump()
	if current_state == States.JUMP_FALL:
		jump_fall()
	if current_state == States.POINT:
		point()
		spawnenemy = false
	if current_state == States.POINT_END:
		point_end()
	if current_state == States.TIRED:
		tired()
		damagable = true
	if current_state == States.IDLE:
		damagable = false
		collision.disabled = false
		smallcollision.disabled = true
		rayleft.enabled = true
		rayright.enabled = true
		velocity.x = 0
		sprite.play("idle")
	
	if rayleft.is_colliding():
		for i in rayleft.get_collision_count():
			collided_with = rayleft.get_collider(i)
			if collided_with.is_in_group("player"):
				Game.player_damage()
			else:
				if current_state == States.DASH:
					$DashCollisionSound.play()
				direction = 1
				sprite.position.x = -45
				sprite.flip_h = direction > 0
	
	if rayright.is_colliding():
		for i in rayright.get_collision_count():
			collided_with = rayright.get_collider(i)
			if collided_with.is_in_group("player"):
				Game.player_damage()
			else:
				if current_state == States.DASH:
					$DashCollisionSound.play()
				direction = -1
				sprite.position.x = 36
				sprite.flip_h = direction > 0


func _on_death_sound_finished() -> void:
	$AudioStreamPlayer.stop()
	Game.returned = false
	Game.player.victorysound.play()
	#queue_free()
