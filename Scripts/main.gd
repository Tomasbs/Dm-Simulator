extends Node2D

@export var boy_player_scene : PackedScene = preload("res://Scenes/Player Scenes/boy_player.tscn")
@export var boy_player2_scene : PackedScene = preload("res://Scenes/Player Scenes/boy_player2.tscn")
@export var boy_player3_scene : PackedScene = preload("res://Scenes/Player Scenes/boy_player3.tscn")
@export var boy_player4_scene : PackedScene = preload("res://Scenes/Player Scenes/boy_player4.tscn")
@export var boy_player5_scene : PackedScene = preload("res://Scenes/Player Scenes/boy_player5.tscn")
@export var boy_player6_scene : PackedScene = preload("res://Scenes/Player Scenes/boy_player6.tscn")
@export var girl_player_scene : PackedScene = preload("res://Scenes/Player Scenes/girl_player.tscn")
@export var girl_player2_scene : PackedScene = preload("res://Scenes/Player Scenes/girl_player2.tscn")
@export var girl_player3_scene : PackedScene = preload("res://Scenes/Player Scenes/girl_player3.tscn")
@export var girl_player4_scene : PackedScene = preload("res://Scenes/Player Scenes/girl_player4.tscn")
@export var girl_player5_scene : PackedScene = preload("res://Scenes/Player Scenes/girl_player5.tscn")
@export var girl_player6_scene : PackedScene = preload("res://Scenes/Player Scenes/girl_player6.tscn")
@export var girl_player7_scene : PackedScene = preload("res://Scenes/Player Scenes/girl_player7.tscn")
@export var girl_player8_scene : PackedScene = preload("res://Scenes/Player Scenes/girl_player8.tscn")

@export var character1_scene: PackedScene = preload("res://Scenes/Character Scenes/character1.tscn")
@export var character2_scene: PackedScene = preload("res://Scenes/Character Scenes/character2.tscn")
@export var character3_scene: PackedScene = preload("res://Scenes/Character Scenes/character3.tscn")
@export var character4_scene: PackedScene = preload("res://Scenes/Character Scenes/character4.tscn")
@export var character5_scene: PackedScene = preload("res://Scenes/Character Scenes/character5.tscn")
@export var character6_scene: PackedScene = preload("res://Scenes/Character Scenes/character6.tscn")
@export var character7_scene: PackedScene = preload("res://Scenes/Character Scenes/character7.tscn")
@export var character8_scene: PackedScene = preload("res://Scenes/Character Scenes/character8.tscn")
@export var character9_scene: PackedScene = preload("res://Scenes/Character Scenes/character9.tscn")
@export var character10_scene: PackedScene = preload("res://Scenes/Character Scenes/character10.tscn")

var players : Array = []
var characters: Array = []

#Once again we are testing, we are testing it

# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	var player_options: Array = []
	var character_options: Array = []
	player_options.append(boy_player_scene)
	player_options.append(boy_player2_scene)
	player_options.append(boy_player3_scene)
	player_options.append(boy_player4_scene)
	player_options.append(boy_player5_scene)
	player_options.append(boy_player6_scene)
	player_options.append(girl_player_scene)
	player_options.append(girl_player2_scene)
	player_options.append(girl_player3_scene)
	player_options.append(girl_player4_scene)
	player_options.append(girl_player5_scene)
	player_options.append(girl_player6_scene)
	player_options.append(girl_player7_scene)
	player_options.append(girl_player8_scene)
	character_options.append(character1_scene)
	character_options.append(character2_scene)
	character_options.append(character3_scene)
	character_options.append(character4_scene)
	character_options.append(character5_scene)
	character_options.append(character6_scene)
	character_options.append(character7_scene)
	character_options.append(character8_scene)
	character_options.append(character9_scene)
	character_options.append(character10_scene)
	
	var player_index = randi_range(0, len(player_options) - 1)
	var player1 = player_options[player_index].instantiate()
	$".".add_child(player1)
	player1.position = $Markers/Player1_Position.position
	player1.initialize()
	players.append(player1)
	
	player_options.remove_at(player_index)
	player_index = randi_range(0, len(player_options) - 1)
	var player2 = player_options[player_index].instantiate()
	$".".add_child(player2)
	player2.position = $Markers/Player2_Position.position
	player2.initialize()
	players.append(player2)
	
	player_options.remove_at(player_index)
	player_index = randi_range(0, len(player_options) - 1)
	var player3 = player_options[player_index].instantiate()
	$".".add_child(player3)
	player3.flip_h = true
	player3.position = $Markers/Player3_Position.position
	player3.initialize()
	players.append(player3)
	
	player_options.remove_at(player_index)
	player_index = randi_range(0, len(player_options) - 1)
	var player4 = player_options[player_index].instantiate()
	$".".add_child(player4)
	player4.flip_h = true
	player4.position = $Markers/Player4_Position.position
	player4.initialize()
	players.append(player4)
	
	var character_index = randi_range(0, len(character_options) - 1)
	var character1 = character_options[character_index].instantiate()
	player1.add_child(character1)
	player1.character = character1
	character1.position.x += 30
	character1.position.y += 10
	character1.initialize()
	characters.append(character1)

	character_options.remove_at(character_index)
	character_index = randi_range(0, len(character_options) - 1)
	var character2 = character_options[character_index].instantiate()
	player2.add_child(character2)
	player2.character = character2
	character2.position.x += 30
	character2.position.y += 10
	character2.initialize()
	characters.append(character2)
	
	character_options.remove_at(character_index)
	character_index = randi_range(0, len(character_options) - 1)
	var character3 = character_options[character_index].instantiate()
	player3.add_child(character3)
	player3.character = character3
	character3.flip_h = true
	character3.position.x -= 30
	character3.position.y += 10
	character3.initialize()
	characters.append(character3)
	
	character_options.remove_at(character_index)
	character_index = randi_range(0, len(character_options) - 1)
	var character4 = character_options[character_index].instantiate()
	player4.add_child(character4)
	player4.character = character4
	character4.flip_h = true
	character4.position.x -= 30
	character4.position.y += 10
	character4.initialize()
	characters.append(character4)

# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta: float) -> void:
	pass


func _on_combat_pressed() -> void:
	for i in range(0, len(players)):
		players[i].combat_scene()


func _on_rp_pressed() -> void:
	for i in range(0, len(players)):
		players[i].rp_scene()
