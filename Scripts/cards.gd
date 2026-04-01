extends Node

var playerscene = preload("res://Scenes/player.tscn")
var playerscript = preload("res://Scripts/player.gd")

enum Card {
	BLANK,
	JUMP,
	DASH,
	ATTACK,
	HOVER,
	AIR_JUMP,
	HIGH_JUMP,
	PHASE,
	INVISIBLE,
	RESTOCK,
	SPEED_UP,
	SPEED_DOWN,
	HOMEWRECKER,
	OUT
}


var lastcard1 = false:
	get:
		return lastcard1
var lastcard2 = false:
	get:
		return lastcard2
var lastcard3 = false:
	get:
		return lastcard3
var lastcard4 = false:
	get:
		return lastcard4


var uses1 : int:
	get:
		return uses1
	set(value):
		uses1 = value

var uses2 : int:
	get:
		return uses2
	set(value):
		uses2 = value

var uses3 : int:
	get:
		return uses3
	set(value):
		uses3 = value

var uses4 : int:
	get:
		return uses4
	set(value):
		uses4 = value

var card1: Card = Card.BLANK:
	get:
		return card1
	set(value):
		card1 = value
		if card1 == Card.JUMP:
			uses1 = 4
		if card1 == Card.DASH:
			uses1 = 4
		if card1 == Card.ATTACK:
			uses1 = 6
		if card1 == Card.HOVER:
			uses1 = 3
		if card1 == Card.AIR_JUMP:
			uses1 = 4
		if card1 == Card.HIGH_JUMP:
			uses1 = 3
		if card1 == Card.PHASE:
			uses1 = 4
		if card1 == Card.INVISIBLE:
			uses1 = 2
		if card1 == Card.RESTOCK:
			uses1 = 1
		if card1 == Card.SPEED_UP:
			uses1 = 4
		if card1 == Card.SPEED_DOWN:
			uses1 = 4
		if card1 == Card.HOMEWRECKER:
			uses1 = 1

var card2: Card = Card.BLANK:
	get:
		return card2
	set(value):
		card2 = value
		if card2 == Card.JUMP:
			uses2 = 4
		if card2 == Card.DASH:
			uses2 = 4
		if card2 == Card.ATTACK:
			uses2 = 6
		if card2 == Card.HOVER:
			uses2 = 3
		if card2 == Card.AIR_JUMP:
			uses2 = 4
		if card2 == Card.HIGH_JUMP:
			uses2 = 3
		if card2 == Card.PHASE:
			uses2 = 4
		if card2 == Card.INVISIBLE:
			uses2 = 2
		if card2 == Card.RESTOCK:
			uses2 = 1
		if card2 == Card.SPEED_UP:
			uses2 = 4
		if card2 == Card.SPEED_DOWN:
			uses2 = 4
		if card2 == Card.HOMEWRECKER:
			uses2 = 1

var card3: Card = Card.BLANK:
	get:
		return card3
	set(value):
		card3 = value
		if card3 == Card.JUMP:
			uses3 = 4
		if card3 == Card.DASH:
			uses3 = 4
		if card3 == Card.ATTACK:
			uses3 = 6
		if card3 == Card.HOVER:
			uses3 = 3
		if card3 == Card.AIR_JUMP:
			uses3 = 4
		if card3 == Card.HIGH_JUMP:
			uses3 = 3
		if card3 == Card.PHASE:
			uses3 = 4
		if card3 == Card.INVISIBLE:
			uses3 = 2
		if card3 == Card.RESTOCK:
			uses3 = 1
		if card3 == Card.SPEED_UP:
			uses3 = 4
		if card3 == Card.SPEED_DOWN:
			uses3 = 4
		if card3 == Card.HOMEWRECKER:
			uses3 = 1

var card4: Card = Card.BLANK:
	get:
		return card4
	set(value):
		card4 = value
		if card4 == Card.JUMP:
			uses4 = 4
		if card4 == Card.DASH:
			uses4 = 4
		if card4 == Card.ATTACK:
			uses4 = 6
		if card4 == Card.HOVER:
			uses4 = 3
		if card4 == Card.AIR_JUMP:
			uses4 = 4
		if card4 == Card.HIGH_JUMP:
			uses4 = 3
		if card4 == Card.PHASE:
			uses4 = 4
		if card4 == Card.INVISIBLE:
			uses4 = 2
		if card4 == Card.RESTOCK:
			uses4 = 1
		if card4 == Card.SPEED_UP:
			uses4 = 4
		if card4 == Card.SPEED_DOWN:
			uses4 = 4
		if card4 == Card.HOMEWRECKER:
			uses4 = 1


var fulldeck : Array[Card] = [
	Card.JUMP, 
	Card.JUMP, 
	Card.DASH,
	Card.DASH,
	Card.AIR_JUMP,
	Card.AIR_JUMP,
	Card.ATTACK,
	Card.ATTACK
	#Card.AIR_JUMP,
	#Card.DASH,d
	#Card.HIGH_JUMP,
	#Card.HOVER,
	#Card.ATTACK,
	#Card.SPEED_DOWN,
	#Card.SPEED_UP
]

var resetdeck : Array[Card]
var currentdeck : Array[Card]
var shopdeck : Array[Card]

var randomcard = RandomNumberGenerator.new()

var commoncards : Array[Card] = [
	Card.JUMP,
	Card.AIR_JUMP,
	Card.HOVER,
	Card.DASH,
	Card.ATTACK
]

var rarecards : Array[Card] = [
	Card.HIGH_JUMP,
	Card.INVISIBLE,
	Card.RESTOCK,
	Card.PHASE,
	Card.SPEED_DOWN,
	Card.SPEED_UP
]

func shop_setup():
	shopdeck.clear()
	shopdeck.append(commoncards.pick_random())
	shopdeck.append(commoncards.pick_random())
	shopdeck.append(commoncards.pick_random())
	shopdeck.append(commoncards.pick_random())
	shopdeck.append(rarecards.pick_random())
	shopdeck.append(rarecards.pick_random())
	shopdeck.append(rarecards.pick_random())

func deck_ready():
	card1 = Card.OUT
	card2 = Card.OUT
	card3 = Card.OUT
	card4 = Card.OUT
	currentdeck.clear()
	currentdeck.append_array(fulldeck)
	if not currentdeck.is_empty():
		currentdeck.shuffle()
		if card1 == Card.OUT:
			card1 = currentdeck.pop_front()
		if card2 == Card.OUT:
			card2 = currentdeck.pop_front()
		if card3 == Card.OUT:
			card3 = currentdeck.pop_front()
		if card4 == Card.OUT:
			card4 = currentdeck.pop_front()

func remove_card():
	var removedcard = randomcard.randi_range(1, 4)
	if not currentdeck .is_empty():
		if removedcard == 1:
			card1 = currentdeck.pop_front()
		if removedcard == 2:
			card2 = currentdeck.pop_front()
		if removedcard == 3:
			card3 = currentdeck.pop_front()
		if removedcard == 4:
			card4 = currentdeck.pop_front()
		Game.card_removable = false
	else:
		if removedcard == 1:
			card1 = Card.OUT
		if removedcard == 2:
			card2 = Card.OUT
		if removedcard == 3:
			card3 = Card.OUT
		if removedcard == 4:
			card4 = Card.OUT
		Game.card_removable = false

func reset_deck():
	fulldeck.clear()
	fulldeck.append_array(resetdeck)

func _ready() -> void:
	deck_ready()
	resetdeck.append_array(fulldeck)

func jump():
	Game.player.jump()

func air_jump():
	Game.player.air_jump()

func high_jump():
	Game.player.high_jump()

func dash():
	Game.player.dash()

func attack():
	Game.player.attack()

func hover():
	Game.player.hover()

func phase():
	Game.player.phase()

func invisible():
	Game.player.invisible()

func restock():
	currentdeck.append(fulldeck.pick_random())
	currentdeck.append(fulldeck.pick_random())
	currentdeck.append(fulldeck.pick_random())
	currentdeck.append(fulldeck.pick_random())
	currentdeck.shuffle()

func speed_up():
	Game.player.speed_up()

func speed_down():
	Game.player.speed_down()

func card_one():
	if Input.is_action_just_pressed("card_1"):
		uses1 = uses1 - 1
	
	if(card1 == Card.JUMP):
		if Game.player.is_on_floor():
			jump()
		else:
			uses1 = uses1 + 1
		
	if(card1 == Card.DASH):
		if Game.player.is_on_floor():
			dash()
		else:
			uses1 = uses1 + 1
			
	if(card1 == Card.ATTACK):
		attack()
		
	if(card1 == Card.HOVER):
		if Game.player.is_on_floor():
			uses1 = uses1 + 1
		else:
			hover()
		
	if(card1 == Card.AIR_JUMP):
		if not Game.player.is_on_floor():
			air_jump()
		else:
			uses1 = uses1 + 1
	
	if(card1 == Card.HIGH_JUMP):
		if Game.player.is_on_floor():
			high_jump()
		else:
			uses1 = uses1 + 1
	
	if(card1 == Card.PHASE):
		phase()
		
	if(card1 == Card.INVISIBLE):
		invisible()
	
	if(card1 == Card.RESTOCK):
		restock()
		
	if(card1 == Card.SPEED_UP):
		speed_up()
		
	if(card1 == Card.SPEED_DOWN):
		speed_down()
		
	if uses1 <= 0:
		currentdeck.erase(card1)
		if currentdeck.is_empty():
			lastcard1 = true
			card1 = Card.OUT
			return
		else:
			card1 = currentdeck.pop_front()
		return
		
func card_two():
	if Input.is_action_just_pressed("card_2"):
		uses2 = uses2 - 1
	
	if(card2 == Card.JUMP):
		if Game.player.is_on_floor():
			jump()
		else:
			uses2 = uses2 + 1
		
	if(card2 == Card.DASH):
		if Game.player.is_on_floor():
			dash()
		else:
			uses2 = uses2 + 1
			
	if(card2 == Card.ATTACK):
		attack()
		
	if(card2 == Card.HOVER):
		if Game.player.is_on_floor():
			uses2 = uses2 + 1
		else:
			hover()
		
	if(card2 == Card.AIR_JUMP):
		if not Game.player.is_on_floor():
			air_jump()
		else:
			uses2 = uses2 + 1
	
	if(card2 == Card.HIGH_JUMP):
		if Game.player.is_on_floor():
			high_jump()
		else:
			uses2 = uses2 + 1
	
	if(card2 == Card.PHASE):
		phase()
		
	if(card2 == Card.INVISIBLE):
		invisible()
	
	if(card2 == Card.RESTOCK):
		restock()
	
	if(card2 == Card.SPEED_UP):
		speed_up()
		
	if(card2 == Card.SPEED_DOWN):
		speed_down()
		
	if uses2 <= 0:
		currentdeck.erase(card2)
		if currentdeck.is_empty():
			lastcard2 = true
			card2 = Card.OUT
			return
		else:
			card2 = currentdeck.pop_front()
		return


func card_three():
	if Input.is_action_just_pressed("card_3"):
		uses3 = uses3 - 1
	
	if(card3 == Card.JUMP):
		if Game.player.is_on_floor():
			jump()
		else:
			uses3 = uses3 + 1
		
	if(card3 == Card.DASH):
		if Game.player.is_on_floor():
			dash()
		else:
			uses3 = uses3 + 1
			
	if(card3 == Card.ATTACK):
		attack()
		
	if(card3 == Card.HOVER):
		if Game.player.is_on_floor():
			uses3 = uses3 + 1
		else:
			hover()
		
	if(card3 == Card.AIR_JUMP):
		if not Game.player.is_on_floor():
			air_jump()
		else:
			uses3 = uses3 + 1
	
	if(card3 == Card.HIGH_JUMP):
		if Game.player.is_on_floor():
			high_jump()
		else:
			uses3 = uses3 + 1
	
	if(card3 == Card.PHASE):
		phase()
		
	if(card3 == Card.INVISIBLE):
		invisible()
		
	if(card3 == Card.RESTOCK):
		restock()
		
	if(card3 == Card.SPEED_UP):
		speed_up()
		
	if(card3 == Card.SPEED_DOWN):
		speed_down()
		
	if uses3 <= 0:
		currentdeck.erase(card3)
		if currentdeck.is_empty():
			lastcard3 = true
			card3 = Card.OUT
			return
		else:
			card3 = currentdeck.pop_front()
		return


func card_four():
	if Input.is_action_just_pressed("card_4"):
		uses4 = uses4 - 1
	
	if(card4 == Card.JUMP):
		if Game.player.is_on_floor():
			jump()
		else:
			uses4 = uses4 + 1
		
	if(card4 == Card.DASH):
		if Game.player.is_on_floor():
			dash()
		else:
			uses4 = uses4 + 1
			
	if(card4 == Card.ATTACK):
		attack()
		
	if(card4 == Card.HOVER):
		if Game.player.is_on_floor():
			uses4 = uses4 + 1
		else:
			hover()
		
	if(card4 == Card.AIR_JUMP):
		if not Game.player.is_on_floor():
			air_jump()
		else:
			uses4 = uses4 + 1
	
	if(card4 == Card.HIGH_JUMP):
		if Game.player.is_on_floor():
			high_jump()
		else:
			uses4 = uses4 + 1
	
	if(card4 == Card.PHASE):
		phase()
		
	if(card4 == Card.INVISIBLE):
		invisible()
		
	if(card4 == Card.RESTOCK):
		restock()
		
	if(card4 == Card.SPEED_UP):
		speed_up()
		
	if(card4 == Card.SPEED_DOWN):
		speed_down()
		
	if uses4 <= 0:
		currentdeck.erase(card4)
		if currentdeck.is_empty():
			lastcard4 = true
			card4 = Card.OUT
			return
		else:
			card4 = currentdeck.pop_front()
		return
