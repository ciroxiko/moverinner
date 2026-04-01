extends Node3D
@export var prompt_message: String = "[E] Wash hands?"
@export var prompt_action: String = "sink"
var FINISHED: bool = false
@export var extratimegiven = 30
var howmuchtoclean: int = 32
var workin: bool = false
var valuethattheprogressbarstartsat: int = 0
@onready var keystopress: Array = ["move_forwards","move_left","move_backwards","move_right"]
var keyspecificallytobepressedasap: int = 0
@onready var keytobepressedrn: String = keystopress[keyspecificallytobepressedasap]
var playanimatstart: bool = true
# Called every frame. 'delta' is the elapsed time since the previous frame.
func _ready() -> void:
	$TextureProgressBar.max_value = howmuchtoclean
	valuethattheprogressbarstartsat = howmuchtoclean
func _process(delta: float) -> void:
	if FINISHED == false:
		if workin == true:
			if playanimatstart == true:
				$AnimationPlayer.play("intro")
				$TextureProgressBar.show()
				$whattopress.show()
				playanimatstart = false
			if howmuchtoclean != 0:
				$Sprite3D.show()
				$TextureProgressBar.value = valuethattheprogressbarstartsat - howmuchtoclean
				if keytobepressedrn == keystopress[keyspecificallytobepressedasap]:
					if Input.is_action_just_pressed(keystopress[keyspecificallytobepressedasap]):
						if $Sprite3D.frame != 3:
							$Sprite3D.frame = $Sprite3D.frame + 1
							$whattopress.frame = $whattopress.frame + 1
							keyspecificallytobepressedasap = keyspecificallytobepressedasap + 1
						else:
							$Sprite3D.frame = 0
							$whattopress.frame =0
							keyspecificallytobepressedasap = 0
						keytobepressedrn = keystopress[keyspecificallytobepressedasap]
						howmuchtoclean = howmuchtoclean - 1
			else:
				$Sprite3D.hide()
				$TextureProgressBar.hide()
				$whattopress.hide()
				$AnimationPlayer.play("win")
				await $AnimationPlayer.animation_finished
				$TextureRect.hide()
				Settingsofsettings.extratimeugot = extratimegiven
				FINISHED = true
