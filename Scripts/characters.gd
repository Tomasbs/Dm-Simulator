extends Node2D

var MAX_HEALTH = 100
var level = 1
var power
var dead = false
var power_showcase
var special


# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	pass
	
# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta: float) -> void:
	pass
	
func initialize():
	special = false
	power_showcase = $Power_Showcase
	power = level * health
	$Power_Showcase.text = str(power)
	if $".".flip_h == true:
		$Power_Showcase.position.x = $Power_Showcase.position.x * -1
		$Power_Showcase.position.x -= 12
	
var health: float = 100:
	set(value):
		health = value
		_update_progress_bar()
		
func _update_progress_bar():
	$ProgressBar.value = (health/MAX_HEALTH) * 100
	
func update_power():
	power = level * health
	if power > MAX_HEALTH * level:
		power = MAX_HEALTH * level
	elif power < 0:
		power = 0
	$Power_Showcase.text = str(power)

func combat_scene(party_power, enemy_power):
	var damage_taken = randi_range(10, 50)
	if dead == false:
		health -= damage_taken + (enemy_power - party_power)/10
		update_power()
		if health < 0:
			dead = true
			$".".animation = "Death"
			$"..".satisfaction -= 50
			if $"..".satisfaction <= 0:
				$"..".quitting()
			health = 0

func rp_scene():
	var damage_taken = randi_range(15, 45)
	if dead == false:
		health += damage_taken
		update_power()
		if health > 100:
			health = 100
