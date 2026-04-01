extends CanvasLayer

@onready var card1text = $CardHolder
@onready var card2text = $CardHolder2
@onready var card3text = $CardHolder3
@onready var card4text = $CardHolder4
@onready var card5text = $CardHolder5
@onready var card6text = $CardHolder6
@onready var card7text = $CardHolder7

@onready var card1price : Label = $Card1Price
@onready var card2price : Label= $Card2Price
@onready var card3price : Label= $Card3Price
@onready var card4price : Label= $Card4Price
@onready var card5price : Label= $Card5Price
@onready var card6price : Label= $Card6Price
@onready var card7price : Label= $Card7Price

@onready var cardselected : Label = $CardSelected
@onready var souplabel : Label = $SoupLabel

var purchased : bool = false
var card1gone : bool = false
var card2gone : bool = false
var card3gone : bool = false
var card4gone : bool = false
var card5gone : bool = false
var card6gone : bool = false
var card7gone : bool = false
var souplost : int = 0

var card_identifier
var no_card : Cards.Card
var selected_card : Cards.Card

var card1 : Cards.Card
var card2 : Cards.Card
var card3 : Cards.Card
var card4 : Cards.Card
var card5 : Cards.Card
var card6 : Cards.Card
var card7 : Cards.Card

func _ready() -> void:
	visible = false
	Cards.shop_setup()
	
	card1 = Cards.shopdeck[0]
	card2 = Cards.shopdeck[1]
	card3 = Cards.shopdeck[2]
	card4 = Cards.shopdeck[3]
	card5 = Cards.shopdeck[4]
	card6 = Cards.shopdeck[5]
	card7 = Cards.shopdeck[6]

func _input(_event: InputEvent) -> void:
	if (Game.shoppable == true) and (Input.is_action_just_pressed("interact")):
		visible = true
		
		if card1gone == true:
			return
		else:
			if card1 == Cards.Card.OUT:
				card1text.texture = load("res://Sprites/Cards/nocard.png")
				card1price.text = str(0)
			if card1 == Cards.Card.JUMP:
				card1text.texture = load("res://Sprites/Cards/jumpcard.png")
				card1price.text = str(7)
			if card1 == Cards.Card.DASH:
				card1text.texture = load("res://Sprites/Cards/dashcard.png")
				card1price.text = str(8)
			if card1 == Cards.Card.ATTACK:
				card1text.texture = load("res://Sprites/Cards/attackcard.png")
				card1price.text = str(5)
			if card1 == Cards.Card.HOVER:
				card1text.texture = load("res://Sprites/Cards/hovercard.png")
				card1price.text = str(6)
			if card1 == Cards.Card.AIR_JUMP:
				card1text.texture = load("res://Sprites/Cards/airjumpcard.png")
				card1price.text = str(8)
		
		if card2gone == true:
			return
		else:
			if card2 == Cards.Card.OUT:
				card2text.texture = load("res://Sprites/Cards/nocard.png")
				card2price.text = str(0)
			if card2 == Cards.Card.JUMP:
				card2text.texture = load("res://Sprites/Cards/jumpcard.png")
				card2price.text = str(7)
			if card2 == Cards.Card.DASH:
				card2text.texture = load("res://Sprites/Cards/dashcard.png")
				card2price.text = str(8)
			if card2 == Cards.Card.ATTACK:
				card2text.texture = load("res://Sprites/Cards/attackcard.png")
				card2price.text = str(6)
			if card2 == Cards.Card.HOVER:
				card2text.texture = load("res://Sprites/Cards/hovercard.png")
				card2price.text = str(6)
			if card2 == Cards.Card.AIR_JUMP:
				card2text.texture = load("res://Sprites/Cards/airjumpcard.png")
				card2price.text = str(8)
		
		if card3gone == true:
			return
		else:
			if card3 == Cards.Card.OUT:
				card3text.texture = load("res://Sprites/Cards/nocard.png")
				card3price.text = str(0)
			if card3 == Cards.Card.JUMP:
				card3text.texture = load("res://Sprites/Cards/jumpcard.png")
				card3price.text = str(7)
			if card3 == Cards.Card.DASH:
				card3text.texture = load("res://Sprites/Cards/dashcard.png")
				card3price.text = str(8)
			if card3 == Cards.Card.ATTACK:
				card3text.texture = load("res://Sprites/Cards/attackcard.png")
				card3price.text = str(5)
			if card3 == Cards.Card.HOVER:
				card3text.texture = load("res://Sprites/Cards/hovercard.png")
				card3price.text = str(6)
			if card3 == Cards.Card.AIR_JUMP:
				card3text.texture = load("res://Sprites/Cards/airjumpcard.png")
				card3price.text = str(8)
		
		if card4gone == true:
			return
		else:
			if card4 == Cards.Card.OUT:
				card4text.texture = load("res://Sprites/Cards/nocard.png")
				card4price.text = str(0)
			if card4 == Cards.Card.JUMP:
				card4text.texture = load("res://Sprites/Cards/jumpcard.png")
				card4price.text = str(7)
			if card4 == Cards.Card.DASH:
				card4text.texture = load("res://Sprites/Cards/dashcard.png")
				card4price.text = str(8)
			if card4 == Cards.Card.ATTACK:
				card4text.texture = load("res://Sprites/Cards/attackcard.png")
				card4price.text = str(5)
			if card4 == Cards.Card.HOVER:
				card4text.texture = load("res://Sprites/Cards/hovercard.png")
				card4price.text = str(6)
			if card4 == Cards.Card.AIR_JUMP:
				card4text.texture = load("res://Sprites/Cards/airjumpcard.png")
				card4price.text = str(8)
		
		if card5gone == true:
			return
		else:
			if card5 == Cards.Card.OUT:
				card5text.texture = load("res://Sprites/Cards/nocard.png")
				card5price.text = str(0)
			if card5 == Cards.Card.PHASE:
				card5text.texture = load("res://Sprites/Cards/phasecard.png")
				card5price.text = str(9)
			if card5 == Cards.Card.INVISIBLE:
				card5text.texture = load("res://Sprites/Cards/invisiblecard.png")
				card5price.text = str(10)
			if card5 == Cards.Card.SPEED_UP:
				card5text.texture = load("res://Sprites/Cards/speedupcard.png")
				card5price.text = str(12)
			if card5 == Cards.Card.SPEED_DOWN:
				card5text.texture = load("res://Sprites/Cards/speeddowncard.png")
				card5price.text = str(12)
			if card5 == Cards.Card.HIGH_JUMP:
				card5text.texture = load("res://Sprites/Cards/highjumpcard.png")
				card5price.text = str(11)
			if card5 == Cards.Card.RESTOCK:
				card5text.texture = load("res://Sprites/Cards/restockcard.png")
				card5price.text = str(15)
		
		if card6gone == true:
			return
		else:
			if card6 == Cards.Card.OUT:
				card6text.texture = load("res://Sprites/Cards/nocard.png")
				card6price.text = str(0)
			if card6 == Cards.Card.PHASE:
				card6text.texture = load("res://Sprites/Cards/phasecard.png")
				card6price.text = str(9)
			if card6 == Cards.Card.INVISIBLE:
				card6text.texture = load("res://Sprites/Cards/invisiblecard.png")
				card6price.text = str(10)
			if card6 == Cards.Card.SPEED_UP:
				card6text.texture = load("res://Sprites/Cards/speedupcard.png")
				card6price.text = str(12)
			if card6 == Cards.Card.SPEED_DOWN:
				card6text.texture = load("res://Sprites/Cards/speeddowncard.png")
				card6price.text = str(12)
			if card6 == Cards.Card.HIGH_JUMP:
				card6text.texture = load("res://Sprites/Cards/highjumpcard.png")
				card6price.text = str(11)
			if card6 == Cards.Card.RESTOCK:
				card6text.texture = load("res://Sprites/Cards/restockcard.png")
				card6price.text = str(15)
		
		if card7gone == true:
			return
		else:
			if card7 == Cards.Card.OUT:
				card7text.texture = load("res://Sprites/Cards/nocard.png")
				card7price.text = str(0)
			if card7 == Cards.Card.PHASE:
				card7text.texture = load("res://Sprites/Cards/phasecard.png")
				card7price.text = str(9)
			if card7 == Cards.Card.INVISIBLE:
				card7text.texture = load("res://Sprites/Cards/invisiblecard.png")
				card7price.text = str(10)
			if card7 == Cards.Card.SPEED_UP:
				card7text.texture = load("res://Sprites/Cards/speedupcard.png")
				card7price.text = str(12)
			if card7 == Cards.Card.SPEED_DOWN:
				card7text.texture = load("res://Sprites/Cards/speeddowncard.png")
				card7price.text = str(12)
			if card7 == Cards.Card.HIGH_JUMP:
				card7text.texture = load("res://Sprites/Cards/highjumpcard.png")
				card7price.text = str(11)
			if card7 == Cards.Card.RESTOCK:
				card7text.texture = load("res://Sprites/Cards/restockcard.png")
				card7price.text = str(15)
		

func _on_card1_clicked(_event: InputEvent) -> void:
	if Input.is_action_just_pressed("click"):
		selected_card = card1
		card_identifier = "card1"
		cardselected.text = str("Card 1 Selected!")

func _on_card2_clicked(_event: InputEvent) -> void:
	if Input.is_action_just_pressed("click"):
		selected_card = card2
		card_identifier = "card2"
		cardselected.text = str("Card 2 Selected!")

func _on_card3_clicked(_event: InputEvent) -> void:
	if Input.is_action_just_pressed("click"):
		selected_card = card3
		card_identifier = "card3"
		cardselected.text = str("Card 3 Selected!")

func _on_card4_clicked(_event: InputEvent) -> void:
	if Input.is_action_just_pressed("click"):
		selected_card = card4
		card_identifier = "card4"
		cardselected.text = str("Card 4 Selected!")

func _on_card5_clicked(_event: InputEvent) -> void:
	if Input.is_action_just_pressed("click"):
		selected_card = card5
		card_identifier = "card5"
		cardselected.text = str("Card 5 Selected!")

func _on_card6_clicked(_event: InputEvent) -> void:
	if Input.is_action_just_pressed("click"):
		selected_card = card6
		card_identifier = "card6"
		cardselected.text = str("Card 6 Selected!")

func _on_card7_clicked(_event: InputEvent) -> void:
	if Input.is_action_just_pressed("click"):
		selected_card = card7
		card_identifier = "card7"
		cardselected.text = str("Card 7 Selected!")

func _on_leave_button_pressed() -> void:
	visible = false

func _on_purchase_button_pressed() -> void:
	if selected_card == no_card:
		return
	if card_identifier == "card1" and Game.soup >= int(card1price.text):
		card1text.queue_free()
		card1price.queue_free()
		souplost = int(card1price.text)
		card1gone = true
		purchased = true
	if card_identifier == "card2" and Game.soup >= int(card2price.text):
		card2text.queue_free()
		card2price.queue_free()
		souplost = int(card2price.text)
		card2gone = true
		purchased = true
	if card_identifier == "card3" and Game.soup >= int(card3price.text):
		card3text.queue_free()
		card3price.queue_free()
		souplost = int(card3price.text)
		card3gone = true
		purchased = true
	if card_identifier == "card4" and Game.soup >= int(card4price.text):
		card4text.queue_free()
		card4price.queue_free()
		souplost = int(card4price.text)
		card4gone = true
		purchased = true
	if card_identifier == "card5" and Game.soup >= int(card5price.text):
		card5text.queue_free()
		card5price.queue_free()
		souplost = int(card5price.text)
		card5gone = true
		purchased = true
	if card_identifier == "card6" and Game.soup >= int(card6price.text):
		card6text.queue_free()
		card6price.queue_free()
		souplost = int(card6price.text)
		card6gone = true
		purchased = true
	if card_identifier == "card7" and Game.soup >= int(card7price.text):
		card7text.queue_free()
		card7price.queue_free()
		souplost = int(card7price.text)
		card7gone = true
		purchased = true
	
	if purchased == true:
		$PurchaseSound.play()
		Cards.fulldeck.append(selected_card)
		cardselected.text = str("")
		selected_card = no_card
		Game.soup -= souplost
		purchased = false
	else:
		cardselected.text = ("Not enough soup!")

func _physics_process(delta: float) -> void:
	souplabel.text = "x " + str(Game.soup)
