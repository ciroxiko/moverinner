extends Node3D
@onready var whatroomnow1: Array = [$Cube_011, $Cube_016]
@onready var whatroomnow2: Array = [$Cube_002, $Cube_015]
@onready var whatroomnow3: Array = [$Cube_004, $Cube_014]
@onready var whatroomnow1s: Array = [$Cube_006, $Cube_003]
@onready var whatroomnow2s: Array = [$Cube_008, $Cube_009]
@onready var whatroomnow3s: Array = [$Cube_007]
var roomfor1:int = int(randf_range(0,2))
var roomfor2:int = int(randf_range(0,2))
var roomfor3:int = int(randf_range(0,2))
@onready var stuffforbedroom: Array =[$Cube_016/packagegoeshere, $Cube_016/packagegoeshere3, $Cube_016/packagegoeshere2]
@onready var stuffforkitchen: Array =[$Cube_002/packagegoeshere4, $Cube_002/packagegoeshere5]
@onready var stuffforstorage: Array =[$Cube_004/packagegoeshere8, $Cube_004/packagegoeshere9, $Cube_004/packagegoeshere10]
@onready var stuffforgym: Array =[$Cube_014/packagegoeshere5, $Cube_014/packagegoeshere6, $Cube_014/packagegoeshere7]
@onready var stuffforworkroom: Array =[$Cube_015/packagegoeshere2, $Cube_015/packagegoeshere6, $Cube_015/packagegoeshere7]
var whatforbedroom: int = int(randf_range(1,3))
var whatforgym: int = int(randf_range(1,3))
var whatforstorage: int = int(randf_range(1,3))
var whatforkitchnn: int = int(randf_range(1,3))
var whatforworkrom: int = int(randf_range(1,3))
# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	if get_tree().current_scene.name == "wherebox":
		whatforbedroom = 0
		whatforgym = 0
		whatforstorage = 0
		whatforkitchnn = 0
		whatforbedroom = 0
	if roomfor1 == 0:
		whatroomnow1[0].call_deferred("free")
		whatroomnow1s[0].call_deferred("free")
		if whatforbedroom != 0:
			stuffforbedroom.shuffle()
			stuffforbedroom[0].box.call_deferred("free")
			stuffforbedroom[0].model.show()
			stuffforbedroom[0].call_deferred("free")
			stuffforbedroom.remove_at(0)
			whatforbedroom = whatforbedroom - 1
	else:
		whatroomnow1[1].call_deferred("free")
		whatroomnow1s[1].call_deferred("free")
		
	if roomfor2 == 0:
		whatroomnow2[0].call_deferred("free")
		whatroomnow2s[0].call_deferred("free")
		whatroomnow3s[0].call_deferred("free")
		whatroomnow3[0].call_deferred("free")
		whatroomnow3[1].call_deferred("free")
		if whatforworkrom != 0:
			stuffforworkroom.shuffle()
			stuffforworkroom[0].box.call_deferred("free")
			stuffforworkroom[0].model.show()
			stuffforworkroom[0].call_deferred("free")
			stuffforworkroom.remove_at(0)
			whatforworkrom = whatforworkrom - 1
	else:
		whatroomnow2[1].call_deferred("free")
		whatroomnow2s[1].call_deferred("free")
		if roomfor3 == 0:
			whatroomnow3[0].call_deferred("free")
			if whatforgym != 0:
				stuffforgym.shuffle()
				stuffforgym[0].box.call_deferred("free")
				stuffforgym[0].model.show()
				stuffforgym[0].call_deferred("free")
				stuffforgym.remove_at(0)
				whatforgym = whatforgym - 1
		else:
			whatroomnow3[1].call_deferred("free")
			whatroomnow3s[0].call_deferred("free")
			if whatforstorage != 0:
				stuffforstorage.shuffle()
				stuffforstorage[0].box.call_deferred("free")
				stuffforstorage[0].model.show()
				stuffforstorage[0].call_deferred("free")
				stuffforstorage.remove_at(0)
				whatforstorage = whatforstorage - 1
		if whatforkitchnn != 0:
			stuffforkitchen.shuffle()
			stuffforkitchen[0].box.call_deferred("free")
			stuffforkitchen[0].model.show()
			stuffforkitchen[0].call_deferred("free")
			stuffforkitchen.remove_at(0)
			whatforkitchnn = whatforkitchnn - 1
