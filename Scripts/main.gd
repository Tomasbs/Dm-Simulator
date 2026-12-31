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

@export var kobold_scene : PackedScene = preload("res://Scenes/Enemies/kobold.tscn")

@export var kobold_dungeon : PackedScene = preload("res://Scenes/Dungeons/kobold_dungeon.tscn")

var enemy1
var enemy2
var enemy3
var enemy4

var players : Array = []
var characters: Array = []
var player_options: Array = []
var character_options: Array = []
var sessions: Array = []
var event_options: Array = []
var buttons: Array = []
var button_types = ["", "", "", ""]
var enemy_buttons = []
var session_index = 0
var event_index = 0
var char_intro_index = 0
var character_intros = false
var random_event = false
var random_event_text = ""
var waiting_for_key = false
var next_event = false
var character_dead
var character_dead_index
var fifth_player = false
var party_level = 1
var player_screen_bool = true
var player_screen_opened = false
var party_power_level
var end_combat = false
var enemy_chosen
var tile_markers
var tiles = []
var minimap_tiles = []
var tile_choosing = false
var tile_index
var placements
var grid_placement = false
var inicial_placement = false
var previous_dungeon_room = []
var current_dungeon_room
var next_dungeon_room = false
var grid_placement_x = 0
var grid_placement_y = 0
var dungeon_grid
var grids_placed = 0
var random_events = ["Player 1 Increases", "Player 2 Increases", "Player 3 Increases", "Player 4 Increases", "Player 1 Decreases", "Player 2 Decreases", "Player 3 Decreases", "Player 4 Decreases"]

# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	buttons = [$"Text_Layer/HBoxContainer/Option 1", $"Text_Layer/HBoxContainer/Option 2", $"Text_Layer/HBoxContainer/Option 3", $"Text_Layer/HBoxContainer/Option 4"]
	enemy_buttons = [$CombatScreen/ButtonsLaye/HBoxContainer/Enemies1, $CombatScreen/ButtonsLaye/HBoxContainer/Enemies2, $CombatScreen/ButtonsLaye/HBoxContainer/Enemies3, $CombatScreen/ButtonsLaye/HBoxContainer/Enemies4]
	tile_markers = [$DungeonScreen/Markers/Tile1, $DungeonScreen/Markers/Tile2, $DungeonScreen/Markers/Tile3, $DungeonScreen/Markers/Tile4]
	placements = [[$DungeonScreen/Markers/Placement1, $DungeonScreen/Markers/Placement5, $DungeonScreen/Markers/Placement9], [$DungeonScreen/Markers/Placement2, $DungeonScreen/Markers/Placement6, $DungeonScreen/Markers/Placement10], [$DungeonScreen/Markers/Placement3, $DungeonScreen/Markers/Placement7, $DungeonScreen/Markers/Placement11], [$DungeonScreen/Markers/Placement4, $DungeonScreen/Markers/Placement8, $DungeonScreen/Markers/Placement12]]
	minimap_tiles = [[$DungeonMiniMap/DungeonMinimap1, $DungeonMiniMap/DungeonMinimap5, $DungeonMiniMap/DungeonMinimap9], [$DungeonMiniMap/DungeonMinimap2, $DungeonMiniMap/DungeonMinimap6, $DungeonMiniMap/DungeonMinimap10], [$DungeonMiniMap/DungeonMinimap3, $DungeonMiniMap/DungeonMinimap7, $DungeonMiniMap/DungeonMinimap11], [$DungeonMiniMap/DungeonMinimap4, $DungeonMiniMap/DungeonMinimap8, $DungeonMiniMap/DungeonMinimap12]]
	player_setup()
	session_setup()
	run_session(sessions[session_index])
	
# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta: float) -> void:
	if waiting_for_key and not player_screen_opened:
		if Input.is_action_just_pressed("Next_Text") and character_intros:
			waiting_for_key = false
			character_intros = false
			await get_tree().create_timer(0.1).timeout
			characters[char_intro_index].show()
			if not character_dead:
				if char_intro_index < len(characters) - 1:
					character_intro(char_intro_index + 1)
				elif event_index < len(sessions[session_index]) - 1:
					event_index += 1
					if sessions[session_index][event_index] is Array:
						run_choice(sessions[session_index][event_index])
					elif sessions[session_index][event_index] is String:
						run_event(sessions[session_index][event_index])
				else:
					session_index += 1
					run_session(sessions[session_index])
			else:
				run_session(sessions[session_index])
		elif Input.is_action_just_pressed("Next_Text") and random_event:
			waiting_for_key = false
			random_event = false
			if random_event_text[9] == "I":
				players[int(random_event_text[7])-1].satisfaction += randi_range(20, 40)
			elif random_event_text[9] == "D":
				players[int(random_event_text[7])-1].satisfaction -= randi_range(20, 40)
				if players[int(random_event_text[7])-1].satisfaction <= 0:
					players[int(random_event_text[7])-1].satisfaction = 0
					players[int(random_event_text[7])-1].quitting()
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
		elif Input.is_action_just_pressed("Next_Text") and end_combat:
			waiting_for_key = false
			end_combat = false
			for i in range(len(players)):
				if not players[i].character.dead and players[i].satisfaction > 0:
					players[i].combat_scene(party_power_level, enemy_chosen.power)
			enemy_chosen.hide()
			scene_reset()
		elif Input.is_action_just_pressed("Next_Text") and next_dungeon_room:
			waiting_for_key = false
			next_dungeon_room = false
			current_dungeon_room.minimap.hide()
			var next_room = next_room_finder()
			if next_room is not String:
				run_dungeon_room(next_room)
		elif Input.is_action_just_pressed("Choose_Down") and tile_choosing:
			waiting_for_key = false
			tiles[tile_index].hover.hide()
			tile_index += 1
			if tile_index == 4:
				tile_index = 0
			tiles[tile_index].hover.show()
			waiting_for_key = true
		elif Input.is_action_just_pressed("Choose_Up") and tile_choosing:
			waiting_for_key = false
			tiles[tile_index].hover.hide()
			tile_index -= 1
			if tile_index == -1:
				tile_index = 3
			tiles[tile_index].hover.show()
			waiting_for_key = true
		elif Input.is_action_just_pressed("Next_Text") and tile_choosing:
			waiting_for_key = false
			tile_choosing = false
			$DungeonScreen/Backgrounds/Placer.show()
			$DungeonScreen/Backgrounds/Placer.position = placements[grid_placement_x][grid_placement_y].position
			if grids_placed == 0:
				inicial_placement = true
			else:
				grid_placement = true
			waiting_for_key = true
		elif inicial_placement:
			if Input.is_action_just_pressed("Choose_Down"):
				waiting_for_key = false
				grid_placement_y += 1
				if grid_placement_y >= 3:
						grid_placement_y = 2
				$DungeonScreen/Backgrounds/Placer.position = placements[grid_placement_x][grid_placement_y].position
				waiting_for_key = true
			elif Input.is_action_just_pressed("Choose_Up"):
				waiting_for_key = false
				grid_placement_y -= 1
				if grid_placement_y <= -1:
						grid_placement_y = 0
				$DungeonScreen/Backgrounds/Placer.position = placements[grid_placement_x][grid_placement_y].position
				waiting_for_key = true
			elif Input.is_action_just_pressed("Choose_Right"):
				waiting_for_key = false
				grid_placement_x += 1
				if grid_placement_x >= 4:
						grid_placement_x = 3
				$DungeonScreen/Backgrounds/Placer.position = placements[grid_placement_x][grid_placement_y].position
				waiting_for_key = true
			elif Input.is_action_just_pressed("Choose_Left"):
				waiting_for_key = false
				grid_placement_x -= 1
				if grid_placement_x <= -1:
						grid_placement_x = 0
				$DungeonScreen/Backgrounds/Placer.position = placements[grid_placement_x][grid_placement_y].position
				waiting_for_key = true
			elif Input.is_action_just_pressed("Next_Text"):
				waiting_for_key = false
				if dungeon_grid[grid_placement_x][grid_placement_y] is String:
					grids_placed += 1
					$DungeonScreen/Backgrounds/Placer.hide()
					dungeon_grid[grid_placement_x][grid_placement_y] = tiles[tile_index]
					dungeon_grid[grid_placement_x][grid_placement_y].position = placements[grid_placement_x][grid_placement_y].position
					dungeon_grid[grid_placement_x][grid_placement_y].scale = Vector2(1.29, 1.44)
					tiles[tile_index].hover.hide()
					for i in range(len(tiles)):
						if tiles[i] != dungeon_grid[grid_placement_x][grid_placement_y]:
							tiles[i].queue_free()
					$DungeonScreen/Backgrounds/Placer.z_index = RenderingServer.CANVAS_ITEM_Z_MAX
					dungeon_grid[grid_placement_x][grid_placement_y].beginning = true
					dungeon_grid[grid_placement_x][grid_placement_y].text = "First Room of the Dungeon"
					dungeon_grid[grid_placement_x][grid_placement_y].x = grid_placement_x
					dungeon_grid[grid_placement_x][grid_placement_y].y = grid_placement_y
					inicial_placement = false
					grid_placement = true
					generate_tiles()
				else:
					waiting_for_key = true
		elif grid_placement:
			if Input.is_action_just_pressed("Choose_Down"):
				waiting_for_key = false
				if grid_placement_y < 2:
					if dungeon_grid[grid_placement_x][grid_placement_y] is not String or has_neighbour(grid_placement_x, grid_placement_y + 1):
						grid_placement_y += 1
						$DungeonScreen/Backgrounds/Placer.position = placements[grid_placement_x][grid_placement_y].position
				waiting_for_key = true
			elif Input.is_action_just_pressed("Choose_Up"):
				waiting_for_key = false
				if grid_placement_y > 0:
					if dungeon_grid[grid_placement_x][grid_placement_y] is not String or has_neighbour(grid_placement_x, grid_placement_y - 1):
						grid_placement_y -= 1
						$DungeonScreen/Backgrounds/Placer.position = placements[grid_placement_x][grid_placement_y].position
				waiting_for_key = true
			elif Input.is_action_just_pressed("Choose_Right"):
				waiting_for_key = false
				if grid_placement_x < 3:
					if dungeon_grid[grid_placement_x][grid_placement_y] is not String or has_neighbour(grid_placement_x + 1, grid_placement_y):
						grid_placement_x += 1
						$DungeonScreen/Backgrounds/Placer.position = placements[grid_placement_x][grid_placement_y].position
				waiting_for_key = true
			elif Input.is_action_just_pressed("Choose_Left"):
				waiting_for_key = false
				if grid_placement_x > 0:
					if dungeon_grid[grid_placement_x][grid_placement_y] is not String or has_neighbour(grid_placement_x - 1, grid_placement_y):
						grid_placement_x -= 1
						$DungeonScreen/Backgrounds/Placer.position = placements[grid_placement_x][grid_placement_y].position
				waiting_for_key = true
			elif Input.is_action_just_pressed("Next_Text"):
				waiting_for_key = false
				if dungeon_grid[grid_placement_x][grid_placement_y] is String:
					grids_placed += 1
					$DungeonScreen/Backgrounds/Placer.hide()
					dungeon_grid[grid_placement_x][grid_placement_y] = tiles[tile_index]
					dungeon_grid[grid_placement_x][grid_placement_y].position = placements[grid_placement_x][grid_placement_y].position
					dungeon_grid[grid_placement_x][grid_placement_y].scale = Vector2(1.29, 1.44)
					tiles[tile_index].hover.hide()
					dungeon_grid[grid_placement_x][grid_placement_y].x = grid_placement_x
					dungeon_grid[grid_placement_x][grid_placement_y].y = grid_placement_y
					for i in range(len(tiles)):
						if tiles[i] != dungeon_grid[grid_placement_x][grid_placement_y]:
							tiles[i].queue_free()
					$DungeonScreen/Backgrounds/Placer.z_index = RenderingServer.CANVAS_ITEM_Z_MAX
					if grids_placed < 5:
						inicial_placement = false
						grid_placement = true
						generate_tiles()
					else:
						dungeon_grid[grid_placement_x][grid_placement_y].text = "Boss Room"
						run_dungeon()
				else:
					waiting_for_key = true
	if Input.is_action_just_pressed("Player_Screen") and player_screen_bool and not player_screen_opened:
		player_screen_opened = true
		player_screen()
	elif Input.is_action_just_pressed("Player_Screen") and player_screen_opened:
		player_screen_opened = false
		close_player_screen()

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
	
	player_generation(0)
	$".".move_child(players[0], 0)
	player_generation(1)
	$".".move_child(players[1], 0)
	player_generation(2)
	$".".move_child(players[2], 0)
	player_generation(3)
	$".".move_child(players[3], 0)
	character_generation(players[0], party_level)
	$".".move_child(characters[0], 0)
	character_generation(players[1], party_level)
	$".".move_child(characters[1], 0)
	character_generation(players[2], party_level)
	$".".move_child(characters[2], 0)
	character_generation(players[3], party_level)
	$".".move_child(characters[3], 0)
	$".".move_child($Table, 0)
	
func session_setup():
	sessions.append([])
	sessions.append([])
	sessions.append([])
	sessions.append([])
	sessions.append([])
	sessions.append([])
	sessions[0].append("Character Introductions")
	session_randomizer(sessions[1], 1)
	session_randomizer(sessions[2], 2)
	session_randomizer(sessions[3], 3)
	session_randomizer(sessions[4], 4)
	session_randomizer(sessions[5], 5)
	
func run_session(session):
	character_dead = false
	for i in range(0, len(players)):
		if players[i].character.dead:
			character_dead = true
			character_dead_index = i
	$Session_Tracker.text = "Session: " + str(session_index)
	if character_dead:
		players[character_dead_index].character.queue_free()
		character_generation(players[character_dead_index], party_level)
		character_intro(character_dead_index)
	else:
		if session[event_index] is Array:
			run_choice(session[event_index])
		elif session[event_index] is String:
			run_event(session[event_index])
		
func run_choice(choice):
	$TextBackgrounds/FullTextBackground.hide()
	$Text_Layer/FullText.hide()
	$TextBackgrounds/ChoiceTextBackground.show()
	$Text_Layer/ChoiceText.show()
	$Text_Layer/HBoxContainer.show()
	$Text_Layer/ChoiceText.text = str(choice)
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
			if not players[i].character.dead and players[i].satisfaction > 0:
				players[i].rp_scene()
		scene_reset()
	elif scene_type == "Combat":
		combat_screen()
		$TextBackgrounds/ChoiceTextBackground.hide()
		$Text_Layer/ChoiceText.hide()
		buttons[0].hide()
		buttons[1].hide()
		buttons[2].hide()
		buttons[3].hide()
		button_types = ["", "", "", ""]
	elif scene_type == "Level Up":
		party_level += 1
		for i in range(len(players)):
			if not players[i].character.dead and players[i].satisfaction > 0:
				players[i].character.level += 1
				players[i].character.update_power()
				players[i].satisfaction += 10
				if players[i].satisfaction > 100:
					players[i].satisfaction = 100
		scene_reset()
					
func scene_reset():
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
	$TextBackgrounds/ChoiceTextBackground.hide()
	$Text_Layer/ChoiceText.hide()
	$Text_Layer/HBoxContainer.hide()
	if event == "Dungeon":
		dungeon_setup()
	else:
		$TextBackgrounds/FullTextBackground.show()
		$Text_Layer/FullText.show()
		$Text_Layer/FullText.text = event
		if event == "Character Introductions":
			character_intro(0)
		elif event.substr(0, 6) == "Player":
			random_event_text = event
			random_event = true
			waiting_for_key = true
		elif event == "Fifth Player":
			player_generation(4)
			$".".move_child(players[4], 0)
			character_generation(players[4], party_level)
			$".".move_child(characters[4], 0)
			character_intro(4)
			$".".move_child($Table, 0)
		
func character_intro(index):
	char_intro_index = index
	character_intros = true
	waiting_for_key = true
	
func session_randomizer(session, number):
	if number == 5:
		session.append("Dungeon")
	else:
		var random_event_chance
		for i in range(4):
			random_event_chance = randi_range(0, 99)
			if random_event_chance >= 95 and not fifth_player and session != sessions[-1]:
				session.append("Fifth Player")
				random_events.append("Player 5 Increases")
				random_events.append("Player 5 Decreases")
				fifth_player = true
			elif random_event_chance >= 85:
				var random_event_index = randi_range(0, len(random_events) -1)
				session.append(random_events[random_event_index])
			else:
				session.append(["Combat", "RP", "Level Up"])

func player_generation(index):
	var player_index = randi_range(0, len(player_options) - 1)
	var player = player_options[player_index].instantiate()
	player_options.remove_at(player_index)
	$".".add_child(player)
	if index == 0:
		player.position = $Markers/Player1_Position.position
	elif index == 1:
		player.position = $Markers/Player2_Position.position
	elif index == 2:
		player.flip_h = true
		player.position = $Markers/Player3_Position.position
	elif index == 3:
		player.flip_h = true
		player.position = $Markers/Player4_Position.position
	elif index == 4:
		players[0].position.y += 100
		players[0].character.position.y -= 10
		players[1].position.y -= 30
		players[1].character.position.y -= 2
		player.position = $Markers/Player5_Position.position
	player.initialize()
	players.append(player)
	
func character_generation(player, level):
	var character_index = randi_range(0, len(character_options) - 1)
	var character = character_options[character_index].instantiate()
	player.add_child(character)
	player.character = character
	player.character.level = party_level
	if not character_dead:
		characters.append(character)
	else:
		characters[character_dead_index] = character
	if player.position.x < 800:
		character.position.x += 30
	else:
		character.flip_h = true
		character.position.x -= 30
	if fifth_player and player == players[-1]:
		character.position.y += 5
	else:
		character.position.y += 10
	character.initialize()
	character.hide()
	
func player_screen():
	player_screen_opened = true
	$Text_Layer.hide()
	$TextBackgrounds.hide()
	$PlayersScreen.show()
	#$PlayersScreen/Backgrounds.hide()
	var player_stats = [$PlayersScreen/Texts/Player1Stats, $PlayersScreen/Texts/Player2Stats, $PlayersScreen/Texts/Player3Stats, $PlayersScreen/Texts/Player4Stats]
	var portrait_positions = [$"PlayersScreen/Markers/Player 1", $"PlayersScreen/Markers/Player 2", $"PlayersScreen/Markers/Player 3", $"PlayersScreen/Markers/Player 4"]
	var portraits_backgrounds = [$PlayersScreen/Backgrounds/PlayerBackground1, $PlayersScreen/Backgrounds/PlayerBackground2, $PlayersScreen/Backgrounds/PlayerBackground3, $PlayersScreen/Backgrounds/PlayerBackground4]
	var bar_positions = [Vector2(475,320), Vector2(475,320), Vector2(475,320), Vector2(475,320)]
	if len(players) == 5:
		player_stats[0].hide()
		player_stats[1].hide()
		portraits_backgrounds[0].hide()
		portraits_backgrounds[1].hide()
		player_stats[0] = $"PlayersScreen/Texts/5Player1Stats"
		player_stats[1] = $"PlayersScreen/Texts/5Player2Stats"
		player_stats.append($"PlayersScreen/Texts/5Player5Stats")
		portrait_positions[0] = $"PlayersScreen/Markers/5Player 1"
		portrait_positions[1] = $"PlayersScreen/Markers/5Player 2"
		portrait_positions.append($"PlayersScreen/Markers/5Player 5")
		portraits_backgrounds[0] = $"PlayersScreen/Backgrounds/5PlayerBackground1"
		portraits_backgrounds[1] = $"PlayersScreen/Backgrounds/5PlayerBackground2"
		portraits_backgrounds.append($"PlayersScreen/Backgrounds/5PlayerBackground5")
		bar_positions[0] = Vector2(475,255)
		bar_positions[1] = Vector2(475,255)
		bar_positions.append(Vector2(475,255))
	for i in range(0, len(player_stats)):
		portraits_backgrounds[i].show()
		player_stats[i].show()
		player_stats[i].text = "Name: " + players[i].player_name + "\nInto RP: " + str(players[i].into_rp) + "\nCombat Lover: " + str(players[i].combat_lover)
		players[i].portrait.show()
		players[i].portrait.z_index = RenderingServer.CANVAS_ITEM_Z_MAX
		players[i].portrait.global_position = portrait_positions[i].global_position
		players[i].portrait.scale = Vector2(1.5, 1.5)
		players[i].portrait_bar.show()
		players[i].portrait_bar.scale = Vector2(0.5, 0.5)
		players[i].portrait_bar.global_position = player_stats[i].position + bar_positions[i]
		players[i].portrait_bar.size.x = 104
		players[i].portrait_bar.z_index = RenderingServer.CANVAS_ITEM_Z_MAX
	if len(players) == 5:
		players[0].portrait_bar.size.x = 80
		players[1].portrait_bar.size.x = 80
		players[4].portrait_bar.size.x = 80
		
func close_player_screen():
	player_screen_opened = false
	for i in range(0, len(players)):
		players[i].portrait.hide()
		players[i].portrait_bar.hide()
	$PlayersScreen.hide()
	$Text_Layer.show()
	$TextBackgrounds.show()
		
func combat_screen():
	player_screen_bool = false
	$TextBackgrounds/ChoiceTextBackground.hide()
	$Text_Layer/HBoxContainer.hide()
	player_screen_bool = false
	var enemy_options = ["Kobold", "Another Kobold"]
	var enemy_options_scenes = [kobold_scene, kobold_scene]
	$"CombatScreen/Backgrounds/CombatBackground".show()
	$CombatScreen/ButtonsLaye/HBoxContainer.show()
	$CombatScreen/Texts/PartyPowerLevel.show()
	var character_positions = [$CombatScreen/Markers/Character1, $CombatScreen/Markers/Character2, $CombatScreen/Markers/Character3, $CombatScreen/Markers/Character4]
	if len(players) == 5:
		character_positions.append($CombatScreen/Markers/Character5)
	party_power_level = 0
	for i in range(0, len(players)):
		party_power_level += players[i].character.power
		players[i].character.global_position = character_positions[i].position
		players[i].character.z_index = RenderingServer.CANVAS_ITEM_Z_MAX
		players[i].character.scale = Vector2(1,1)
		players[i].character.power_showcase.hide()
		if players[i].character.flip_h == true:
			players[i].character.flip_h = false
		if (i == 2 or i == 3) and players[i].character.special:
			players[i].character.offset.x = players[i].character.offset.x * -1
	for i in range(0, len(enemy_options)):
		enemy_buttons[i].text = enemy_options[i]
	enemy1 = enemy_options_scenes[0].instantiate()
	enemy2 = enemy_options_scenes[1].instantiate()
	#enemy3 = enemy_options_scenes[2].instantiate()
	#enemy4 = enemy_options_scenes[3].instantiate()
	$".".add_child(enemy1)
	$".".add_child(enemy2)
	$CombatScreen/Texts/PartyPowerLevel.text = str(party_power_level)
	if len(enemy_options) == 1:
		enemy1.hide()
		enemy_buttons[0].show()
		enemy_buttons[1].hide()
		enemy_buttons[2].hide()
		enemy_buttons[3].hide()
	elif len(enemy_options) == 2:
		enemy1.hide()
		enemy2.hide()
		enemy_buttons[0].show()
		enemy_buttons[1].show()
		enemy_buttons[2].hide()
		enemy_buttons[3].hide()
	elif len(enemy_options) == 3:
		enemy1.hide()
		enemy2.hide()
		enemy3.hide()
		enemy_buttons[0].show()
		enemy_buttons[1].show()
		enemy_buttons[2].show()
		enemy_buttons[3].hide()
	else:
		enemy1.hide()
		enemy2.hide()
		enemy3.hide()
		enemy4.hide()
		enemy_buttons[0].show()
		enemy_buttons[1].show()
		enemy_buttons[2].show()
		enemy_buttons[3].show()
	
func close_combat_screen(enemy):
	$"CombatScreen/Backgrounds/CombatBackground".hide()
	$CombatScreen/ButtonsLaye/HBoxContainer.hide()
	$CombatScreen/Texts/PartyPowerLevel.hide()
	$Table.z_index = RenderingServer.CANVAS_ITEM_Z_MIN
	enemy_buttons[0].hide()
	enemy_buttons[1].hide()
	enemy_buttons[2].hide()
	enemy_buttons[3].hide()
	for i in range(0, len(players)):
		if (i == 2 or i == 3) and players[i].character.special:
			players[i].character.offset.x = players[i].character.offset.x * -1
		players[i].character.power_showcase.show()
		players[i].character.z_index = RenderingServer.CANVAS_ITEM_Z_MIN
		players[i].character.scale = Vector2(0.5,0.5)
		if players[i].position.x < 800:
			players[i].character.global_position.x = players[i].position.x + 150
		else:
			players[i].character.flip_h = true
			players[i].character.global_position.x = players[i].position.x - 150
		if fifth_player and players[i] == players[-1]:
			players[i].character.global_position.y = players[i].position.y + 5
		else:
			players[i].character.global_position.y = players[i].position.y + 30
		if fifth_player and players[i] == players[0]:
			players[i].character.global_position.y = players[i].position.y - 15
	player_screen_bool = true
	post_combat_scene(enemy)
	
func post_combat_scene(enemy):
		enemy.show()
		enemy.scale = Vector2(3, 3)
		enemy.position = $Markers/Enemy_Position.position
		enemy_chosen = enemy
		$TextBackgrounds/FullTextBackground.show()
		$Text_Layer/FullText.show()
		$Text_Layer/FullText.text = "You chose to fight a " + enemy.enemy_name
		waiting_for_key = true
		end_combat = true

func dungeon_setup():
	dungeon_grid = [["", "", ""], ["", "", ""], ["", "", ""], ["", "", ""]]
	player_screen_bool = false
	$TextBackgrounds/FullTextBackground.hide()
	$Text_Layer/FullText.hide()
	$Session_Tracker.hide()
	$DungeonScreen/Texts/DungeonName.show()
	$DungeonScreen/Backgrounds/Grid.show()
	$DungeonScreen/Texts/DungeonName.text = "Kobold Lair"
	for i in range(len(players)):
		players[i].hide()
	generate_tiles()
	
func generate_tiles():
	tiles = []
	for i in range(len(tile_markers)):
		var tile = kobold_dungeon.instantiate()
		$".".add_child(tile)
		tiles.append(tile)
		tiles[i].initialize()
		tile.position = tile_markers[i].position
	tiles[0].hover.show()
	tiles[1].hover.hide()
	tiles[2].hover.hide()
	tiles[3].hover.hide()
	tile_index = 0
	tile_choosing = true
	waiting_for_key = true
	
func has_neighbour(x, y):
	var answer = false
	if x > 0 and dungeon_grid[x - 1][y] is not String:
		answer = true
	if x < 3 and dungeon_grid[x + 1][y] is not String:
		answer = true
	if y < 2 and dungeon_grid[x][y + 1] is not String:
		answer = true
	if y > 0 and dungeon_grid[x][y - 1] is not String:
		answer = true
	if dungeon_grid[x][y] is not String:
		answer = true
	return answer
	
func run_dungeon():
	var start
	previous_dungeon_room = []
	for x in range(len(dungeon_grid)):
		for y in range(len(dungeon_grid[x])):
			if dungeon_grid[x][y] is not String:
				dungeon_grid[x][y].scale = Vector2(0.25, 0.25)
				dungeon_grid[x][y].position = minimap_tiles[x][y].position
				if dungeon_grid[x][y].beginning:
					start = dungeon_grid[x][y]
	$TextBackgrounds/FullTextBackground.show()
	$Text_Layer/FullText.show()
	$Session_Tracker.show()
	$DungeonScreen/Texts/DungeonName.hide()
	$DungeonScreen/Backgrounds/Grid.hide()
	for i in range(len(players)):
		players[i].show()
	run_dungeon_room(start)

func run_dungeon_room(room):
	current_dungeon_room = room
	room.minimap.show()
	room.run()
	waiting_for_key = true
	next_dungeon_room = true
		
func next_room_finder():
	print(current_dungeon_room)
	print(previous_dungeon_room)
	var options = []
	if current_dungeon_room.x > 0 and dungeon_grid[current_dungeon_room.x - 1][current_dungeon_room.y] is not String:
		if dungeon_grid[current_dungeon_room.x - 1][current_dungeon_room.y] not in previous_dungeon_room:
			options.append(dungeon_grid[current_dungeon_room.x - 1][current_dungeon_room.y])
	if current_dungeon_room.x < 3 and dungeon_grid[current_dungeon_room.x + 1][current_dungeon_room.y] is not String:
		if dungeon_grid[current_dungeon_room.x + 1][current_dungeon_room.y] not in previous_dungeon_room:
			options.append(dungeon_grid[current_dungeon_room.x + 1][current_dungeon_room.y])
	if current_dungeon_room.y < 2 and dungeon_grid[current_dungeon_room.x][current_dungeon_room.y + 1] is not String:
		if dungeon_grid[current_dungeon_room.x][current_dungeon_room.y + 1] not in previous_dungeon_room:
			options.append(dungeon_grid[current_dungeon_room.x][current_dungeon_room.y + 1])
	if current_dungeon_room.y > 0 and dungeon_grid[current_dungeon_room.x][current_dungeon_room.y - 1] is not String:
		if dungeon_grid[current_dungeon_room.x][current_dungeon_room.y - 1] not in previous_dungeon_room:
			options.append(dungeon_grid[current_dungeon_room.x][current_dungeon_room.y - 1])
	if len(options) == 1:
		if current_dungeon_room not in previous_dungeon_room:
			previous_dungeon_room.append(current_dungeon_room)
		return options[0]
	elif len(options) > 1:
		var next_index = randi_range(0, len(options) - 1)
		if current_dungeon_room not in previous_dungeon_room:
			previous_dungeon_room.append(current_dungeon_room)
		return options[next_index]
	else:
		if len(previous_dungeon_room) == grids_placed:
			return "Done"
		else:
			if current_dungeon_room not in previous_dungeon_room:
				previous_dungeon_room.append(current_dungeon_room)
				current_dungeon_room = previous_dungeon_room[-2]
			else:
				var index_previous = previous_dungeon_room.find(current_dungeon_room)
				if index_previous != 0:
					index_previous = index_previous - len(previous_dungeon_room)
					current_dungeon_room = previous_dungeon_room[index_previous - 1]
			var room_returned = next_room_finder()
			return room_returned
		

func _on_enemies_1_pressed() -> void:
	close_combat_screen(enemy1)

func _on_enemies_1_mouse_entered() -> void:
	enemy1.flip_h = true
	enemy1.show()
	enemy1.position = $CombatScreen/Markers/Enemy.position
	enemy1.z_index = RenderingServer.CANVAS_ITEM_Z_MAX
	$CombatScreen/Texts/EnemyPowerLevel.show()
	$CombatScreen/Texts/EnemyPowerLevel.text = str(enemy1.power)

func _on_enemies_1_mouse_exited() -> void:
	enemy1.hide()
	$CombatScreen/Texts/EnemyPowerLevel.hide()


func _on_enemies_2_mouse_entered() -> void:
	enemy2.flip_h = true
	enemy2.show()
	enemy2.position = $CombatScreen/Markers/Enemy.position
	enemy2.z_index = RenderingServer.CANVAS_ITEM_Z_MAX
	$CombatScreen/Texts/EnemyPowerLevel.show()
	$CombatScreen/Texts/EnemyPowerLevel.text = str(enemy2.power)


func _on_enemies_2_mouse_exited() -> void:
	enemy2.hide()
	$CombatScreen/Texts/EnemyPowerLevel.hide()
