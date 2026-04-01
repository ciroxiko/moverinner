extends Node3D
var FINISHED: bool = false
var animplayedornah: bool = false
@export var prompt_message = "[E] Fix A-Cee temp?"
@export var prompt_action = "acee"
@onready var tempbig:int = int(randf_range(-3,-16))
@onready var templow:int = int(randf_range(3,16))
@onready var whatemptochoosern:int = int(randf_range(0,2))
@onready var tempchosen: int
var temprn: int = 5
var workin: bool = false
# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	if whatemptochoosern == 0:
		tempchosen = tempbig
	elif whatemptochoosern == 1:
		tempchosen = templow
	print(tempchosen)
	$Sprite3D/Label3D.text = str(tempchosen * 5, "°")
	$Cube/Label3D.text = str(temprn * 5, "°")


# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta: float) -> void:
	if FINISHED == false:
		if workin == true:
			if animplayedornah == false:
				$animationstartt.play("start")
				await $animationstartt.animation_finished
				animplayedornah = true
			if temprn != tempchosen:
				$Sprite3D/Label3D.text = str(tempchosen * 5, "°")
				$Cube/Label3D.text = str(temprn * 5, "°")
				$handthingy.show()
				Input.mouse_mode =Input.MOUSE_MODE_HIDDEN
				$handthingy.position = get_viewport().get_mouse_position()
				if Input.is_mouse_button_pressed(MOUSE_BUTTON_LEFT):
					$handthingy/Sprite2D.frame = 2
				else:
					$handthingy/Sprite2D.frame = 3
			else:
				$Cube/Label3D.text = str(tempchosen * 5, "°")
				$handthingy.hide()
				$animationstartt.play_backwards("start")
				Input.mouse_mode = Input.MOUSE_MODE_CAPTURED
				FINISHED = true


func _on_up_pressed() -> void:
	$up2.play("up")
	temprn = temprn + 1


func _on_down_pressed() -> void:
	$down2.play("down")
	temprn = temprn - 1
