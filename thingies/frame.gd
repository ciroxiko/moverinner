extends Node3D
var imageused: Array = ["res://textures/extrataskthingies/aye.png", "res://textures/extrataskthingies/cowwar.png", "res://textures/extrataskthingies/hii.png", "res://textures/extrataskthingies/horse.png", "res://textures/extrataskthingies/screenie324.png", "res://textures/extrataskthingies/themeowmeowandthewoofwoofs.png","res://textures/extrataskthingies/game.png","res://textures/extrataskthingies/tcb.png","res://textures/extrataskthingies/mothhh.png","res://textures/extrataskthingies/cb.png", "res://textures/extrataskthingies/cuube.png", "res://textures/extrataskthingies/image.png", "res://textures/extrataskthingies/imagehere.png", "res://textures/extrataskthingies/uyh.png"]
var widthofimage: int = 0
var whatimagetouse = int(randf_range(0,14))

# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	$Sprite3D.texture = load(imageused[whatimagetouse])
	if whatimagetouse == 1:
		$Cube.set_blend_shape_value(0,1)
	elif whatimagetouse == 2:
		$Cube.set_blend_shape_value(0,1)
	elif whatimagetouse == 7:
		$Cube.set_blend_shape_value(0,1)
	elif whatimagetouse == 10:
		$Cube.set_blend_shape_value(0,1)
