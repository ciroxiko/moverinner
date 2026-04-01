extends Node3D
@onready var timestopress = int(randf_range(15,20))
var workin = false
@export var prompt_message = "[E] Fill bathtub?"
@export var prompt_action = "bathtub"
var FINISHED = false
var startstuff = true
@export var extratimegiven = 30
# Called when the node enters the scene tree for the first time.
	
func _ready() -> void:
	$Sprite3D.position.y = $Sprite3D.position.y - timestopress * 0.05

# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta: float) -> void:
	if FINISHED == false:
		if workin == true:
			if startstuff == true:
				Input.mouse_mode =Input.MOUSE_MODE_VISIBLE
				$AnimationPlayer.play("intro")
				await $AnimationPlayer.animation_finished
				$TextureRect/TextureRect2/TextureRect/Label2.show()
				$Sprite3D/Sprite3D.hide()
				startstuff = false
			if timestopress == 0:
				$TextureRect/TextureButton.disabled = true
				$AnimationPlayer.play_backwards("intro")
				await $AnimationPlayer.animation_finished
				$TextureRect.queue_free()
				Input.mouse_mode =Input.MOUSE_MODE_CAPTURED
				Settingsofsettings.extratimeugot = extratimegiven
				FINISHED = true
			else:
				$TextureRect/TextureRect2/TextureRect/Label2.text = str(timestopress)


func _on_texture_button_pressed() -> void:
	timestopress = timestopress - 1
	$Sprite3D.position.y = $Sprite3D.position.y + 0.05
