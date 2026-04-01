extends Node3D
@export var prompt_message = "[E] Detonate them dynamites?"
@export var prompt_action = "tntt"
var exploding: bool = false
var detonateNOW: bool = false
var thingiestoexplode: int = 0
var extratimeuget: int = 60
var thingstodelete:int = 6
# Called every frame. 'delta' is the elapsed time since the previous frame.

func _ready() -> void:
	$"../Area3D".monitoring = true
	Settingsofsettings.won = false
func _process(delta: float) -> void:
	$Label2.text = str(thingiestoexplode)
	if thingiestoexplode ==1:
		$Sprite2D.frame = 0
		extratimeuget = 60
	elif thingiestoexplode ==2:
		$Sprite2D2.frame = 0
		extratimeuget = -10
	elif thingiestoexplode ==3:
		$Sprite2D3.frame = 0
		extratimeuget = -10
	elif thingiestoexplode ==4:
		$Sprite2D4.frame = 0
		extratimeuget = -10
	elif thingiestoexplode ==5:
		extratimeuget = -10
		$Sprite2D5.frame = 0
	if detonateNOW == true:
		$"../AnimationPlayer".play("timetoDIE")
		detonateNOW = false

func explodNOW():
	if exploding == false:
		$AnimationPlayer.play("pump")
		detonateNOW = true
		exploding = false


func _on_animation_player_animation_finished(anim_name: StringName) -> void:
	if exploding == false:
		var dyn1 = find_child("dynamite") 
		var dyn2 = find_child("dynamite2") 
		var dyn3 =  find_child("dynamite3")
		var dyn4 =  find_child("dynamite4")
		var dyn5 =  find_child("dynamite5")
		if dyn1 != null:
			$dynamite.exploshion()
		if dyn2 != null:
			$dynamite2.exploshion()
		if dyn3 != null:
			$dynamite3.exploshion()
		if dyn4 != null:
			$dynamite4.exploshion()
		if dyn5 != null:
			$dynamite5.exploshion()
		$"../Control".hide()
		


func _on_area_3d_body_exited(body: Node3D) -> void:
	if body.get_parent().is_in_group("COWS"):
		if thingstodelete != 0:
			thingstodelete = thingstodelete -1
		else:
			Settingsofsettings.won = true
