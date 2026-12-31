extends Node2D
var hover
var minimap
var beginning = false
var x
var y
var text = "This is a Dungeon Room"

# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	pass
	
# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta: float) -> void:
	pass
	
func initialize():
	hover = $Hover
	minimap = $MinimapBackground
	
func run():
	$"../Text_Layer/FullText".text = text
