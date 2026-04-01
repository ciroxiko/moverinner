extends Control
var playintittlecard= false

# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	if Settingsofsettings.levelitisasofnow == 5:
		playintittlecard = true
		if Settingsofsettings.currentphase == 0:
			$iamges/lightup.show()
			$iamges/lightup/jingl.play()
		if Settingsofsettings.currentphase == 1:
			$iamges/boom.show()
			$iamges/boom/jingl.play()
		if Settingsofsettings.currentphase == 2:
			$iamges/wrongside.show()
			$iamges/wrongside/jingl.play()
		if Settingsofsettings.currentphase == 3:
			$iamges/cow.show()
			$iamges/cow/jingl.play()
		if Settingsofsettings.currentphase == 4:
			$iamges/moveout.show()
			$iamges/moveout/jingl.play()
		if Settingsofsettings.currentphase == 5:
			$iamges/where.show()
			$iamges/where/jingl.play()
		$AnimationPlayer.play("start")


func _on_animation_player_animation_finished(anim_name: StringName) -> void:
	playintittlecard = false
