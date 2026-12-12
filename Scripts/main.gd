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
var player_options: Array = []
var character_options: Array = []
var sessions: Array = []
var event_options: Array = []
var buttons: Array = []
var button_types = ["", "", "", ""]
var session_index = 0
var event_index = 0
var char_intro_index = 0
var character_intros = false
var random_event = false
var random_event_text = ""
var waiting_for_key = false
var next_event = false
var random_events = ["Player 1 Increases", "Player 2 Increases", "Player 3 Increases", "Player 4 Increases", "Player 1 Decreases", "Player 2 Decreases", "Player 3 Decreases", "Player 4 Decreases"]

# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	buttons = [$"CanvasLayer/HBoxContainer/Option 1", $"CanvasLayer/HBoxContainer/Option 2", $"CanvasLayer/HBoxContainer/Option 3", $"CanvasLayer/HBoxContainer/Option 4"]
	player_setup()
	session_setup()
	run_session(sessions[session_index])
	
	

# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta: float) -> void:
	if waiting_for_key:
		if Input.is_action_just_pressed("Next_Text") and character_intros:
			waiting_for_key = false
			character_intros = false
			await get_tree().create_timer(0.1).timeout
			characters[char_intro_index].show()
			if char_intro_index < len(characters) - 1:
				character_intro(char_intro_index + 1)	
			else:
				session_index += 1
				run_session(sessions[session_index])
		elif Input.is_action_just_pressed("Next_Text") and random_event:
			waiting_for_key = false
			random_event = false
			if random_event_text[9] == "I":
				players[int(random_event_text[7])-1].satisfaction += randi_range(20, 40)
			elif random_event_text[9] == "D":
				players[int(random_event_text[7])-1].satisfaction -= randi_range(20, 40)
				Input.action_release("Next_Text")
			waiting_for_key = true
			next_event = true
		elif Input.is_action_just_pressed("Next_Text") and next_event:
			waiting_for_key = false
			next_event = false
			if event_index < len(sessions[session_index]) - 1:
				event_index += 1
				if sessions[session_index][event_index] is Array:
					run_choice(sessions[session_index][event_index])
				elif sessions[session_index][event_index] is String:
					run_event(sessions[session_index][event_index])
			elif session_index < len(sessions) - 1:
				event_index = 0
				session_index += 1
				run_session(sessions[session_index])

func _on_option_1_pressed() -> void:
	run_scene(button_types[0])

func _on_option_2_pressed() -> void:
	run_scene(button_types[1])
	
func _on_option_3_pressed() -> void:
	run_scene(button_types[2])
	
func _on_option_4_pressed() -> void:
	run_scene(button_types[3])
		
func player_setup():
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
	character1.hide()
	characters.append(character1)

	character_options.remove_at(character_index)
	character_index = randi_range(0, len(character_options) - 1)
	var character2 = character_options[character_index].instantiate()
	player2.add_child(character2)
	player2.character = character2
	character2.position.x += 30
	character2.position.y += 10
	character2.initialize()
	character2.hide()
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
	character3.hide()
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
	character4.hide()
	characters.append(character4)
	
func session_setup():
	sessions.append([])
	sessions.append([])
	sessions.append([])
	sessions.append([])
	sessions.append([])
	sessions.append([])
	sessions[0].append("Character Introductions")
	session_randomizer(sessions[1])
	session_randomizer(sessions[2])
	session_randomizer(sessions[3])
	session_randomizer(sessions[4])
	session_randomizer(sessions[5])
	
	
	
func run_session(session):
	$Session_Tracker.text = "Session: " + str(session_index)
	if session[event_index] is Array:
		run_choice(session[event_index])
	elif session[event_index] is String:
		run_event(session[event_index])
		
func run_choice(choice):
	$Event_Tracker.text = str(choice)
	for i in range(0, len(choice)):
		buttons[i].text = choice[i]
		button_types[i] = choice[i]
	if len(choice) == 1:
		buttons[0].show()
		buttons[1].hide()
		buttons[2].hide()
		buttons[3].hide()
	elif len(choice) == 2:
		buttons[0].show()
		buttons[1].show()
		buttons[2].hide()
		buttons[3].hide()
	elif len(choice) == 3:
		buttons[0].show()
		buttons[1].show()
		buttons[2].show()
		buttons[3].hide()
	else:
		buttons[0].show()
		buttons[1].show()
		buttons[2].show()
		buttons[3].show()
		
func run_scene(scene_type):
	if scene_type == "RP":
		for i in range(len(players)):
			players[i].rp_scene()
	elif scene_type == "Combat":
		for i in range(len(players)):
			players[i].combat_scene()
	buttons[0].hide()
	buttons[1].hide()
	buttons[2].hide()
	buttons[3].hide()
	button_types = ["", "", "", ""]
	if event_index < len(sessions[session_index]) - 1:
		event_index += 1
		if sessions[session_index][event_index] is Array:
			run_choice(sessions[session_index][event_index])
		elif sessions[session_index][event_index] is String:
			run_event(sessions[session_index][event_index])
	elif session_index < len(sessions) - 1:
		event_index = 0
		session_index += 1
		run_session(sessions[session_index])
		
func run_event(event):
	$Event_Tracker.text = event
	if event == "Character Introductions":
		character_intro(0)
	elif event.substr(0, 6) == "Player":
		random_event_text = event
		random_event = true
		waiting_for_key = true
		
func character_intro(index):
	char_intro_index = index
	character_intros = true
	waiting_for_key = true
	
func session_randomizer(session):
	var random_event_chance
	for i in range(4):
		random_event_chance = randi_range(0, 9)
		if random_event_chance <= 7:
			session.append(["Combat", "RP"])
		else:
			var random_event_index = randi_range(0, len(random_events) -1)
			session.append(random_events[random_event_index])
		
	
		
