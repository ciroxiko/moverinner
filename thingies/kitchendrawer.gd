extends Node3D
@onready var isitonornah = true
var itemsleft = 8
var workin = false
@export var prompt_message = "[E] Accomodate kitchen drawer?"
@export var prompt_action = "drawer"
var readyneady = true
var FINISHED = false
@export var extratimegiven = 30
# Called when the node enters the scene tree for the first time.

func _ready() -> void:
	if workin == false:
		$Control.hide()
		$Node2D.hide()

func _process(delta: float) -> void:
	if FINISHED == false:
		if workin == true:
			if readyneady == true:
				$Node2D/Sprite2D.frame = randf_range(0,5)
				$AnimationPlayer.play("openup")
				readyneady = false
			$Control.show()
			$Node2D.show()
			if itemsleft != 0:
				Input.mouse_mode =Input.MOUSE_MODE_HIDDEN
				$Node2D.position = get_viewport().get_mouse_position()
			else:
				$AnimationPlayer.play("gitout")
				$Node2D.hide()
				Input.mouse_mode =Input.MOUSE_MODE_VISIBLE
				await $AnimationPlayer.animation_finished
				Input.mouse_mode =Input.MOUSE_MODE_CAPTURED
				Settingsofsettings.extratimeugot = extratimegiven
				FINISHED = true


# Called every frame. 'delta' is the elapsed time since the previous frame.







func _on_area_2d_2_mouse_entered() -> void:
	if Input.is_mouse_button_pressed(MOUSE_BUTTON_LEFT):
		$Sprite3D2.frame =$Node2D/Sprite2D.frame
		$Sprite3D2.show()
		$Node2D/Sprite2D.frame = randf_range(0,4)
		itemsleft = itemsleft - 1
		$Control/Area2D2.queue_free()


func _on_area_2d_3_mouse_entered() -> void:
	if Input.is_mouse_button_pressed(MOUSE_BUTTON_LEFT):
		$Sprite3D3.frame =$Node2D/Sprite2D.frame
		$Sprite3D3.show()
		$Node2D/Sprite2D.frame = randf_range(0,4)
		itemsleft = itemsleft - 1
		$Control/Area2D3.queue_free()


func _on_area_2d_4_mouse_entered() -> void:
	if Input.is_mouse_button_pressed(MOUSE_BUTTON_LEFT):
		$Sprite3D4.frame =$Node2D/Sprite2D.frame
		$Sprite3D4.show()
		$Node2D/Sprite2D.frame = randf_range(0,4)
		itemsleft = itemsleft - 1
		$Control/Area2D4.queue_free()


func _on_area_2d_5_mouse_entered() -> void:
	if Input.is_mouse_button_pressed(MOUSE_BUTTON_LEFT):
		$Sprite3D5.frame =$Node2D/Sprite2D.frame
		$Sprite3D5.show()
		$Node2D/Sprite2D.frame = randf_range(0,4)
		itemsleft = itemsleft - 1
		$Control/Area2D5.queue_free()


func _on_area_2d_6_mouse_entered() -> void:
	if Input.is_mouse_button_pressed(MOUSE_BUTTON_LEFT):
		$Sprite3D6.frame =$Node2D/Sprite2D.frame
		$Sprite3D6.show()
		$Node2D/Sprite2D.frame = randf_range(0,4)
		itemsleft = itemsleft - 1
		$Control/Area2D6.queue_free()


func _on_area_2d_7_mouse_entered() -> void:
	if Input.is_mouse_button_pressed(MOUSE_BUTTON_LEFT):
		$Sprite3D7.frame =$Node2D/Sprite2D.frame
		$Sprite3D7.show()
		$Node2D/Sprite2D.frame = randf_range(0,4)
		itemsleft = itemsleft - 1
		$Control/Area2D7.queue_free()


func _on_area_2d_8_mouse_entered() -> void:
	if Input.is_mouse_button_pressed(MOUSE_BUTTON_LEFT):
		$Sprite3D8.frame =$Node2D/Sprite2D.frame
		$Sprite3D8.show()
		$Node2D/Sprite2D.frame = randf_range(0,4)
		itemsleft = itemsleft - 1
		$Control/Area2D8.queue_free()


func _on_area_2d_1_mouse_entered() -> void:
	if Input.is_mouse_button_pressed(MOUSE_BUTTON_LEFT):
		if $Control/Area2D1 != null:
			$Sprite3D.frame =$Node2D/Sprite2D.frame
			$Sprite3D.show()
			$Node2D/Sprite2D.frame = randf_range(0,4)
			itemsleft = itemsleft - 1
			$Control/Area2D1.queue_free()
