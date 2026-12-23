@tool
extends Node3D

@export var fence: PackedScene = preload("res://scenes/fence_simple.tscn")
@export var player_radius: float = 40.0 # MMm, shows the radius of player zone
@export var section_width: float = 1.0 # Don't exactly know but looks like this

@export var build: bool = false:
	set(val):
		if val:
			generate()
			build = false

# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	if get_child_count() == 0:
		generate()

# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta: float) -> void:
	pass


func generate():
	for child in get_children():
		child.queue_free()
	
	if not fence:
		return 
	
	var circumference = 2.0 * PI * player_radius
	var count: int = int(circumference / section_width)
	
	for i in range(count):
		var angle = i * (2.0 * PI / count)
		var pos: Vector3 = Vector3(cos(angle) * player_radius, 0, sin(angle) * player_radius)
		
		var f: Node3D = fence.instantiate()
		add_child(f)
		f.position = pos
		f.rotation.y = -angle + (PI / 2.0)


