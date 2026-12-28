extends Node3D 


# 
# Hi there, whoever you are reading this. It is currently
# December 27th 2026. I am cleaning it now.
#
# there aren't a lot of comments because a) i was too burnt out
# to clean it when i finished it a year ago, and b) I had a lot
# of help from AI. Not entirely vibecoded,  but bluntly I did use 
# it a lot since I hadn't learned vectors in the mathematical sense 
# when I was writing this project (time is fast!))
#
# I wouldn't bother trying to understand it through just reading
# the scripts. Either have an AI parse it, or ask me about a 
# specific part of the project. I remember generally how it works,
# but the intricate stuff - don't remember much :(
#
# I really had fun with this. And I hope it works for you if you
# try to compile it and try it out.
#

var m_interfaceVr : XRInterface
var m_transformVr : Transform3D

var user_node : Node3D
var projectile_node : Node3D
var ball : RigidBody3D
var tablet : Node3D

var stored_linear_velocity: Vector3 = Vector3.ZERO
var stored_angular_velocity: Vector3 = Vector3.ZERO
var stored_gravity_scale: float = 1.0
var stored_position: Vector3 = Vector3.ZERO
var is_time_paused: bool = false
var is_transitioning: bool = false


func _ready():
	initializeInterfaces()
	initialize_references()
	
	
# Default init function, dunno what it does.
func initializeInterfaces():
	m_interfaceVr = XRServer.find_interface("OpenXR")
	if m_interfaceVr and m_interfaceVr.is_initialized():
		DisplayServer.window_set_vsync_mode(DisplayServer.VSYNC_DISABLED)
		get_viewport().use_xr = true
		m_transformVr = XRServer.get_hmd_transform()
		m_interfaceVr.pose_recentered.connect(processOpenXrPoseRecentered)

func processOpenXrPoseRecentered():
	XRServer.center_on_hmd(XRServer.RESET_BUT_KEEP_TILT, true)

func initialize_references():
	user_node = get_node("user")
	projectile_node = get_node("projectile")
	ball = projectile_node.get_node("Ball")
	tablet = get_node("tablet")
		
	var xr_origin = user_node.get_node("Controller")
	xr_origin.connect("time_toggled_signal", Callable(self, "_on_time_control_pressed"))
	xr_origin.connect("teleport_ball_signal", Callable(self, "on_ball_teleport_called"))
	xr_origin.connect("teleport_tablet_signal", Callable(self, "on_tablet_teleport_called"))

func on_ball_teleport_called(right_hand_pos : Vector3):
	var new_ball_pos = right_hand_pos
	new_ball_pos.y += 0.1
	ball.linear_velocity = Vector3.ZERO
	ball.angular_velocity = Vector3.ZERO
	ball.global_position = new_ball_pos
	

func on_tablet_teleport_called(left_hand_pos : Vector3, left_hand_basis : Basis):
	var pickable = tablet.get_node("PickableObject")
	
	if pickable:
		var camera = user_node.get_node("Controller/Camera")
		
		var tablet_basis = Basis()
		
		var to_camera = (camera.global_position - left_hand_pos).normalized()
		
		tablet_basis.y = left_hand_basis.y
		
		# The tablet's "forward" (negative Z) should point toward the camera
		# Project to_camera onto the plane perpendicular to the hand's up direction
		var forward = to_camera - to_camera.dot(tablet_basis.y) * tablet_basis.y
		if forward.length() > 0.01:
			forward = forward.normalized()
			tablet_basis.z = -forward
		else:
			tablet_basis.z = -left_hand_basis.z
		
		tablet_basis.x = tablet_basis.y.cross(tablet_basis.z).normalized()
		
		tablet_basis.z = tablet_basis.x.cross(tablet_basis.y).normalized()
		
		var rotation_adjustment = Basis(Vector3.UP, PI/2)
		tablet_basis = tablet_basis * rotation_adjustment
		
		var offset_position = left_hand_pos + tablet_basis.z * -0.19 + tablet_basis.x * 0.07
		
		pickable.global_basis = tablet_basis
		pickable.global_position = offset_position
		
		pickable.linear_velocity = Vector3.ZERO
		pickable.angular_velocity = Vector3.ZERO

func _process(_delta: float) -> void:
	if is_time_paused and ball and ball.is_picked_up():
		stored_position = ball.global_position

func _on_time_control_pressed(is_paused: bool):
	# Prevent overlapping pause/unpause operations
	if is_transitioning:
		return
	
	is_transitioning = true
	is_time_paused = is_paused
	
	if projectile_node:
		projectile_node.is_paused = is_paused
	
	if ball:
		if is_paused:
			var current_pos = ball.global_position
			var current_vel = ball.linear_velocity
			
			stored_linear_velocity = current_vel
			stored_angular_velocity = ball.angular_velocity
			stored_gravity_scale = ball.gravity_scale
			stored_position = current_pos
			
			if projectile_node:
				projectile_node.frozen_velocity = current_vel
			
			ball.freeze = true
			ball.gravity_scale = 0.0
			ball.linear_velocity = Vector3.ZERO
			ball.angular_velocity = Vector3.ZERO
			
			ball.global_position = current_pos
			
		else:
			ball.global_position = stored_position
			
			ball.freeze = false
			ball.gravity_scale = stored_gravity_scale
			
			ball.linear_velocity = Vector3.ZERO
			ball.angular_velocity = Vector3.ZERO
			
			# Wait for physics to settle
			await get_tree().physics_frame
			
			ball.linear_velocity = stored_linear_velocity
			ball.angular_velocity = stored_angular_velocity
	
	is_transitioning = false
