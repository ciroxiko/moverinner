extends Control
var numberofthingies = Settingsofsettings.initialtimer / 5
var calcthescore = true
var videoplayed: VideoStreamPlayer

# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	$AudioStreamPlayer.play()
	Settingsofsettings.finaltimer = Settingsofsettings.initialtimer - Settingsofsettings.currenttime
	Input.mouse_mode = Input.MOUSE_MODE_VISIBLE
	$time.text = str( int(Settingsofsettings.finaltimer))
	$time2.text = str( int(Settingsofsettings.initialtimer))

func _process(delta: float) -> void:
	if calcthescore == true:
		if int(Settingsofsettings.finaltimer) <  int(numberofthingies * 5):
			$rank.text = "D"
			videoplayed =$rankvideo/D
			Settingsofsettings.whatrankugot = 6
			if int(Settingsofsettings.finaltimer) < int(numberofthingies * 4):
				$rank.text = "C"
				videoplayed =$rankvideo/C
				Settingsofsettings.whatrankugot = 5
				if int(Settingsofsettings.finaltimer) < int(numberofthingies * 3):
					$rank.text = "B"
					videoplayed =$rankvideo/B
					Settingsofsettings.whatrankugot = 4
					if int(Settingsofsettings.finaltimer) < int(numberofthingies * 2):
						$rank.text = "A"
						videoplayed =$rankvideo/A
						Settingsofsettings.whatrankugot = 3
						if int(Settingsofsettings.finaltimer) < int(numberofthingies):
							$rank.text = "S"
							videoplayed =$rankvideo/S
							Settingsofsettings.whatrankugot = 2
							if int(Settingsofsettings.finaltimer) < 0:
								Settingsofsettings.whatrankugot = 1
								$rank.text = "P"
								videoplayed =$rankvideo/P
						
	if Settingsofsettings.whatrankugot == Settingsofsettings.whatrankugot:
		Settingsofsettings.ranksonlevel[Settingsofsettings.currentphase][Settingsofsettings.lastlevelthatwasonce] = Settingsofsettings.whatrankugot
	#$rank.show()
	await $AudioStreamPlayer.finished
	if videoplayed != null:
		videoplayed.show()
		videoplayed.play()
		videoplayed.play()
	calcthescore = false



func _on_menu_pressed() -> void:
	get_tree().change_scene_to_file("res://levels/control.scn")


func _on_next_pressed() -> void:
	if Settingsofsettings.levelitisasofnow !=5:
		Settingsofsettings.levelitisasofnow =Settingsofsettings.levelitisasofnow + 1
		get_tree().change_scene_to_file("res://loadingscreen.tscn")
	else:
		Settingsofsettings.currentphase = Settingsofsettings.currentphase +1
		Settingsofsettings.levelitisasofnow = 1
		get_tree().change_scene_to_file("res://loadingscreen.tscn")
