extends MeshInstance3D

@export var map_size: float = 440.0
@export var subdivisions: int = 80 # Detalization
@export var height: float = 0.8

# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	generate()

# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta: float) -> void:
	pass

func generate() -> void:
	var plane: PlaneMesh = PlaneMesh.new()
	plane.size = Vector2(map_size, map_size)
	plane.subdivide_depth = subdivisions
	plane.subdivide_width = subdivisions
	
	var st: SurfaceTool = SurfaceTool.new()
	
	st.create_from(plane, 0)
	var array_mesh: ArrayMesh = st.commit()
	
	var md: MeshDataTool = MeshDataTool.new()
	md.create_from_surface(array_mesh, 0)
	
	var noise: FastNoiseLite = FastNoiseLite.new()
	noise.frequency = 0.02
	
	for i in range(md.get_vertex_count()):
		var v: Vector3 = md.get_vertex(i);
		v.y = noise.get_noise_2d(v.x, v.z) * height
		md.set_vertex(i, v)
	
	
	array_mesh.clear_surfaces()
	
	md.commit_to_surface(array_mesh)
	
	st.clear()
	st.create_from(array_mesh, 0)
	st.generate_normals()
	self.mesh = st.commit()
	
	create_trimesh_collision()