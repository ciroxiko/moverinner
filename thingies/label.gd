extends Panel
var initialtime = 0
@export var timer_on: bool = true
var miniseconds: int = 0
var seconds: int = 0
var minutes: int = 0
var timercomitmentstarted = false

func _ready() -> void:
	$Timer.wait_time = Settingsofsettings.initialtimer
	if timer_on == true:
		$Timer.start()
	#else:
		#hide()

func _process(delta) -> void:
	if $"..".disabled == false:
		if Settingsofsettings.won == false:
			if timer_on == true:
				Settingsofsettings.currenttime = $Timer.time_left
			else:
				Settingsofsettings.currenttime = $Timer.wait_time
			#timeleft -= delta
			miniseconds = fmod($Timer.time_left * 1000.0, 1000.0)
			seconds = fmod($Timer.time_left, 60)
			minutes = $Timer.time_left / 60
			$VSplitContainer/time.text = str("%02d: " % minutes,"%02d: " % seconds,"%03d" % miniseconds)
			if timer_on == true:
				if miniseconds == 0:
					if minutes == 0:
						if seconds == 0:
							$"../Container/AnimationPlayer".play("timeranout")
							await get_tree().create_timer(5).timeout
							get_tree().quit()
			if Settingsofsettings.extratimeugot != 0:
			
				$Panel/Label.text = str("+",Settingsofsettings.extratimeugot," secs")
				$AnimationPlayer.play("extratime")
				await $AnimationPlayer.animation_finished
				$Timer.wait_time =$Timer.wait_time+ Settingsofsettings.extratimeugot
				Settingsofsettings.extratimeugot = 0
				$Timer.start()
				
		else:
			if Settingsofsettings.COMITMENT == true:
				if timercomitmentstarted == false:
					if timer_on == true:
						$Timer.wait_time = Settingsofsettings.currenttime / 2
					$Timer.start()
					print(Settingsofsettings.currenttime / 2)
					print($Timer.wait_time)
					timercomitmentstarted = true
				else:
					if Settingsofsettings.extratimeugot != 0:
						print(str("before: ",$Timer.wait_time))
						$Panel/Label.text = str("+",Settingsofsettings.extratimeugot," secs")
						$AnimationPlayer.play("extratime")
						await $AnimationPlayer.animation_finished
						$Timer.wait_time =$Timer.wait_time+ Settingsofsettings.extratimeugot / 2
						Settingsofsettings.extratimeugot = 0
						$Timer.start()
						print(str("after: ",$Timer.wait_time))
						
					Settingsofsettings.currenttime = $Timer.time_left * 2
					miniseconds = fmod($Timer.time_left* 2 * 1000.0, 1000.0)
					seconds = fmod($Timer.time_left, 60)
					minutes = $Timer.time_left* 2 / 60
					$VSplitContainer/time.text = str("%02d: " % minutes,"%02d: " % seconds,"%03d" % miniseconds)
					if miniseconds == 0:
						if minutes == 0:
							if seconds == 0:
								$"../Container/AnimationPlayer".play("timeranout")
								timestawp.slowmoSHORT()
								await get_tree().create_timer(5).timeout
								get_tree().quit()
				
	else:
		owner.hide()


func _on_texture_button_5_pressed() -> void:
	get_tree().reload_current_scene()
