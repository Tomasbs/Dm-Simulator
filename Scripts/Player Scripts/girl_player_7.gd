extends "res://Scripts/players.gd"


# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	pass # Replace with function body.


# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta: float) -> void:
	pass

func initialize():
	portrait = $Portrait
	portrait_bar = $PortraitBar
	var name_index = randi_range(0, len(name_options) - 1)
	var rp_counter = randi_range(1, 5)
	var combat_counter = randi_range(1, 5)
	into_rp = rp_counter
	combat_lover = combat_counter
	player_name = name_options[name_index]
	$Name_Showcase.text = player_name
	if $".".flip_h == true:
		$Name_Showcase.position.x += 10 	
		$HUD_Background.position.x = $HUD_Background.position.x * -1 


func _on_area_2d_mouse_entered() -> void:
	open_hud()


func _on_area_2d_mouse_exited() -> void:
	close_hud()
