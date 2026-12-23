extends CharacterBody3D

var bob_time: float = 0.0

const BOB_FREQ: float = 1.2
const BOB_AMP: float = 0.3
const SPEED: float = 5.0
const SPRINT_SPEED: float = 10.0
const JUMP_VELOCITY: float = 4.5

const SENSIVITY: float = 0.0025

@onready var flashlight: Node3D = $Head/SpotLight3D
@onready var head: Node3D = $Head 
@onready var flashlight_obg: Node3D = $Head/Flashlight

func _input(event: InputEvent) -> void:
	Input.mouse_mode = Input.MOUSE_MODE_CAPTURED

func _unhandled_input(event: InputEvent) -> void:
	if event is InputEventMouseButton and event.pressed:
		Input.mouse_mode = Input.MOUSE_MODE_CAPTURED
	elif event.is_action_pressed("ui_cancel"):
		Input.mouse_mode = Input.MOUSE_MODE_VISIBLE
	elif event is InputEventMouseMotion and Input.mouse_mode == Input.MOUSE_MODE_CAPTURED:
		rotate_y(-event.relative.x * SENSIVITY)
		head.rotate_x(-event.relative.y * SENSIVITY)
		head.rotation.x = clamp(head.rotation.x, deg_to_rad(-80), deg_to_rad(80))
	
	if event.is_action_pressed("toggle_flashlight"):
		flashlight.visible = not flashlight.visible
	

func _physics_process(delta: float) -> void:
	var speed: float = SPRINT_SPEED if Input.is_action_pressed("sprint") else SPEED
	# Add the gravity.
	if not is_on_floor():
		velocity += get_gravity() * delta

	# Handle jump.
	if Input.is_action_just_pressed("jump") and is_on_floor():
		velocity.y = JUMP_VELOCITY

	# Get the input direction and handle the movement/deceleration.
	# As good practice, you should replace UI actions with custom gameplay actions.
	var input_dir := Input.get_vector("left", "right", "up", "down")
	var direction := (transform.basis * Vector3(input_dir.x, 0, input_dir.y)).normalized()
	
	if direction != Vector3.ZERO and is_on_floor():
		bob_time += delta * speed * (1.4 if Input.is_action_pressed("sprint") else 1.0) 
	if direction:
		velocity.x = direction.x * speed
		velocity.z = direction.z * speed
	else:
		velocity.x = move_toward(velocity.x, 0, speed)
		velocity.z = move_toward(velocity.z, 0, speed)
	
	head.position.y = 1.6 + sin(bob_time * BOB_FREQ) * BOB_AMP
	
	move_and_slide()
