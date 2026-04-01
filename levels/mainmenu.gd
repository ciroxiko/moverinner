extends Control
var anythingjsutpressed:bool = Settingsofsettings.gamealreadylaunched
var randomchanceofimage = RandomNumberGenerator.new()
var settingsopened: bool = false
var whatphaseyouareonrn: int = 0
var miniseconds: int
var seconds: int
var minutes: int
var DIDYOUACTUALLYSKIPIT: bool = false
@onready var levelsthataretehre = 1
var timerofthelevel: int = 250
var maxvalueboxes: Array = [[1,2,6,6,6],[6,7,8,8,15],[5,5,8,8,8],[6,8,8,8,10],[9,10,10,12,15],[15,15,15,15,15]]
var minvalueboxes: Array = [[0,0,2,3,4],[5,6,6,7,15],[4,4,5,6,6],[6,7,8,8,8],[8,7,9,10,15],[10,11,13,14,15]]
# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	anythingjsutpressed = Settingsofsettings.gamealreadylaunched
	if Settingsofsettings.timeasofnow != 2:
		timerofthelevel = Settingsofsettings.timeasofnow
	if Settingsofsettings.levelitisasofnow != null:
		levelsthataretehre = Settingsofsettings.levelitisasofnow
	if Settingsofsettings.currentphase != null:
		whatphaseyouareonrn = Settingsofsettings.currentphase
		$Panel/phasesoutline.position.y = $Panel/phasesoutline.position.y+ 61.96* Settingsofsettings.currentphase
	if randomchanceofimage.randi_range(0,1000) == 0:
		$".".process_mode = Node.PROCESS_MODE_DISABLED
		$TextureRect.show()
		await get_tree().create_timer(2).timeout
		$AudioStreamPlayer.play()
		await get_tree().create_timer(0.50).timeout
		get_tree().quit()
		
	Input.mouse_mode = Input.MOUSE_MODE_VISIBLE


# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta: float) -> void:
	if Settingsofsettings.ranksonlevel[4].has(0):
		$Panel/TextureRect2.hide()
	Settingsofsettings.initialtimer = timerofthelevel
	miniseconds = fmod(timerofthelevel * 1000.0, 1000.0)
	seconds = fmod(timerofthelevel, 60)
	minutes = timerofthelevel / 60
	Settingsofsettings.boxesmax = maxvalueboxes[whatphaseyouareonrn][levelsthataretehre-1]
	Settingsofsettings.boxesmin = minvalueboxes[whatphaseyouareonrn][levelsthataretehre-1]
	$Panel/Sprite2D2/Label.text = str(Settingsofsettings.boxesmin," - ",Settingsofsettings.boxesmax)
	$Panel/TIME.text = str("%02d: " % minutes,"%02d: " % seconds,"%03d" % miniseconds)
	$Panel/Label2.text = str("LEVEL ",levelsthataretehre)
	$Panel/Sprite2D.frame =levelsthataretehre - 1
	$Panel/Sprite2D.frame_coords.y = whatphaseyouareonrn
	$Panel/Sprite2D3.frame = Settingsofsettings.ranksonlevel[whatphaseyouareonrn][levelsthataretehre-1]
	if levelsthataretehre >1:
		$Panel/left.show()
		$Panel/left.disabled = false
	if levelsthataretehre <= 1:
		$Panel/left.hide()
		$Panel/left.disabled = true
	if levelsthataretehre <=4:
		$Panel/right.show()
		$Panel/right.disabled = false
	if levelsthataretehre >4:
		$Panel/right.hide()
		$Panel/right.disabled = true
	if anythingjsutpressed == false:
		if $AnimationPlayer2.current_animation == "introsection":
			if $AnimationPlayer2.current_animation_position == 18:
				anythingjsutpressed = true
				$Sprite2D2.hide()
				$AudioStreamPlayer2D.play(18.7493)
			else:
				if Input.is_anything_pressed():
					anythingjsutpressed = true
					$Sprite2D2.hide()
					$AudioStreamPlayer2D.play(18.7493)
	else:
		if DIDYOUACTUALLYSKIPIT == true:
			Settingsofsettings.gamealreadylaunched = anythingjsutpressed
			DIDYOUACTUALLYSKIPIT = false

func _unhandled_key_input(event: InputEvent) -> void:
	if Input.is_action_just_pressed("exit"):
		$Settings.show()
	if Input.is_action_just_pressed("move_forwards"):
		if $Panel/phasesoutline.position.y > 123.92:
			$Panel/phasesoutline.position.y = $Panel/phasesoutline.position.y -61.96
			timerofthelevel = timerofthelevel +26
			whatphaseyouareonrn = whatphaseyouareonrn - 1
	if Input.is_action_just_pressed("move_backwards"):
		if $Panel/phasesoutline.position.y < 371.76:
			$Panel/phasesoutline.position.y = $Panel/phasesoutline.position.y +61.96
			timerofthelevel = timerofthelevel -26
			whatphaseyouareonrn = whatphaseyouareonrn + 1

func _on_button_pressed() -> void:
	$Button.hide()
	$credits.hide()
	$AnimationPlayer.play("new_animation_2")
	#await get_tree().create_timer(2).timeout
	#$transition.play("transition")
	#await get_tree().create_timer(4).timeout
	#get_tree().paused = false
	#get_tree().change_scene_to_file("res://levels/level1.tscn")


func _on_left_pressed() -> void:
	timerofthelevel = timerofthelevel +5
	levelsthataretehre = levelsthataretehre - 1
	pass # Replace with function body.


func _on_right_pressed() -> void:
	timerofthelevel = timerofthelevel -5
	levelsthataretehre = levelsthataretehre + 1
	pass # Replace with function body.

func _on_texture_button_pressed() -> void:
	print(whatphaseyouareonrn)
	Settingsofsettings.currentphase = whatphaseyouareonrn
	Settingsofsettings.levelitisasofnow = levelsthataretehre
	$transition.play("transition")
	$Panel/TextureButton.disabled = true
	await $transition.animation_finished
	await get_tree().create_timer(0.2).timeout
	get_tree().paused = false
	get_tree().change_scene_to_file("res://loadingscreen.tscn")


func _on_texture_button_2_pressed() -> void:
	$AnimationPlayer.play_backwards("new_animation_2")
	await $AnimationPlayer.animation_finished
	$Button.show()
	$credits.show()

func _on_credits_pressed() -> void:
	$AnimationPlayer.play("new_animation_3")


func _on_texture_button_3_pressed() -> void:
	$AnimationPlayer.play_backwards("new_animation_3")
	await $AnimationPlayer.animation_finished
	$AnimationPlayer.play("new_animation")


func _on_texture_rect_2_pressed() -> void:
	get_tree().change_scene_to_file("res://levels/ENDING.tscn")
