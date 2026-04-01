extends Control
@onready var leveltoplaycutscen = Settingsofsettings.levelitisasofnow
var progress = []
var scenename
var scene_load_status = 0
var getout
func _ready():
	$cargando.text = "Loading the game..."
	if Settingsofsettings.currentphase != 0:
		if Settingsofsettings.levelitisasofnow != 5:
			scenename = "res://levels/level1.tscn"
			ResourceLoader.load_threaded_request(scenename)
		else:
			if Settingsofsettings.currentphase == 1:
				scenename ="res://levels/EXPLODETHEHOUSE.tscn"
			if Settingsofsettings.currentphase == 2:
				scenename ="res://levels/upsidedownlevel.tscn"
			if Settingsofsettings.currentphase == 3:
				scenename ="res://levels/cowsMAD.tscn"
			if Settingsofsettings.currentphase == 4:
				scenename ="res://levels/packitupfellas.tscn"
			if Settingsofsettings.currentphase == 5:
				scenename ="res://levels/node_3d.res"
			ResourceLoader.load_threaded_request(scenename)
	else:
		if Settingsofsettings.levelitisasofnow != 5:
			scenename = "res://levels/tutorials.tscn"
			ResourceLoader.load_threaded_request(scenename)
		else:
			scenename ="res://levels/lightsinlevel.tscn"
			ResourceLoader.load_threaded_request(scenename)

func _process(delta):
	if Settingsofsettings.levelitisasofnow == 5:
		scene_load_status = ResourceLoader.load_threaded_get_status(scenename,progress)
		if scene_load_status == ResourceLoader.THREAD_LOAD_IN_PROGRESS:
			$loadtime.text = str(floor(progress[0]*100)) + "%"
		else:
			$loadtime.text = "DONE"
		if scene_load_status == ResourceLoader.THREAD_LOAD_LOADED:
			$loadtime.text = "DONE"
			var newscene = ResourceLoader.load_threaded_get(scenename)
			getout = newscene
			await $titlecard/AnimationPlayer.animation_finished
			get_tree().change_scene_to_packed(getout)
	else:
		scene_load_status = ResourceLoader.load_threaded_get_status(scenename,progress)
		if scene_load_status == ResourceLoader.THREAD_LOAD_IN_PROGRESS:
			$loadtime.text = str(floor(progress[0]*100)) + "%"
		else:
			$loadtime.text = "DONE"
		if scene_load_status == ResourceLoader.THREAD_LOAD_LOADED:
			$loadtime.text = "DONE"
			var newscene = ResourceLoader.load_threaded_get(scenename)
			getout = newscene
			get_tree().change_scene_to_packed(getout)
