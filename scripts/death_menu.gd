extends Node2D

const HINT: Array[String] = [
	"You can survive if you go the other way.",
	"When the monster comes for you, sprint the other way.",
	"You can sprint (Shift).",
	"If you want to quit, you can pause the game instead of dying.",
	"You're only faster than the monster with Shift.",
	"The game actually starts the other way.",
	"LOL"
]

@onready var hint_label: Label = $ColorRect/Ui/MarginContainer/VBoxContainer/Label3

# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	Input.mouse_mode = Input.MOUSE_MODE_VISIBLE
	hint_label.set_text("- " + HINT.pick_random())


# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta: float) -> void:
	pass



func _on_exit_button_pressed() -> void:
	get_tree().change_scene_to_file("res://scenes/menu.tscn")

func _on_restart_buton_pressed() -> void:
	get_tree().change_scene_to_file("res://scenes/forest.tscn")
