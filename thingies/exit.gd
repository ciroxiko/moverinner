extends Area3D
var winyet = false
var playwonsong: bool = false



func _process(delta: float) -> void:
	if Settingsofsettings.won == true:
		show()
		winyet = true
		if Settingsofsettings.COMITMENT == true:
			if Settingsofsettings.left == true:
				if playwonsong == false:
					$Panel/musicplayur5.play()
					playwonsong = true


func _on_body_entered(body:CharacterBody3D) -> void:
	if winyet == true:
		print(body)
		body.call_deferred("free")
		$Panel/AnimationPlayer2.play("won")
		Input.mouse_mode = Input.MOUSE_MODE_VISIBLE
		Settingsofsettings.left = true


func _on_texture_button_pressed() -> void:
	get_tree().change_scene_to_file.call_deferred("res://levels/scorescreen.tscn")
