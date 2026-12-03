extends "res://Scripts/characters.gd"


# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	pass # Replace with function body.


# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta: float) -> void:
	pass

func initialize():
	if $".".flip_h == true:
		$".".offset.x = $".".offset.x * -1
