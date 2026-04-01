extends Node3D
var workin: bool = false
var longcouch: bool = false
@export var prompt_message = "[E] Accomodate cushion?"
@export var prompt_action = "cushion"
var FINISHED = false
var startstuff = true
@export var extratimegiven = 10
func _ready() -> void:
	
	$Sprite3D3.hide()
func _process(delta: float) -> void:
	if FINISHED == false:
		if workin == true:
			if startstuff == true:
				$Node3D.show()
				$movearound.play("start")
				await $movearound.animation_finished
				$movearound.play("movearound")
				$Sprite3D3.hide()
				startstuff = false
			$Control.show()
			$Control.show()
			if Input.is_action_just_pressed("ui_accept"):
				if $lower.animation_started:
					$movearound.pause()
					$lower.play("lower")
	



func _on_thegoodspot_area_entered(area: Area2D) -> void:
	$lower.pause()
	$Node3D/Sprite3D2.hide()
	$Node3D/Sprite3D.hide()
	$Sprite3D3.show()
	Settingsofsettings.extratimeugot = extratimegiven
	$movearound.play_backwards("start")
	await $movearound.animation_finished
	$Control.hide()
	FINISHED = true


func _on_ba_dbadspot_area_entered(area: Area2D) -> void:
	$lower.play("RESET")
	$movearound.play("movearound")
