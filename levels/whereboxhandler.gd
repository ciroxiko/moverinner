extends Node3D
@onready var whereboxesandstuff: Array = $"../stuffinhourse".get_children()
var numberofemthatsgonnabelikecrazy: int
var boxwewillsearch
var packagethatsgotgot = null
var whatroundweat: int = 1
func _ready() -> void:
	$Control/Sprite2D/Label.text = str("ROUND",whatroundweat)
	$AnimationPlayer.play("ROUND1")
	await get_tree().create_timer(0.2).timeout
	numberofemthatsgonnabelikecrazy = whereboxesandstuff.size()
	boxwewillsearch =whereboxesandstuff.pick_random()
	if is_instance_valid(boxwewillsearch):
		boxwewillsearch.box.show()
		whereboxesandstuff.erase(boxwewillsearch)
		boxwewillsearch.box.freeze = false
		boxwewillsearch.enabled = true
		boxwewillsearch.model.hide()
		print(whereboxesandstuff)
	else:
		boxwewillsearch =whereboxesandstuff.pick_random()
		boxwewillsearch.box.show()
		whereboxesandstuff.erase(boxwewillsearch)
		boxwewillsearch.box.freeze = false
		boxwewillsearch.enabled = true
		boxwewillsearch.model.hide()
		print(whereboxesandstuff)
	if whatroundweat == 10:
		Settingsofsettings.won = true
	if whatroundweat == 16:
		$"../boxesfromhouse".position.y = -1000

func foundbox():
	if Settingsofsettings.won == false:
		Settingsofsettings.extratimeugot = 20
		whatroundweat = whatroundweat + 1
		_ready()
	else:
		Settingsofsettings.extratimeugot = 20
		whatroundweat = whatroundweat + 1
		Settingsofsettings.COMITMENT = true
		_ready()

#var isitonornot: bool = false
#var whatboxistheoneneeded
#var whattodeletenow
#var whatroundweat: int = 1
#var checkerofthebox
#var calculatedupperfloor :bool = false
#@onready var howmanytodelete: int = packagethingies.size()
#@onready var packageBACKUP: Array = []
#@onready var packagethingies: Array = [$"../HOSUEE/Cube_003/packagegoeshere1", $"../HOSUEE/Cube_003/packagegoeshere2", $"../HOSUEE/Cube_003/packagegoeshere3", $"../HOSUEE/Cube_009/packagegoeshere4", $"../HOSUEE/Cube_009/packagegoeshere5", $"../HOSUEE/Cube_009/packagegoeshere6", $"../HOSUEE/Cube_010/packagegoeshere7", $"../HOSUEE/Cube_010/packagegoeshere8", $"../HOSUEE/Cube_010/packagegoeshere9", $"../HOSUEE/Cube_010/packagegoeshere10", $"../HOSUEE/Cube_013/packagegoeshere11", $"../HOSUEE/Cube_013/packagegoeshere12", $"../HOSUEE/Cube_013/packagegoeshere13", $"../HOSUEE/secondfloor/Cube_002/packagegoeshere4", $"../HOSUEE/secondfloor/Cube_002/packagegoeshere5", $"../HOSUEE/secondfloor/Cube_004/packagegoeshere8", $"../HOSUEE/secondfloor/Cube_004/packagegoeshere9", $"../HOSUEE/secondfloor/Cube_004/packagegoeshere10", $"../HOSUEE/secondfloor/Cube_011/packagegoeshere", $"../HOSUEE/secondfloor/Cube_014/packagegoeshere5", $"../HOSUEE/secondfloor/Cube_014/packagegoeshere6", $"../HOSUEE/secondfloor/Cube_014/packagegoeshere7", $"../HOSUEE/secondfloor/Cube_015/packagegoeshere2", $"../HOSUEE/secondfloor/Cube_015/packagegoeshere6", $"../HOSUEE/secondfloor/Cube_015/packagegoeshere7", $"../HOSUEE/secondfloor/Cube_016/packagegoeshere", $"../HOSUEE/secondfloor/Cube_016/packagegoeshere3", $"../HOSUEE/secondfloor/Cube_016/packagegoeshere2", $"../HOSUEE/secondfloor/packagegoeshere", $"../HOSUEE/Cube/packagegoeshere14", $"../HOSUEE/Cube/packagegoeshere15"]
#
#func _ready() -> void:
	#$Control/Sprite2D/Label.text = str("ROUND",whatroundweat)
	#$AnimationPlayer.play("ROUND1")
	#if calculatedupperfloor == false:
		#if $"../HOSUEE/secondfloor".roomfor1 == 1:
			#packagethingies.erase($"../HOSUEE/secondfloor/Cube_016/packagegoeshere")
			#packagethingies.erase($"../HOSUEE/secondfloor/Cube_016/packagegoeshere3")
			#packagethingies.erase($"../HOSUEE/secondfloor/Cube_016/packagegoeshere2")
		#else:
			#packagethingies.erase($"../HOSUEE/secondfloor/Cube_011/packagegoeshere")
		#if $"../HOSUEE/secondfloor".roomfor2 == 0:
			#packagethingies.erase($"../HOSUEE/secondfloor/Cube_002/packagegoeshere4")
			#packagethingies.erase($"../HOSUEE/secondfloor/Cube_002/packagegoeshere5")
			#packagethingies.erase($"../HOSUEE/secondfloor/Cube_004/packagegoeshere8")
			#packagethingies.erase($"../HOSUEE/secondfloor/Cube_004/packagegoeshere9")
			#packagethingies.erase($"../HOSUEE/secondfloor/Cube_004/packagegoeshere10")
			#packagethingies.erase($"../HOSUEE/secondfloor/Cube_014/packagegoeshere5")
			#packagethingies.erase($"../HOSUEE/secondfloor/Cube_014/packagegoeshere6")
			#packagethingies.erase($"../HOSUEE/secondfloor/Cube_014/packagegoeshere7")
		#else:
			#packagethingies.erase($"../HOSUEE/secondfloor/Cube_015/packagegoeshere2")
			#packagethingies.erase($"../HOSUEE/secondfloor/Cube_015/packagegoeshere6")
			#packagethingies.erase($"../HOSUEE/secondfloor/Cube_015/packagegoeshere7")
			#if $"../HOSUEE/secondfloor".roomfor3 == 0:
				#packagethingies.erase($"../HOSUEE/secondfloor/Cube_004/packagegoeshere8")
				#packagethingies.erase($"../HOSUEE/secondfloor/Cube_004/packagegoeshere9")
				#packagethingies.erase($"../HOSUEE/secondfloor/Cube_004/packagegoeshere10")
			#else:
				#packagethingies.erase($"../HOSUEE/secondfloor/Cube_014/packagegoeshere5")
				#packagethingies.erase($"../HOSUEE/secondfloor/Cube_014/packagegoeshere6")
				#packagethingies.erase($"../HOSUEE/secondfloor/Cube_014/packagegoeshere7")
		#packageBACKUP = packagethingies
		#calculatedupperfloor = true
	#else:
		#packagethingies = packageBACKUP
	#await get_tree().create_timer(0.2).timeout
	#whatboxistheoneneeded = packagethingies.pick_random()
	#await get_tree().create_timer(0.2).timeout
	#whatboxistheoneneeded.enabled = true
	#if whatroundweat >= 2:
		#whatboxistheoneneeded.box.position.y = whatboxistheoneneeded.box.position.y +10000000
	#whatboxistheoneneeded.box.freeze = false
	#whatboxistheoneneeded.model.hide()
	#await get_tree().create_timer(0.2).timeout
	#packagethingies.erase(whatboxistheoneneeded)
	#print(whatboxistheoneneeded)
	#await get_tree().create_timer(0.2).timeout
	#howmanytodelete= packagethingies.size()
	#isitonornot = true
#
#func _process(delta: float) -> void:
	#if isitonornot == true:
		#if howmanytodelete != 0:
			#if is_instance_valid(packagethingies[howmanytodelete-1]):
				#if is_instance_valid(packagethingies[howmanytodelete-1].box):
					#packagethingies[howmanytodelete-1].box.freeze = true
					#packagethingies[howmanytodelete-1].box.position.y = -10000000
					#
				#packagethingies[howmanytodelete-1].model.show()
				#packagethingies[howmanytodelete-1].position.y = packagethingies[howmanytodelete-1].position.y -100
			#howmanytodelete = howmanytodelete - 1
		#else:
			#isitonornot = false
			#
	#
#
#func foundbox():
	#whatroundweat = whatroundweat + 1
	#_ready()
	#
