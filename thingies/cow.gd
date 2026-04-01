extends RigidBody3D
@onready var thingytofollow: Vector3
@onready var selfpos = global_position
@export var on: bool = true
var velocity = 0.2
var wheretogo
var kicked:bool = false
var originalposition
var originalrotation
func _ready() -> void:
	if get_tree().current_scene.name == "cowsmad":
		originalposition = position
		originalrotation = rotation
		thingytofollow = $"../../../Bomb2".position
		
func _process(delta: float) -> void:
	if on == true:
		if kicked == false:
			freeze = false
			selfpos = global_position
			if selfpos.distance_squared_to(thingytofollow):
				if selfpos.x >= 0:
					wheretogo = selfpos - thingytofollow
					linear_velocity.x = -wheretogo.x * velocity
				else:
					wheretogo = selfpos - thingytofollow
					linear_velocity.x = -wheretogo.x * velocity
					
				if selfpos.z >= 0:
					wheretogo = selfpos - thingytofollow
					linear_velocity.z = wheretogo.z * velocity
				else:
					wheretogo = -selfpos + thingytofollow
					linear_velocity.z = wheretogo.z * velocity
		else:
			await get_tree().create_timer(4).timeout
			freeze = true
			hide()
			position = originalposition
			rotation = originalrotation
			on = false
		
		
		

# Called when the node enters the scene tree for the first time.
	#if movin:delta	#global_posiq$"../../Bomb".rotation

	#if global_position == bombthingy:
		#movin = false


# Called every frame. 'delta' is the elapsed time since the previous frame.
func moo():
	kicked = true
	$AudioStreamPlayer3D.pitch_scale = randf_range(0.80,1.5)
	$AudioStreamPlayer3D.play()
