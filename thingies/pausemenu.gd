extends Control


func _on_texture_button_pressed() -> void:
	if Settingsofsettings.left == false:
		get_tree().paused = false
		if $"..".disabled == false:
			Input.mouse_mode = Input.MOUSE_MODE_CAPTURED
	hide()


func _on_texture_button_2_pressed() -> void:
	$Settings.show()


func _on_texture_button_3_pressed() -> void:
	get_tree().paused = false
	get_tree().change_scene_to_file("res://levels/control.scn")


func _on_texture_button_4_pressed() -> void:
	get_tree().quit()
