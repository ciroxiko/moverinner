extends Control
@onready var mebuttonofmute = $ScrollContainer/MarginContainer/VBoxContainer/HBoxContainer/mutebox
@onready var mebuttonoffull = $ScrollContainer/MarginContainer/VBoxContainer/HBoxContainer2/fullbox
@onready var whichtomute = $ScrollContainer/MarginContainer/VBoxContainer/HBoxContainer/whichtomute
var senssiblbitee = 16363.6364
@onready var sensivilitymultiplier = TAU / senssiblbitee
var choiceofmute = [0,0,0]
@onready var whichtrackofmute = 1
@onready var world_environment = owner.find_child("WorldEnvironment")
@onready var environment_resource
@onready var volume = $ScrollContainer/MarginContainer/VBoxContainer/volume
@onready var volume2 = $ScrollContainer/MarginContainer/VBoxContainer/volume2
@onready var volume3 = $ScrollContainer/MarginContainer/VBoxContainer/volume3
@onready var gamma = $ScrollContainer/MarginContainer/VBoxContainer/gamma
@onready var sensibility = $ScrollContainer/MarginContainer/VBoxContainer/volume4
@onready var shaderings: Array = ["0null","1scary","2evil","3trippy","4cow","5inverted","6bue"]
#var settings = false
#var closing = false
func _ready() -> void:
	if world_environment == null:
		world_environment = owner.owner.find_child("WorldEnvironment")
	if Settingsofsettings.shaderthingy != null:
		$ScrollContainer/MarginContainer/VBoxContainer/OptionButton.selected = Settingsofsettings.shaderthingy
		if get_tree().current_scene.name == str("res://levels/mainmenu.tscn"):
			$"../../../WorldEnvironment/AnimationPlayer".play(shaderings[Settingsofsettings.shaderthingy])
		else:
			world_environment.get_child(0).play(shaderings[Settingsofsettings.shaderthingy])
	
	environment_resource = world_environment.environment
	print(world_environment)
	if Settingsofsettings.getworldcurrenttonemap == null:
		Settingsofsettings.getworldcurrenttonemap = environment_resource.tonemap_exposure
		$ScrollContainer/MarginContainer/VBoxContainer/gamma.value = Settingsofsettings.getworldcurrenttonemap
	else:
		environment_resource.tonemap_exposure = Settingsofsettings.getworldcurrenttonemap
		$ScrollContainer/MarginContainer/VBoxContainer/gamma.value = Settingsofsettings.getworldcurrenttonemap
	if Settingsofsettings.mutedorna == true:
		mebuttonofmute.button_pressed = true
	elif Settingsofsettings.mutedorna == false:
		mebuttonofmute.button_pressed = false
	if Settingsofsettings.fullscreenorna == true:
		mebuttonoffull.button_pressed = true
	elif Settingsofsettings.mutedorna == false:
		mebuttonoffull.button_pressed = false
	volume.value = Settingsofsettings.volumemain
	volume2.value = Settingsofsettings.volumesfx
	volume3.value = Settingsofsettings.volumemus
	gamma.value = Settingsofsettings.getworldcurrenttonemap
	sensibility.value = Settingsofsettings.mousesens / sensivilitymultiplier

func _on_volume_value_changed(value: float) -> void:
	AudioServer.set_bus_volume_db(0,value)
	Settingsofsettings.volumemain = value

func _on_fullbox_toggled(toggled_on: bool) -> void:
	if toggled_on:
		DisplayServer.window_set_mode(DisplayServer.WINDOW_MODE_FULLSCREEN)
		Settingsofsettings.fullscreenorna = true
	else:
		DisplayServer.window_set_mode(DisplayServer.WINDOW_MODE_WINDOWED)
		Settingsofsettings.fullscreenorna = false


func _on_resolutions_item_selected(index: int) -> void:
	var options: Array = [1,0.75,0.5,0.25]
	var value = options[index]
	get_tree().root.scaling_3d_scale = value


func _on_mutebox_toggled(toggled_on: bool) -> void:
	if toggled_on == true:
		if $ScrollContainer/MarginContainer/VBoxContainer/HBoxContainer/whichtomute.selected == 0:
			AudioServer.set_bus_volume_db(1,-80)
			Settingsofsettings.mutedorna = true
			volume.value = -80
			choiceofmute[0] = 1
			whichtrackofmute = 1
		if $ScrollContainer/MarginContainer/VBoxContainer/HBoxContainer/whichtomute.selected == 1:
			AudioServer.set_bus_volume_db(2,-80)
			Settingsofsettings.mutedorna = true
			volume2.value = -80
			choiceofmute[1] = 1
			whichtrackofmute = 2
		if $ScrollContainer/MarginContainer/VBoxContainer/HBoxContainer/whichtomute.selected == 2:
			AudioServer.set_bus_volume_db(3,-80)
			Settingsofsettings.mutedorna = true
			volume3.value = -80
			choiceofmute[2] = 1
			whichtrackofmute = 3
	else:
		if $ScrollContainer/MarginContainer/VBoxContainer/HBoxContainer/whichtomute.selected == 0:
			AudioServer.set_bus_volume_db(1,0)
			Settingsofsettings.mutedorna = false
			volume.value = 0
			whichtrackofmute = 0
			choiceofmute[0] = 0
		if $ScrollContainer/MarginContainer/VBoxContainer/HBoxContainer/whichtomute.selected == 1:
			AudioServer.set_bus_volume_db(2,0)
			Settingsofsettings.mutedorna = false
			volume2.value = 0
			whichtrackofmute = 1
			choiceofmute[1] = 0
		if $ScrollContainer/MarginContainer/VBoxContainer/HBoxContainer/whichtomute.selected == 2:
			AudioServer.set_bus_volume_db(3,0)
			Settingsofsettings.mutedorna = false
			volume3.value = 0
			whichtrackofmute = 2
			choiceofmute[2] = 0

#func settingsopen():
	#if settings == false:
		#settings = true
		#var settimgs  = load("res://settings.tscn")
		#var settimgsISNT = settimgs.instantiate()
		#var current_scene = get_tree().current_scene
		#current_scene.add_child(settimgsISNT)

func _on_backgroundmusic_finished() -> void:
	$backgroundmusic.play()

#func literallyabouttodie():
	#closing = true
	#get_tree().paused = false

#func _on_texture_button_pressed() -> void:
	#settings = false
	#var current_scene = get_tree().current_scene
	#var whotodeletesettings = current_scene.get_node("Settings")
	#literallyabouttodie()
	#await get_tree().create_timer(0.5).timeout
	#print(closing)
	#current_scene.remove_child(whotodeletesettings)


func _on_volume_2_value_changed(value: float) -> void:
	AudioServer.set_bus_volume_db(2,value)
	Settingsofsettings.volumesfx = value


func _on_volume_3_value_changed(value: float) -> void:
	AudioServer.set_bus_volume_db(1,value)
	Settingsofsettings.volumemus = value

#
#func _on_whichtomute_item_selected(index: int) -> void:
	#if choiceofmute[whichtrackofmute] == 0:
		#print(whichtrackofmute)
		#mebuttonofmute.button_pressed = false
	#elif choiceofmute[whichtrackofmute] == 1:
		#mebuttonofmute.button_pressed = true
#REDOTHE CODE FOR SLECTING WWHICH TO MUTE!! uhhh make it so its jsut like 4 lines oin the mute box while all th
#heavy lifteing is made by the select which tobmute box!!! aaaa!!!


func _on_gamma_value_changed(value: float) -> void:
	Settingsofsettings.getworldcurrenttonemap = value
	environment_resource.tonemap_exposure = value
	$ScrollContainer/MarginContainer/VBoxContainer/valueofgamam.text = str(value)
	$ScrollContainer/MarginContainer/VBoxContainer/TextureRect2.modulate.r = value
	$ScrollContainer/MarginContainer/VBoxContainer/TextureRect2.modulate.g = value
	$ScrollContainer/MarginContainer/VBoxContainer/TextureRect2.modulate.b = value


func _on_texture_button_pressed() -> void:
	if get_tree().current_scene.name == str("res://levels/mainmenu.tscn"):
		get_tree().paused = false
		hide()
	else:
		hide()
func _on_volume_4_value_changed(value: float) -> void:
	$ScrollContainer/MarginContainer/VBoxContainer/valueofsens2.text = str(value)
	Settingsofsettings.mousesens = value * sensivilitymultiplier
	#get_tree().reload_current_scene()


func _on_option_button_item_selected(index: int) -> void:
	Settingsofsettings.shaderthingy = index
	if get_tree().current_scene.name == str("res://levels/mainmenu.tscn"):
		$"../../../WorldEnvironment/AnimationPlayer".play(shaderings[index])
	else:
		world_environment.get_child(0).play(shaderings[index])
	
