extends Node3D

@onready var pause_menu = $PauseMenu

@onready var zone1_decor: Node3D = $Decorations/Zone1
@onready var zone2_decor: Node3D = $Decorations/Zone2
@onready var zone3_decor: Node3D = $Decorations/Zone3
@onready var zone4_decor: Node3D = $Decorations/Zone4


# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	pass  # Replace with function body.


# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta: float) -> void:
	pass

func _input(event: InputEvent) -> void:
	if event.is_action_pressed("pause"):
		get_tree().paused = not get_tree().paused
		pause_menu.visible = get_tree().paused
		if get_tree().paused:
			Input.mouse_mode = Input.MOUSE_MODE_VISIBLE
		else:
			Input.mouse_mode = Input.MOUSE_MODE_CAPTURED



func _on_zone_4_body_entered(body: Node3D) -> void:
	if body.name == "Player":
		print("Player in zone 4")
	else:
		print("Something else in zone 4")


func _on_zone_3_body_entered(body: Node3D) -> void:
	if body.name == "Player":
		print("Player in zone 3")
	else:
		print("Something else in zone 3")


func _on_zone_2_body_entered(body: Node3D) -> void:
	if body.name == "Player":
		print("Player in zone 2")
	else:
		print("Something else in zone 2")

func _on_zone_1_body_entered(body: Node3D) -> void:
	if body.name == "Player":
		print("Player in zone 1")
	else:
		print("Something else in zone 1")
