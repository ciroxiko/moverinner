extends Node3D
var mousebutonpressed: int = 0
var expressionontheirfacern: int = 1
@onready var texttrackthingy: Array = $AnimatedSprite2D.boxmandialogueSTART
func _process(delta: float) -> void:
	if Input.is_action_just_pressed("interacty"):
		$AnimatedSprite2D.boxmanTALKboxman(mousebutonpressed,expressionontheirfacern,texttrackthingy)
		mousebutonpressed = mousebutonpressed +1
func _ready() -> void:
	if Settingsofsettings.currentphase == 0:
		if Settingsofsettings.levelitisasofnow == 1:
			$"../player/TIMER".timer_on = false
			texttrackthingy= $AnimatedSprite2D.boxmandialogueSTART
			$level2/packagegoeshere.model.show()
			$"../HOSUEE/Cube_007".position.y = 0.36
			$"../HOSUEE/Cube_019".position.y = 0.36
			$level1.position.y = 0
			$"../HOSUEE/couchcushion".position.y = -1000
		if Settingsofsettings.levelitisasofnow == 2:
			$"../player/TIMER".timer_on = false
			texttrackthingy= $AnimatedSprite2D.boxmandialogueLEVEL2
			$level2/packagegoeshere.model.show()
			$"../HOSUEE/Cube_007".position.y = 0.36
			$"../HOSUEE/Cube_019".position.y = 0.36
			$level2.position.y = 0
			$"../HOSUEE/couchcushion".position.y = -1000
		if Settingsofsettings.levelitisasofnow == 3:
			$"..".iswinningallowed = true
			$"../player/TIMER".timer_on = true
			$"../HOSUEE/MeshInstance3D2".position.y = -100
			$"../COMITMENTmanager/musicplayur4".volume_db = -80
			$"../COMITMENTmanager/musicplayur3".volume_db = -80
			$level1.call_deferred("free")
			$level2.call_deferred("free")
			$"../HOSUEE/MeshInstance3D3".call_deferred("free")
			texttrackthingy= $AnimatedSprite2D.boxmandialogueLEVEL3
		if Settingsofsettings.levelitisasofnow == 4:
			$"..".iswinningallowed = true
			$"../player/TIMER".timer_on = true
			$"../HOSUEE/MeshInstance3D2".position.y = -100
			$"../COMITMENTmanager/musicplayur4".volume_db = -80
			$"../COMITMENTmanager/musicplayur3".volume_db = -80
			$level1.call_deferred("free")
			$level2.call_deferred("free")
			$"../HOSUEE/MeshInstance3D3".call_deferred("free")
			texttrackthingy= $AnimatedSprite2D.boxmandialogueLEVEL4
		if Settingsofsettings.levelitisasofnow == 5:
			$"..".iswinningallowed = true
			$"../player/TIMER".timer_on = true
			$level1.call_deferred("free")
			$level2.call_deferred("free")
			$"../HOSUEE/MeshInstance3D2".position.y = -100
			$"../COMITMENTmanager/musicplayur4".volume_db = -80
			$"../COMITMENTmanager/musicplayur3".volume_db = -80
			texttrackthingy= $AnimatedSprite2D.boxmandialogueLEVEL5
#func _process(delta: float) -> void:
	


func _on_area_3d_body_entered(body: Node3D) -> void:
	$AnimatedSprite2D/Sprite2D/Label.text = ""
	$AnimatedSprite2D/Sprite2D.show()
	if Settingsofsettings.levelitisasofnow == 1:
		expressionontheirfacern = 4
		texttrackthingy = $AnimatedSprite2D.boxmandialogueWIN
		$AnimatedSprite2D.startred = false
		mousebutonpressed = 0
	


func _on_animated_sprite_2d_animation_finished() -> void:
	if $AnimatedSprite2D.animation == "talk5":
		$AnimatedSprite2D/Sprite2D.show()
