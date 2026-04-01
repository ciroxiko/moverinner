extends Node3D
@export var iswinningallowed: bool = true
var winning = false
var miniseconds: int
var seconds: int
var minutes: int
var finaltime: int
var winnindetector = false
var readingup = false
var howmanyboxesout = int(randf_range(3,14))
@onready var howmanyboxes = get_tree().get_nodes_in_group("pickable")
func _ready() -> void:
	Settingsofsettings.timeasofnow = Settingsofsettings.initialtimer
	Settingsofsettings.COMITMENT = false
	Settingsofsettings.left = false
	if iswinningallowed == true:
		Settingsofsettings.won = false
	else:
		Settingsofsettings.won = true
	Settingsofsettings.lastlevelthatwasonce = Settingsofsettings.levelitisasofnow - 1
	

func _process(delta: float) -> void:
	howmanyboxes = get_tree().get_nodes_in_group("pickable")
	#if howmanyboxesout != 0:
		#howmanyboxes.shuffle()
		#howmanyboxes[1].queue_free()
		#howmanyboxesout = howmanyboxesout - 1
	if winning == false:
		if howmanyboxes.size() == 0:
			Settingsofsettings.won = true
			winning = true
			await get_tree().create_timer(1).timeout
			wincalculate()
			if iswinningallowed == true:
				$AudioStreamPlayer.play()
				miniseconds = fmod(finaltime * 1000.0,1000.0)
				seconds = fmod(finaltime, 60)
				minutes = finaltime / 60
				$Label.show()
				$Label2.show()
				$Label2.text = str("you took... ",str("%02d:" % minutes,"%02d:" % seconds, "%02d" % miniseconds)," Good Job!")
				await get_tree().create_timer(5).timeout
				$Label3.show()
	if Settingsofsettings.COMITMENT == true:
		$Label.hide()
		$Label2.hide()
		$Label3.hide()
	if Settingsofsettings.left == true:
		$Label.hide()
		$Label2.hide()
		$Label3.hide()

func wincalculate():
	if winnindetector == false:
		finaltime = Settingsofsettings.initialtimer - Settingsofsettings.currenttime
		Settingsofsettings.finaltimer = finaltime
		winnindetector = true
