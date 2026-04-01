extends CharacterBody2D
class_name Player

@export var speed : int = 120
var standard_speed : int = 120
var dash_speed : int = speed * 2
var fast_speed : int = 240
var slow_speed : int = 190

var delta = 0

@export var jump_power : int = 100
@export var camera : Camera2D

@onready var collision = $CollisionShape2D
@onready var hitbox = $Area2D/CollisionShape2D
@onready var sprite = $AnimatedSprite2D
@onready var attacc = $AttackArea/AttackShape
@onready var homewrecc = $HomewreckerArea/HomewreckerShape

@onready var timer = $Timer
@onready var hovertimer = $HoverTimer
@onready var attimer = $AttackTimer
@onready var invistimer = $InvisTimer
@onready var speedtimer = $SpeedTimer
@onready var phasetimer = $PhaseTimer
@onready var damagetimer = $DamageTimer

@onready var buttonsound = $ButtonSound
@onready var victorysound = $VictorySound


var deathplay : bool = true
static var damage : bool = false
static var damagable : bool = true
var playhurt : bool = true
var damage_cooldown = 2

var speed_mult : int = -30
var jump_mult : float = -1.5
var gravity : int = Game.gravity

enum States {
	NORMAL, 
	JUMPING, 
	DASHING, 
	DASH_JUMPING, 
	ATTACKING, 
	HOVER, 
	INVISIBLE, 
	AIR_JUMPING,
	SPEED_UP,
	SPEED_DOWN,
	HOMEWRECKER,
	DEATH
}

var current_state : States = States.NORMAL
var attack_state : States = States.NORMAL
var speed_state : States = States.NORMAL

var direction : float = 0
var last_direction : int = 1
var last_pos : Vector2
var last_y : float = 0
var last_floor_x : float = 0

var hitsprite : bool = false
var losecard : bool = false
var current_anima = ""
var last_anima : String = "idle"
var jump_loop : bool = false

var dashable : bool = true
var dash_time : float = 0.25
var attack_time : float = 0.4
var homewrecker_time : float = 0.5

var standard_game_speed : int = 1


func reset_state():
	current_state = States.NORMAL
	dashable = true

func unphase():
	collision.disabled = false

func make_visible():
	damagable = true
	visible = true

func reset_game_speed():
	Engine.time_scale = 1
	delta = 0.01666666666667
	speed = standard_speed

func reset_gravity():
	gravity = 100

func reset_attack():
	attacc.disabled = true
	attack_state = States.NORMAL

func reset_homewrecker():
	homewrecc.disabled = true
	attack_state = States.NORMAL

func hitsprite_no_more():
	hitsprite = false

func got_soup():
	$SoupSound.play()

func jump():
	if(current_state == States.DASHING):
		$JumpSound.play()
		timer.stop()
		dash_jump()
		return
	current_state = States.JUMPING
	jump_power = 100
	if(is_on_floor()):
		$JumpSound.play()
		velocity.y -= jump_power
		last_y = velocity.y

func air_jump():
	current_state = States.JUMPING
	jump_loop = false
	if(not is_on_floor()):
		$AirJumpSound.play()
		jump_power = 100
		velocity.y = 0
		velocity.y -= jump_power
		last_y = velocity.y

func high_jump():
	if(current_state == States.DASHING):
		$HighJumpSound.play()
		timer.stop()
		dash_jump()
		return
	current_state = States.JUMPING
	jump_power = 150
	if(is_on_floor()):
		$HighJumpSound.play()
		velocity.y -= jump_power
		last_y = velocity.y

func dash_jump():
	current_state = States.DASH_JUMPING
	velocity.x /= 2
	velocity.y -= jump_power
	last_y = velocity.y

func dash():
	$DashSound.play()
	current_state = States.DASHING
	velocity.x += last_direction * (dash_speed)
	timer.start(dash_time)

func attack():
	$AttackSound.play()
	attacc.add_to_group("player")
	attack_state = States.ATTACKING
	attacc.disabled = false
	attimer.start(attack_time)

func hover():
	hovertimer.start(2)
	current_state = States.HOVER
	gravity = 0
	velocity.y = 0

func phase():
	$PhaseSound.play()
	phasetimer.start(0.79)
	collision.disabled = true

func invisible():
	invistimer.start(10)
	damagable = false
	visible = false

func speed_up():
	speed_state = States.SPEED_UP
	if speed_state != States.SPEED_DOWN:
		$SpeedUpSound.play()
		speedtimer.start(7)
		speed = fast_speed
		Engine.time_scale = 1

func speed_down():
	speed_state = States.SPEED_DOWN
	if speed_state != States.SPEED_UP:
		$SpeedDownSound.play()
		speedtimer.start(6)
		speed = slow_speed
		Engine.time_scale = 0.5

func restock():
	pass

func scout():
	pass

func homewrecker():
	$HomewreckerSound.play()
	homewrecc.add_to_group("player")
	attack_state = States.HOMEWRECKER
	homewrecc.disabled = false
	Game.homewrecker_active = false
	Game.hometexture.texture = load("res://Sprites/Cards/nocard.png")

func die():
	current_state = States.DEATH
	last_anima = "death"


func _on_animation_changed() -> void:
	if current_anima == "damage":
		losecard == false
		Cards.remove_card()
		playhurt = true

func animation_finished():
	jump_loop = true
	
	if last_anima == "homewrecker":
		reset_homewrecker()
	
	if last_anima == "death":
		$DeathTimer.start(5)

static func damage_check():
	if damagable == true:
		damage = true

static func damage_uncheck():
	damage = false

func hitbox_disabled():
	await get_tree().process_frame
	hitsprite = true
	damagetimer.start(0.5)
	hitbox.disabled = true

func hitbox_enabled():
	hitbox.disabled = false

func _ready() -> void:
	Game.player = self

func _physics_process(delta: float) -> void:
	
	if Cards.card1 == Cards.Card.OUT and Cards.card2 == Cards.Card.OUT and Cards.card3 == Cards.Card.OUT and Cards.card4 == Cards.Card.OUT:
		die()
	
	move_and_slide()
	
	if velocity.y > 750:
		global_position = last_pos
		Cards.remove_card()
	
	if is_on_floor():
		last_pos = global_position
		
		if (current_state == States.JUMPING or current_state == States.DASH_JUMPING):
			reset_state()
	
	if not is_on_floor():
		velocity.y += gravity * delta
		if velocity.y == 100:
			velocity.y = 100
	
	direction = Input.get_axis("move_left", "move_right")
	
	if (current_state == States.DASHING or current_state == States.DASH_JUMPING):
		pass
	else:
		velocity.x = direction * speed
		if (current_state == States.JUMPING):
			velocity.x /= 1.22
	
	if is_on_floor():
		jump_loop = false
	
	if (last_direction == 1):
		attacc.position.x = 29
		homewrecc.position.x = 23.5
	elif (last_direction == -1):
		attacc.position.x = -29
		homewrecc.position.x = -23.5
	
	current_anima = sprite.animation
	
	if current_state == States.DEATH:
		if deathplay == true:
			sprite.play("death")
			last_anima == "death"
			deathplay = false
		velocity.x = 0
		velocity.y = 0
	else:
		if hitsprite == true:
			last_anima = "damage"
			sprite.play("damage")
			if not $HurtSound.playing and playhurt == true:
				$HurtSound.play()
				playhurt = false
				
		
		if hitsprite == false:
			if (attack_state == States.HOMEWRECKER):
				sprite.play("homewrecker")
				sprite.flip_h = last_direction < 0
				last_anima = "homewrecker"
			elif (attack_state == States.ATTACKING):
				sprite.play("attack")
				sprite.flip_h = last_direction < 0
				last_anima = "attack"
			
			elif (is_on_floor() and current_state == States.DASHING):
				sprite.play("dash")
				sprite.flip_h = last_direction < 0
				last_anima = "dash"
			elif (direction != 0 and is_on_floor()):
				sprite.play("walk")
				sprite.flip_h = direction < 0
				last_anima = "walk"
			elif (not is_on_floor() and (velocity.y > 0 or current_state == States.HOVER)):
				sprite.play("fall")
				sprite.flip_h = last_direction < 0
				last_anima = "fall"
			elif (not is_on_floor() and velocity.y < 0):
				sprite.play("jump")
				sprite.flip_h = last_direction < 0
				last_anima = "jump"
				
				if(last_anima == "jump" and jump_loop == true):
					sprite.play("loop_jump")
					sprite.flip_h = last_direction < 0
					last_anima = "loop_jump"
			else:
				sprite.play("idle")
				last_anima = "idle"
	

func _input(_event: InputEvent) -> void:
	
	if Input.is_action_just_pressed("move_right"):
		last_direction = 1
	
	if Input.is_action_just_pressed("move_left"):
		last_direction = -1
	
	if Input.is_action_just_pressed("jump"):
		jump()
	
	if(is_on_floor()):
		if Input.is_action_just_pressed("dash") and dashable == true:
			dash()
			dashable = false
	
	if Input.is_action_just_pressed("attack"):
		attack()
	
	if Input.is_action_just_pressed("hover"):
		hover()
	if Input.is_action_just_released("hover"):
		current_state = States.NORMAL
		reset_gravity()
	
	if Input.is_action_just_pressed("air_jump"):
		air_jump()
	
	if Input.is_action_just_pressed("high_jump"):
		high_jump()
	
	if Input.is_action_just_pressed("phase"):
		phase()
	
	if Input.is_action_just_pressed("invisible"):
		invisible()
	
	if Input.is_action_just_pressed("speed_down"):
		speed_down()
	
	if Input.is_action_just_pressed("speed_up"):
		speed_up()
	
	if Input.is_action_just_pressed("restock"):
		restock()
	
	if Input.is_action_just_pressed("scout"):
		scout()
	
	if Input.is_action_just_pressed("homewrecker") and Game.homewrecker_active == true:
		homewrecker()
	
	if Input.is_action_just_pressed("card_1"):
		Cards.card_one()
	
	if Input.is_action_just_pressed("card_2"):
		Cards.card_two()
	
	if Input.is_action_just_pressed("card_3"):
		Cards.card_three()
	
	if Input.is_action_just_pressed("card_4"):
		Cards.card_four()
	
	if (Input.is_action_just_released("card_1") or Input.is_action_just_released("card_2") or Input.is_action_just_released("card_3") or Input.is_action_just_released("card_4")) and current_state == States.HOVER:
		current_state = States.NORMAL
		reset_gravity()

func _on_victory_sound_finished() -> void:
	Game.credits()

func _on_death_timer_timeout() -> void:
	Game.return_to_title()
