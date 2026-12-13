extends RigidBody3D

var is_held = false
var target_position: Vector3
var target_rotation: Quaternion
var grab_local_point: Vector3
var grab_distance: float
var manual_rot: Quaternion = Quaternion.IDENTITY
@onready var camera: Camera3D = $"../../../Player/CameraPivot/Camera3D"

var spring_strength = 1000.0
var damping = 20.0

func interact(hit_point: Vector3, hold_distance: float):
	if not is_held:
		is_held = true
		grab_local_point = to_local(hit_point)
		grab_distance = hold_distance
		target_rotation = camera.global_basis.get_rotation_quaternion()
		manual_rot = Quaternion.IDENTITY
	else:
		is_held = false

func _physics_process(delta: float) -> void:
	if not is_held:
		return
		
	var desired_rot: Quaternion = (camera.global_basis.get_rotation_quaternion() * manual_rot).normalized()
	var current_point = to_global(grab_local_point)
	target_position = camera.global_position + (-camera.global_basis.z).normalized() * grab_distance
	var error = target_position - current_point
	var offset = current_point - global_position
	var point_velocity = linear_velocity + angular_velocity.cross(offset)
	var force = error * spring_strength - point_velocity * damping
	var rotation_step = Quaternion(-camera.global_basis.z.normalized(), deg_to_rad(5.0))
	var curren_rot := global_basis.get_rotation_quaternion().normalized()
	#target_rotation = rotation_step * target_rotation
	var diff := (desired_rot * current_rot)
	
	
	
	apply_force(force, offset)
	
