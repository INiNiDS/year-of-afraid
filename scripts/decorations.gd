@tool
extends Node3D

@export var big_radius: float = 178.0
@export var small_radius: float = 162.0
@export var old_big_radius: float = 200.0
@export var old_small_radius: float = 160.0


@export var run: bool = false:
	set(val):
		if val:
			generate()
			run = false

# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	pass

# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta: float) -> void:
	pass

func generate() -> void:
	for child2 in get_children():
		for child in child2.get_children(): 
			var pos_2d: Vector2 = Vector2(child.position.x, child.position.z) # If you know we don't need y to make decorations a bit smaller
			var cr: float = pos_2d.length()
			if cr < 1.0:
				continue
			
			var newr = clamp(remap(cr, old_small_radius, old_big_radius, small_radius, big_radius), small_radius, big_radius)
			
			var new_pos = pos_2d.normalized() * newr
			child.position.x = new_pos.x
			child.position.z = new_pos.y
		
