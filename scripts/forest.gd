extends Node3D

@onready var pause_menu = $PauseMenu

# Ooh be ready now would be all this from scene in code to change

# Log Large

@onready var log1: Node3D = $Decorations/LogLarge/log1  # Well now i should make Node3D type everywhere
@onready var log2: Node3D = $Decorations/LogLarge/log2
@onready var log3: Node3D = $Decorations/LogLarge/log3
@onready var log4: Node3D = $Decorations/LogLarge/log4

# Campfire

@onready var campfire1: Node3D = $Decorations/Campfire/campfire1
@onready var campfire2: Node3D = $Decorations/Campfire/campfire2
@onready var campfire3: Node3D = $Decorations/Campfire/campfire3
@onready var campfire4: Node3D = $Decorations/Campfire/campfire4

# Sign 

@onready var stump1: Node3D = $Decorations/Stump/stump1
@onready var stump2: Node3D = $Decorations/Stump/stump2
@onready var stump3: Node3D = $Decorations/Stump/stump3
@onready var stump4: Node3D = $Decorations/Stump/stump4
@onready var stump5: Node3D = $Decorations/Stump/stump5
@onready var stump6: Node3D = $Decorations/Stump/stump6

# Stamp (don't ask what wrong)

@onready var sign1: Node3D = $Decorations/Sign/sign1
@onready var sign2: Node3D = $Decorations/Sign/sign2
@onready var sign3: Node3D = $Decorations/Sign/sign3
@onready var sign4: Node3D = $Decorations/Sign/sign4
@onready var sign5: Node3D = $Decorations/Sign/sign5
@onready var sign6: Node3D = $Decorations/Sign/sign6
@onready var sign7: Node3D = $Decorations/Sign/sign7
@onready var sign8: Node3D = $Decorations/Sign/sign8

# Bed

@onready var bed1: Node3D = $Decorations/Bed/bed1
@onready var bed2: Node3D = $Decorations/Bed/bed2

# LogStack

@onready var log_stack1: Node3D = $Decorations/LogStack/log1
@onready var log_stack2: Node3D = $Decorations/LogStack/log2

# Fences  (my favorite)

@onready var fence1: Node3D = $Decorations/Fences/fence1
@onready var fence2: Node3D = $Decorations/Fences/fence2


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
