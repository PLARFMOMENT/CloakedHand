# I lost the game

extends Node

var playerscene : PackedScene = preload("res://Scenes/player.tscn")
var playerscript = preload("res://Scripts/player.gd")
var enemyscript = preload("res://Scripts/enemy.gd")

var start_lobby = "res://Scenes/Levels/start_lobby.tscn"
var current_level = 1
var level_path = "res://Scenes/Levels/"
var theme = "grass_"
var extension = ".tscn"
var next_level_path
var casino_level = 1

var casino_levels : Array[int] = [
	1,
	2
]

var hometexture
var obtained_homewrecker : bool = false
var homewrecker_active : bool = false

var player : Player
var area : Node2D

var random = RandomNumberGenerator.new()
var level_number
var theme_counter : int = 1
var level_counter : int = 0

#Global Variables
var gravity = 100
var damage_cooldown = 2
var enemy_damage_cooldown = 1

var soup = 0
var shoppable = false
var card_removable : bool = false
var returned : bool = false
#signal scene_loaded

func _ready():
	player = get_tree().get_first_node_in_group("player")

func player_damage():
	card_removable = true
	playerscript.damage_check()
	player.hitbox_disabled()
	await get_tree().create_timer(damage_cooldown).timeout
	player.hitbox_enabled()
	playerscript.damage_uncheck()

func add_soup():
	soup += 1

func next_level():
	level_counter += 1
	if level_counter == 5:
		level_counter = 1
		theme_counter += 1
	
	if theme_counter == 1:
		theme = "grass_"
		RenderingServer.set_default_clear_color("4993aa")
	elif theme_counter == 2:
		theme = "cave_"
		RenderingServer.set_default_clear_color("242830")
	elif theme_counter == 3:
		theme = "city_"
		RenderingServer.set_default_clear_color("37333b")
	elif theme_counter == 4:
		theme = "casino_"
		RenderingServer.set_default_clear_color("000000")
		if theme_counter == 4 and (casino_level == 2):
			RenderingServer.set_default_clear_color("de6d66")

	if level_counter % 2 == 0:
		next_level_path = level_path + theme + "shop" + extension
	else:
		if theme == "casino_" and casino_level == 1:
			level_number = casino_levels.pop_front()
		else:
			level_number = random.randi_range(1, 4)
		next_level_path = level_path + theme + str(level_number) + extension
	Cards.deck_ready()
	get_tree().change_scene_to_file(next_level_path)

func return_to_title():
	returned = true
	theme_counter = 1
	level_counter = 0
	soup = 0
	Cards.reset_deck()
	get_tree().change_scene_to_file("res://Scenes/UI/title_screen.tscn")

func credits():
	get_tree().change_scene_to_file("res://Scenes/UI/credits.tscn")
	RenderingServer.set_default_clear_color("000000")
