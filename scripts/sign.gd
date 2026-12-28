@tool 
extends Node3D

@onready var label: Label3D = $Label3D

@export_multiline var text: String = "Hello my good friend":
	set(value):
		text = value
		if is_node_ready():
			$Label3D.text = text

# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	label.set_text(text)


# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta: float) -> void:
	pass
