extends Node3D
@export var prompt_message = "[E] Accomodate toolbox?"
@export var prompt_action = "toolbox"
var workin = false
var handhassomething = false
var whatdoesthehandhave = 6
var animationplayedornah = false
var FINISHED = false
@onready var whatdoesspot1need = int(randf_range(0,5))
@onready var whatdoesspot2need = int(randf_range(0,5))
@onready var whatdoesspot3need = int(randf_range(0,5))
@onready var whatdoesspot4need = int(randf_range(0,5))
@export var extratimegiven = 30

@onready var stufffinsihed: Array = [0, 0, 0, 0]
# Called when the node enters the scene tree for the first time.

func _ready() -> void:
	print(whatdoesspot1need)
	$Sprite3D/toolspot.frame = whatdoesspot1need
	$Sprite3D/toolspot2.frame = whatdoesspot2need
	$Sprite3D/toolspot3.frame = whatdoesspot3need
	$Sprite3D/toolspot4.frame = whatdoesspot4need
	$Sprite3D/tool1.frame = whatdoesspot1need
	$Sprite3D/tool2.frame = whatdoesspot2need
	$Sprite3D/tool3.frame = whatdoesspot3need
	$Sprite3D/tool4.frame = whatdoesspot4need



# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta: float) -> void:
	if FINISHED == false:
		if workin == true:
			if animationplayedornah == false:
				$AnimationPlayer.play("intro")
				animationplayedornah = true
			if stufffinsihed.count(null) != 4:
				$handthingy.show()
				$Control.show()
				Input.mouse_mode =Input.MOUSE_MODE_HIDDEN
				$handthingy.position = get_viewport().get_mouse_position()
				if Input.is_mouse_button_pressed(MOUSE_BUTTON_LEFT):
					$handthingy/Sprite2D.frame = 1
				else:
					$handthingy/Sprite2D.frame = 0
			else:
				$Control.hide()
				Input.mouse_mode =Input.MOUSE_MODE_VISIBLE
				$handthingy.hide()
				$AnimationPlayer.play_backwards("intro")
				Input.mouse_mode =Input.MOUSE_MODE_CAPTURED
				Settingsofsettings.extratimeugot = extratimegiven
				FINISHED = true


func _on_area_2d_1_mouse_entered() -> void:
	if handhassomething == true:
		if whatdoesthehandhave == whatdoesspot1need:
			stufffinsihed[0] = null
			$Sprite3D/toolspot.hide()
			$Sprite3D/tool1.show()


func _on_area_2d_2_mouse_entered() -> void:
	if handhassomething == true:
		if whatdoesthehandhave == whatdoesspot2need:
			stufffinsihed[1] = null
			$Sprite3D/toolspot2.hide()
			$Sprite3D/tool2.show()


func _on_area_2d_3_mouse_entered() -> void:
	if handhassomething == true:
		if whatdoesthehandhave == whatdoesspot3need:
			stufffinsihed[2] = null
			$Sprite3D/toolspot3.hide()
			$Sprite3D/tool3.show()


func _on_area_2d_4_mouse_entered() -> void:
	if handhassomething == true:
		if whatdoesthehandhave == whatdoesspot4need:
			stufffinsihed[3] = null
			$Sprite3D/toolspot4.hide()
			$Sprite3D/tool4.show()


func _on_wrench_pressed() -> void:
	handhassomething = true
	whatdoesthehandhave = 0
	$handthingy/tool2.frame = whatdoesthehandhave
	if $handthingy/tool2.hidden:
		$handthingy/tool2.show()
	$Control/wrench.modulate = Color(0,0,0,0)


func _on_screwdriver_pressed() -> void:
	handhassomething = true
	whatdoesthehandhave = 1
	$handthingy/tool2.frame = whatdoesthehandhave
	if $handthingy/tool2.hidden:
		$handthingy/tool2.show()
	$Control/screwdriver.modulate = Color(0,0,0,0)


func _on_hammer_pressed() -> void:
	handhassomething = true
	whatdoesthehandhave = 3
	$handthingy/tool2.frame = whatdoesthehandhave
	if $handthingy/tool2.hidden:
		$handthingy/tool2.show()
	$Control/hammer.modulate = Color(0,0,0,0)


func _on_pliers_pressed() -> void:
	handhassomething = true
	whatdoesthehandhave = 4
	$handthingy/tool2.frame = whatdoesthehandhave
	if $handthingy/tool2.hidden:
		$handthingy/tool2.show()
	$Control/pliers.modulate = Color(0,0,0,0)


func _on_nails_pressed() -> void:
	handhassomething = true
	whatdoesthehandhave = 2
	$handthingy/tool2.frame = whatdoesthehandhave
	if $handthingy/tool2.hidden:
		$handthingy/tool2.show()
	$Control/nails.modulate = Color(0,0,0,0)


func _on_button_up() -> void:
	handhassomething = false
	$Control/wrench.modulate = Color(1,1,1,1)
	$Control/screwdriver.modulate = Color(1,1,1,1)
	$Control/hammer.modulate = Color(1,1,1,1)
	$Control/pliers.modulate = Color(1,1,1,1)
	$Control/nails.modulate = Color(1,1,1,1)
	$handthingy/tool2.hide()
	whatdoesthehandhave = 6
