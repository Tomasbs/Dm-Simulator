extends Node2D

var MAX_SATISFACTION = 100
var name_options : Array = ["Tomás", "Eduarda", "Gabriela", "Gabrielle", "Luiz Felipe", "Luis Daniel", "José", "Pedro", "Daniel", "Lucas"]
var player_name : String 
var into_rp: int
var combat_lover: int
var character
var quit = false
var portrait
var portrait_bar

# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	pass # Replace with function body.


# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta: float) -> void:
	pass
	
func initialize():
	portrait = $Portrait
	portrait_bar = $PortraitBar
	var name_index = randi_range(1, len(name_options) - 1)
	var rp_counter = randi_range(-5 , 5)
	var combat_counter = randi_range(-5, 5)
	while rp_counter <= 0 and combat_counter <= 0:
		rp_counter = randi_range(-5 , 5)
		combat_counter = randi_range(-5, 5) 
	into_rp = rp_counter
	combat_lover = combat_counter
	player_name = name_options[name_index]
	$Name_Showcase.text = player_name
	if $".".flip_h == true:
		$HUD_Background.position.x = $HUD_Background.position.x * -1 	
	
func open_hud():
	$HUD_Background.show()
	$HUD_Background/HUD_Text.show()
	$HUD_Background/HUD_Text.text = "Into RP: " + str(into_rp) + "\nCombat Lover: " + str(combat_lover) 
	
func close_hud():
	$HUD_Background.hide()
	$HUD_Background/HUD_Text.hide()
	
var satisfaction: float = 100:
	set(value):
		satisfaction = value
		_update_progress_bar()

func _update_progress_bar():
	$ProgressBar.value = (satisfaction/MAX_SATISFACTION) * 100
	$PortraitBar.value = (satisfaction/MAX_SATISFACTION) * 100
	
func quitting():
	quit = true
	character.hide()
	$ProgressBar.hide()
	while $VisibleOnScreenNotifier2D.is_on_screen():
		$".".position.y -= 5
		await get_tree().create_timer(0.01).timeout
		
	
func combat_scene(party_power, enemy_power):
	if quit == false:
		satisfaction += combat_lover * 10
		if satisfaction > 100:
			satisfaction = 100
		elif satisfaction <= 0:
			satisfaction = 0
			quitting()
		character.combat_scene(party_power, enemy_power)
	
func rp_scene():
	if quit == false:
		satisfaction += into_rp * 10
		if satisfaction > 100:
			satisfaction = 100
		elif satisfaction <= 0:
			satisfaction = 0
			quitting()
		character.rp_scene()
