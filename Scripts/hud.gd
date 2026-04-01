extends CanvasLayer

@onready var card1text = $Card1Texture
@onready var card2text = $Card2Texture
@onready var card3text = $Card3Texture
@onready var card4text = $Card4Texture
@onready var hometexture = $HomewreckerTexture

@onready var card1uses = $Card1Uses
@onready var card2uses = $Card2Uses
@onready var card3uses = $Card3Uses
@onready var card4uses = $Card4Uses

@onready var souplabel = $SoupLabel
@onready var decklabel = $DeckLabel
@onready var homelabel = $HomeLabel

func _physics_process(delta: float) -> void:
	if Game.homewrecker_active == false:
		homelabel.text = ""
	if Game.homewrecker_active == true:
		homelabel.text = "H  IS
		FOR 
		HOMEWRECKER"
	
	Game.hometexture = hometexture
	
	souplabel.text = "x " + str(Game.soup)
	decklabel.text = "x " + str(Cards.currentdeck.size())
	
	card1uses.text = str(Cards.uses1)
	card2uses.text = str(Cards.uses2)
	card3uses.text = str(Cards.uses3)
	card4uses.text = str(Cards.uses4)
	
	if Cards.card1 == Cards.Card.OUT:
		card1text.texture = load("res://Sprites/Cards/nocard.png")
		card1uses.text = " "

	if Cards.card1 == Cards.Card.JUMP:
		card1text.texture = load("res://Sprites/Cards/jumpcard.png")

	if Cards.card1 == Cards.Card.DASH:
		card1text.texture = load("res://Sprites/Cards/dashcard.png")

	if Cards.card1 == Cards.Card.ATTACK:
		card1text.texture = load("res://Sprites/Cards/attackcard.png")

	if Cards.card1 == Cards.Card.HOVER:
		card1text.texture = load("res://Sprites/Cards/hovercard.png")
	
	if Cards.card1 == Cards.Card.AIR_JUMP:
		card1text.texture = load("res://Sprites/Cards/airjumpcard.png")

	if Cards.card1 == Cards.Card.PHASE:
		card1text.texture = load("res://Sprites/Cards/phasecard.png")

	if Cards.card1 == Cards.Card.INVISIBLE:
		card1text.texture = load("res://Sprites/Cards/invisiblecard.png")

	if Cards.card1 == Cards.Card.SPEED_UP:
		card1text.texture = load("res://Sprites/Cards/speedupcard.png")
	
	if Cards.card1 == Cards.Card.SPEED_DOWN:
		card1text.texture = load("res://Sprites/Cards/speeddowncard.png")
	
	if Cards.card1 == Cards.Card.HIGH_JUMP:
		card1text.texture = load("res://Sprites/Cards/highjumpcard.png")
	
	if Cards.card1 == Cards.Card.RESTOCK:
		card1text.texture = load("res://Sprites/Cards/restockcard.png")
	
	
	if Cards.card2 == Cards.Card.OUT:
		card2text.texture = load("res://Sprites/Cards/nocard.png")
		card2uses.text = " "

	if Cards.card2 == Cards.Card.JUMP:
		card2text.texture = load("res://Sprites/Cards/jumpcard.png")

	if Cards.card2 == Cards.Card.DASH:
		card2text.texture = load("res://Sprites/Cards/dashcard.png")

	if Cards.card2 == Cards.Card.ATTACK:
		card2text.texture = load("res://Sprites/Cards/attackcard.png")

	if Cards.card2 == Cards.Card.HOVER:
		card2text.texture = load("res://Sprites/Cards/hovercard.png")
	
	if Cards.card2 == Cards.Card.AIR_JUMP:
		card2text.texture = load("res://Sprites/Cards/airjumpcard.png")

	if Cards.card2 == Cards.Card.PHASE:
		card2text.texture = load("res://Sprites/Cards/phasecard.png")

	if Cards.card2 == Cards.Card.INVISIBLE:
		card2text.texture = load("res://Sprites/Cards/invisiblecard.png")

	if Cards.card2 == Cards.Card.SPEED_UP:
		card2text.texture = load("res://Sprites/Cards/speedupcard.png")
	
	if Cards.card2 == Cards.Card.SPEED_DOWN:
		card2text.texture = load("res://Sprites/Cards/speeddowncard.png")
	
	if Cards.card2 == Cards.Card.HIGH_JUMP:
		card2text.texture = load("res://Sprites/Cards/highjumpcard.png")
	
	if Cards.card2 == Cards.Card.RESTOCK:
		card2text.texture = load("res://Sprites/Cards/restockcard.png")
	
	
	if Cards.card3 == Cards.Card.OUT:
		card3text.texture = load("res://Sprites/Cards/nocard.png")
		card3uses.text = " "

	if Cards.card3 == Cards.Card.JUMP:
		card3text.texture = load("res://Sprites/Cards/jumpcard.png")

	if Cards.card3 == Cards.Card.DASH:
		card3text.texture = load("res://Sprites/Cards/dashcard.png")

	if Cards.card3 == Cards.Card.ATTACK:
		card3text.texture = load("res://Sprites/Cards/attackcard.png")

	if Cards.card3 == Cards.Card.HOVER:
		card3text.texture = load("res://Sprites/Cards/hovercard.png")
	
	if Cards.card3 == Cards.Card.AIR_JUMP:
		card3text.texture = load("res://Sprites/Cards/airjumpcard.png")

	if Cards.card3 == Cards.Card.PHASE:
		card3text.texture = load("res://Sprites/Cards/phasecard.png")

	if Cards.card3 == Cards.Card.INVISIBLE:
		card3text.texture = load("res://Sprites/Cards/invisiblecard.png")

	if Cards.card3 == Cards.Card.SPEED_UP:
		card3text.texture = load("res://Sprites/Cards/speedupcard.png")
	
	if Cards.card3 == Cards.Card.SPEED_DOWN:
		card3text.texture = load("res://Sprites/Cards/speeddowncard.png")
	
	if Cards.card3 == Cards.Card.HIGH_JUMP:
		card3text.texture = load("res://Sprites/Cards/highjumpcard.png")
	
	if Cards.card3 == Cards.Card.RESTOCK:
		card3text.texture = load("res://Sprites/Cards/restockcard.png")
		
		
	if Cards.card4 == Cards.Card.OUT:
		card4text.texture = load("res://Sprites/Cards/nocard.png")
		card4uses.text = " "

	if Cards.card4 == Cards.Card.JUMP:
		card4text.texture = load("res://Sprites/Cards/jumpcard.png")
	
	if Cards.card4 == Cards.Card.DASH:
		card4text.texture = load("res://Sprites/Cards/dashcard.png")
	
	if Cards.card4 == Cards.Card.ATTACK:
		card4text.texture = load("res://Sprites/Cards/attackcard.png")
	
	if Cards.card4 == Cards.Card.HOVER:
		card4text.texture = load("res://Sprites/Cards/hovercard.png")
	
	if Cards.card4 == Cards.Card.AIR_JUMP:
		card4text.texture = load("res://Sprites/Cards/airjumpcard.png")
	
	if Cards.card4 == Cards.Card.PHASE:
		card4text.texture = load("res://Sprites/Cards/phasecard.png")
	
	if Cards.card4 == Cards.Card.INVISIBLE:
		card4text.texture = load("res://Sprites/Cards/invisiblecard.png")
	
	if Cards.card4 == Cards.Card.SPEED_UP:
		card4text.texture = load("res://Sprites/Cards/speedupcard.png")
	
	if Cards.card4 == Cards.Card.SPEED_DOWN:
		card4text.texture = load("res://Sprites/Cards/speeddowncard.png")
	
	if Cards.card4 == Cards.Card.HIGH_JUMP:
		card4text.texture = load("res://Sprites/Cards/highjumpcard.png")
	
	if Cards.card4 == Cards.Card.RESTOCK:
		card4text.texture = load("res://Sprites/Cards/restockcard.png")
