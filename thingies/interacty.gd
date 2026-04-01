extends RayCast3D
@onready var player : CharacterBody3D = get_tree().get_first_node_in_group("player")
@onready var prompt = $prompt
var worldenviroirment = self
var climbin = false

func _ready():
	print(get_tree().current_scene.name)
	add_exception(owner)
@warning_ignore("unused_parameter")
func _process(delta):
	if is_colliding():
		var _detected = get_collider()
@warning_ignore("unused_parameter")
func _physics_process(delta):
	if Settingsofsettings.won == true:
		if is_colliding():
			if get_collider().owner.is_in_group("interactables"):
				var detected = get_collider().owner
				if detected.workin == false:
					prompt.text = detected.prompt_message
				if Input.is_action_just_pressed("interacty"):
					if Settingsofsettings.won == true:
						Settingsofsettings.COMITMENT = true
					prompt.text = ""
					detected.workin = true
				
				#elif detected.prompt_action == "doortohq":
					#if Input.is_action_just_pressed("interacty"):
						#owner.global_position = detected.tp
						#print(owner.owner.find_child("upperfloor"))
						#if owner.owner.find_child("upperfloor") != null:
							#owner.owner.find_child("upperfloor").queue_free()
						#print(owner.global_position)
						#print(detected.tp)
				#elif detected.prompt_action == "doortut":
					#if Input.is_action_just_pressed("interacty"):
						#get_tree().current_scene.get_child(1).play("opensesame")
			else:
				prompt.text = ""
		else:
			prompt.text = ""
	if get_tree().current_scene.name == "packitupfellas":
		if is_colliding():
			if get_collider().owner.is_in_group("packages"):
				var detected = get_collider().owner
				prompt.text = detected.prompt_message
				if Input.is_action_just_pressed("interacty"):
					detected.boxgetherenow()
					prompt.text = ""
			else:
				prompt.text = ""
		else:
			prompt.text = ""
	if get_tree().current_scene.name == "exploddahouse":
		if is_colliding():
			if get_collider().owner.is_in_group("tnt"):
				var detected = get_collider().owner
				prompt.text = detected.prompt_message
				if Input.is_action_just_pressed("interacty"):
					detected.explodNOW()
					prompt.text = ""
			else:
				prompt.text = ""
		else:
			prompt.text = ""
