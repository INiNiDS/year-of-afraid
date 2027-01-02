extends CharacterBody3D

@onready var ray: RayCast3D = $RayCast3D
@onready var player: CharacterBody3D = $"../Player"
@onready var animation: AnimationPlayer = $Imp2/AnimationPlayer

const SPEED: float = 7.5

func _physics_process(delta: float) -> void:
	if global_position.distance_to(player.global_position) <= 30:
		ray.target_position = ray.to_local(player.global_position)
		ray.force_raycast_update()
		if ray.is_colliding() and ray.get_collider() == player:
			look_at(Vector3(player.global_position.x, global_position.y, player.global_position.z))
			animation.play("Unarmed Walk Forward/mixamo_com")
			var direction := Vector3((player.global_position.x - global_position.x), 0, (player.global_position.z - global_position.z)).normalized()
			velocity.x = direction.x * SPEED
			velocity.z = direction.z * SPEED
		else:
			velocity.x = 0.0
			velocity.z = 0.0
			animation.play("Silly Dancing/mixamo_com")
	else:
		velocity.x = 0.0
		velocity.z = 0.0
		animation.play("Silly Dancing/mixamo_com")

	if not is_on_floor():
		velocity += get_gravity() * delta
	
	move_and_slide()

func _on_kill_zone_body_entered(body: Node3D) -> void:
	if body.name == "Player":
		get_tree().change_scene_to_file("res://scenes/death_menu.tscn")
