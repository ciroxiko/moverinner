extends CharacterBody3D
@onready var ray_cast_3d: = $neck/Camera3D/interactray
@onready var interactray = $neck/Camera3D/interactray
@onready var hand = $neck/Camera3D/interactray/hand
@onready var heightme =  $sizeofya.scale.y
@onready var ammountofhurty = 0
var playwon: bool = false
var knockback_resistance= 3
var previousojbect
var holddinbox = false
var crouchingrn = false
@onready var camerathingy: = $neck/Camera3D
@onready var neck: = $neck
var slidin = false
var realodin = false
#var canreaload = true
const fovnormal: float = 75
const fovrun: float = 2
const fovslide: float = 120
const fovaim: float = -4
var SPEED
const runnyrunny: = 14.0
const walkywalky: = 6.0
var can_die: bool = true
const JUMP_VELOCITY: = 8.4
var gravity: float = ProjectSettings.get_setting("physics/3d/default_gravity")
var MOUSE_SENS = Settingsofsettings.mousesens
@export var disabled = false
func _ready():
	if disabled == false:
		$Sprite2D3.show()
		$transition.play("transition_2")
	else:
		$TIMER.hide()
	$AudioStreamPlayer.play()
	Input.mouse_mode = Input.MOUSE_MODE_CAPTURED
	get_tree().paused = false

func _input(event):
	if Input.get_mouse_mode() == Input.MOUSE_MODE_CAPTURED:
		if event is InputEventMouseMotion:
			neck.rotate_y(-event.relative.x *MOUSE_SENS)
			camerathingy.rotate_x(-event.relative.y * MOUSE_SENS)
			camerathingy.rotation.x = clamp(camerathingy.rotation.x, deg_to_rad(-80), deg_to_rad(90))
	if Input.is_action_just_pressed("exit"):
		$AudioStreamPlayer2.play()
		get_tree().paused = true
		#can_shoot = false
		$pausemenu.show()
		$pausemenu/AnimationPlayer.play("new_animation")
		$pausemenu/TextureRect2/AnimatedSprite2D.play("default")
		Input.mouse_mode = Input.MOUSE_MODE_VISIBLE
	#if dead:
		#return
	if Input.is_action_pressed("crouchey"):
		$sizeofya.scale.y = 0.5
		crouchingrn = true
	else:
		$sizeofya.scale.y = 1
		crouchingrn = false
	#if Input.is_action_pressed("aim") == true:
		#$neck/Camera3D.fov = 60
	#else:
		#$neck/Camera3D.fov = 75

func knockback(k: Knockback):
	print("knockback")
	velocity += (global_transform.origin - k.knockback_origin).normalized() * k.knockback_force
	velocity.y += k.knockback_force/knockback_resistance

func _physics_process(delta):
	if not is_on_floor():
		if Input.is_action_just_pressed("crouchey"):
			velocity.y -= gravity * delta *100
		else:
			velocity.y -= gravity * delta *2
	if Input.is_action_pressed("jump") and is_on_floor():
		velocity.y = JUMP_VELOCITY
	if Input.is_action_pressed("run"):
		if Input.is_action_pressed("crouchey"):
			SPEED = runnyrunny *1.5
		else:
			SPEED = runnyrunny
	else:
		SPEED = walkywalky
	var input_dir = Input.get_vector("move_left", "move_right", "move_forwards", "move_backwards")
	var direction = (neck.transform.basis * Vector3(input_dir.x, 0, input_dir.y)).normalized()
	if is_on_floor():
		if direction:
			velocity.x = direction.x * SPEED
			velocity.z = direction.z * SPEED
			#fix animations, THEY SUCK AND ARE BROKEN!
		else:
			velocity.x = lerp(velocity.x, velocity.x * 0, delta * 7)
			velocity.z = lerp(velocity.z, velocity.z * 0, delta * 7)
	else:
		velocity.x = lerp(velocity.x, velocity.x * 0, delta * 0.4) + direction.x / 5.5
		velocity.z = lerp(velocity.z, velocity.z * 0, delta * 0.4) + direction.z / 5.5
	var velocity_clamped = clamp(velocity.length(), 0.5, walkywalky * 0)
	#var target_fov = fovnormal + fovrun * velocity_clamped
	#if Input.is_action_pressed("aim"):
		#camerathingy.fov = 48
	#else:
		#camerathingy.fov = lerp(camerathingy.fov, target_fov, delta * 1.0)
	move_and_slide()

func _process(delta: float) -> void:
	if Settingsofsettings.left == true:
		if playwon == false:
			Input.mouse_mode = Input.MOUSE_MODE_VISIBLE
			$AnimationPlayer.play("won")
			get_tree().paused = true
			playwon = true
	if Input.is_action_just_pressed("bat"):
		$neck/Camera3D/AnimatedSprite3D.play("default")
	var object = interactray.get_collider()
	if interactray.is_colliding():
		if interactray.get_collider() != null:
			if object.is_in_group("pickable"):
				$Control/Sprite2D.frame = 1
				if Input.is_action_pressed("bat") == false:
					if Input.is_action_pressed("pickyupy"):
						$Control/Sprite2D.frame = 0
						
						if previousojbect == null:
							previousojbect = object
							if object.CHALLENGE_item == false:
								$neck/Camera3D/Box/Label3D.text = object.texty
								$neck/Camera3D/Box/Sprite3D2.texture = object.texture
								object.hide()
								$neck/Camera3D/Box.show()
							else:
								object.isusedinlevel = true
								$neck/Camera3D/Box2/Label3D.text = object.texty
								$neck/Camera3D/Box2/Sprite3D.texture = object.texture
								object.hide()
								$neck/Camera3D/Box2.show()
							#$thethingys/hud/PacifistBase/AnimatedSprite2D.frame = 2
							object.freeze = true
							object.collision_layer = 8
							object.global_position = hand.global_position
							object.linear_velocity = Vector3(0.1,3,0.1)
							object.global_rotation = hand.global_rotation
							#figure out EXPLODING BARRELS AND TOSSSING MECHANIC!!
					else:
						
						#$thethingys/hud/PacifistBase/AnimatedSprite2D.frame = 0
						object.collision_layer = 3
				if Input.is_action_just_pressed("bat"):
					#$neck/Camera3D/AnimatedSprite3D.play("default")
					$neck/Camera3D/AnimatedSprite3D/AudioStreamPlayer2D.play()
					#$thethingys/hud/PacifistBase/AnimatedSprite2D.frame = 0
					object.collision_layer = 3
					#$thethingys/hud/GunBase/bat/hit.play()
					#$thethingys/hud/GunBase/bat.frame = 1
					var knockbacky = Vector3(-self.global_position.x + object.global_position.x,-self.global_position.y + object.global_position.y,-self.global_position.z + object.global_position.z)
					object.apply_central_impulse(knockbacky * 35)
					#FIX THE DAMN PUSH THING!!!!!!! GRAHHHHH
			else:
				$Control/Sprite2D.frame = 0
			if object.is_in_group("COWS"):
				if Input.is_action_just_pressed("bat"):
					if object.has_method("moo"):
						object.moo()
					#$neck/Camera3D/AnimatedSprite3D.play("default")
					$neck/Camera3D/AnimatedSprite3D/AudioStreamPlayer2D.play()
					#$thethingys/hud/PacifistBase/AnimatedSprite2D.frame = 0
					object.collision_layer = 3
					#$thethingys/hud/GunBase/bat/hit.play()
					#$thethingys/hud/GunBase/bat.frame = 1
					var knockbacky = Vector3(-self.global_position.x + object.global_position.x,-self.global_position.y + object.global_position.y,-self.global_position.z + object.global_position.z)
					object.apply_central_impulse(knockbacky * 35)
		else:
			$Control/Sprite2D.frame = 0
	else:
		$Control/Sprite2D.frame = 0
	if Input.is_mouse_button_pressed(MOUSE_BUTTON_LEFT):
		if previousojbect != null:
			previousojbect.show()
			$neck/Camera3D/Box.hide()
			$neck/Camera3D/Box2.hide()
			previousojbect.freeze = false
			previousojbect.collision_layer = 3
			previousojbect.global_position = hand.global_position
			previousojbect.linear_velocity = Vector3(0.1,3,0.1)
			previousojbect.global_rotation = hand.global_rotation
			var knockbacky = Vector3(-self.global_position.x + previousojbect.global_position.x,-self.global_position.y + previousojbect.global_position.y,-self.global_position.z + previousojbect.global_position.z)
			previousojbect.apply_central_impulse(knockbacky * 20)
			previousojbect = null
			#else:
				#$thethingys/hud/GunBase/bat.frame = 0
	if Input.is_mouse_button_pressed(MOUSE_BUTTON_RIGHT):
		if previousojbect != null:
			previousojbect.show()
			$neck/Camera3D/Box.hide()
			$neck/Camera3D/Box2.hide()
			previousojbect.freeze = false
			previousojbect.collision_layer = 3
			previousojbect.global_position = hand.global_position
			previousojbect.linear_velocity = Vector3(0.1,0.1,0.1)
			previousojbect.global_rotation = hand.global_rotation
			var knockbacky = Vector3(-self.global_position.x + previousojbect.global_position.x,-self.global_position.y + previousojbect.global_position.y,-self.global_position.z + previousojbect.global_position.z)
			previousojbect.apply_central_impulse(knockbacky * 1)
			previousojbect = null
			#else:
				#$thethingys/hud/GunBase/bat.frame = 0
	#else:
		#$thethingys/hud/PacifistBase/AnimatedSprite2D.frame = 0

#
#func _on_texture_button_pressed() -> void:
	#get_tree().change_scene_to_file.call_deferred("res://levels/scorescreen.tscn")


func _on_volume_4_value_changed(value: float) -> void:
	MOUSE_SENS = Settingsofsettings.mousesens
