extends CharacterBody3D

var speed : float = 5
const JUMP : float = 5
var camera_speed : float = 4
var lkm_is_pressed : bool = false
var held_object: Node = null

@onready var camera_pivot: Node3D = $CameraPivot
@onready var player_mesh: Node3D = $PlayerMesh
@onready var interact: RayCast3D = $CameraPivot/Camera3D/Interact



func _ready() -> void:
	Input.mouse_mode = Input.MOUSE_MODE_CAPTURED
	
func _process(_delta: float) -> void:
	pass


func _physics_process(delta: float) -> void:
	if Input.is_action_just_pressed("lkm"):
		
		if held_object == null:
			if interact.is_colliding():
				var object = interact.get_collider()
				if object.has_method('interact'):
					if object.is_in_group('interacts'):
						held_object = object
						var hit_point: Vector3 = interact.get_collision_point()
						var hold_distance: float = interact.global_position.distance_to(hit_point) 
						held_object.interact(hit_point, hold_distance)
		elif held_object != null:
				held_object.interact(Vector3.ZERO, 0.0)
				held_object = null
	
	
	if Input.is_action_just_pressed("esc"):
		if Input.mouse_mode == Input.MOUSE_MODE_VISIBLE:
			Input.mouse_mode = Input.MOUSE_MODE_CAPTURED
			camera_pivot.onoff()
		else:
			Input.mouse_mode = Input.MOUSE_MODE_VISIBLE
			camera_pivot.onoff()
			
	
	if not is_on_floor():
		velocity += get_gravity() * delta
		
	if Input.is_action_pressed('jump') and is_on_floor():
		velocity.y = JUMP
		
	var input_dir := Input.get_vector('left', 'right', 'up', 'down')
	var direction := camera_pivot.basis * Vector3(input_dir.x, 0.0, input_dir.y)
	
	direction.y = 0.0
	direction = direction.normalized()
	
		
	if Input.is_action_pressed('sprint') and speed<=8:
		speed = speed + 0.5
	else:
		speed = move_toward(speed, 5, 1)
		
	if direction:
		
		player_mesh.rotation.y = camera_pivot.rotation.y
		velocity.x = direction.x * speed
		velocity.z = direction.z * speed
	else:
		if is_on_floor():
			velocity.x = move_toward(velocity.x, 0.0, speed)
			velocity.z = move_toward(velocity.z, 0.0, speed)
		

		
		
	move_and_slide()
