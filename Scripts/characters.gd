extends Node2D

var MAX_HEALTH = 100

# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	pass # Replace with function body.


# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta: float) -> void:
	pass
	
func initialize():
	pass
	
var health: float = 100:
	set(value):
		health = value
		_update_progress_bar()
		
func _update_progress_bar():
	$ProgressBar.value = (health/MAX_HEALTH) * 100

func combat_scene():
	var damage_taken = randi_range(0, 100)
	health -= damage_taken
	if health > 100:
		health = 100
	elif health < 0:
		health = 0

func rp_scene():
	var damage_taken = randi_range(0, 100)
	health += damage_taken
	if health > 100:
		health = 100
	elif health < 0:
		health = 0
