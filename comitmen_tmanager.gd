extends Node3D
var playmusic1:bool = true
var playmusic2:bool = false
var playmusic3:bool = true
var playmusic4:bool = false
var playmusic5:bool = false
var playmusic37:bool = true
@export var enabled:bool = true
#
func _ready() -> void:
	if get_tree().current_scene.name == "tutorials":
		playmusic37 = false
func _process(delta: float) -> void:
	if enabled == true:
		if Settingsofsettings.won == true:
			$musicplayur4.stop()
			$musicplayur3.stop()
			playmusic4 = false
			if Settingsofsettings.COMITMENT == true:
				if Settingsofsettings.left == false:
					if playmusic1 == true:
						$musicplayur.play()
						playmusic1 = false
						await get_tree().create_timer(11).timeout
						Engine.time_scale = 0
						$fullcomitment.play()
						$Sprite2D.visible = true
						$Sprite2D.frame = 0
						await get_tree().create_timer(0.5,true,false,true).timeout
						$Sprite2D.frame = 1
						await get_tree().create_timer(3.14,true,false,true).timeout
						$Sprite2D.visible = false
						Engine.time_scale = 1
						playmusic2 = true
						$Sprite2D.hide()
					
					if playmusic2 == true:
						$musicplayur2.play()
						playmusic2 = false
				else:
					$musicplayur2.stop()
					$musicplayur.stop()
		else:
			if playmusic3 == true:
				$musicplayur3.play()
				playmusic3 = false
				await $musicplayur3.finished
				playmusic4 = true
			if playmusic4 == true:
				if $musicplayur4.playing != true:
					$musicplayur4.play()
		if get_tree().current_scene.name == "tutorials":
			if playmusic37 == false:
				$musicplayurtut.play()
				playmusic37 = true
			if $musicplayurtut.playing != true:
				playmusic37 = false
