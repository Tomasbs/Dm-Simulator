extends "res://Scripts/characters.gd"


# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	pass # Replace with function body.


# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta: float) -> void:
	pass

func initialize():
	special = true
	power_showcase = $Power_Showcase
	power = level * health
	$Power_Showcase.text = str(power)
	if $".".flip_h == true:
		$".".offset.x = $".".offset.x * -1
		$Power_Showcase.position.x = $Power_Showcase.position.x * -1
		$Power_Showcase.position.x -= 12
