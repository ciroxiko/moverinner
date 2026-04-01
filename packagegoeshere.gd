extends Node3D
var prompt_message = "[E] pack up?"
@export var model: Node3D
@export var box: RigidBody3D 
@onready var boxesofboxes = get_tree().get_nodes_in_group("pickable")
@onready var packagesofpackages = get_tree().get_nodes_in_group("packages")
var packagecheck = 14
@export var wherebox: bool = false
@export var enabled: bool = true
@onready var positionitstartsin = model.position.z

func _ready() -> void:
	if enabled == true:
		box.freeze = false
		model.hide()
		if wherebox == true:
			$Decal.hide()
	else:
		$Decal.hide()
		model.show()

#func _process(delta: float) -> void:
	#if packagecheck != 8:
		#if packagesofpackages[packagecheck] != null:
			#packagesofpackages[packagecheck].boxcheck()
		#packagecheck = 0

func boxcheck(): 
	if box == null:
		#model.position.z = positionitstartsin
		model.show()
		$Decal.hide()
		$GPUParticles3D.emitting = true
		$AudioStreamPlayer3D.pitch_scale = randf_range(1,1.5)
		$AudioStreamPlayer3D.play()
		await get_tree().create_timer(0.6).timeout
		$GPUParticles3D.emitting = false
	#else:
		#model.position.z = -100
#
#func nomorebox():
	#functional = false
func boxgetherenow():
	if enabled == false:
		box.position = model.global_position
		box.position.z = box.position.z - 3
		box.rotation = model.rotation
		model.position.z = -100
		position.z = -100
func _on_area_3d_body_entered(body: Node3D) -> void:
	if enabled == true:
		if body.is_in_group("pickable"):
			if body == box:
				box.queue_free()
				box = null
				if Settingsofsettings.currentphase == 2 and Settingsofsettings.levelitisasofnow == 5:
					Settingsofsettings.extratimeugot = 10
				if wherebox == true:
					get_tree().current_scene.find_child("whereboxhandler").foundbox()
					queue_free()
				boxcheck()
				
