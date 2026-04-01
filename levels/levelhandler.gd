extends Node3D
var handlelevelhandler: bool = true

# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	if handlelevelhandler == true:
		if Settingsofsettings.currentphase == 0:
			if Settingsofsettings.levelitisasofnow == 1:
				#$"../HOSUEE".position.y = -57.999
				$"../HOSUEE".placesforkitchen.fill(null)
				$"../HOSUEE".placesforbedroom.fill(null)
				$"../HOSUEE".placesforbathroom.fill(null)
				$"../HOSUEE".GETOUTsecondfloor()
				$"../HOSUEE".placesforgarage.fill(null)
			if Settingsofsettings.levelitisasofnow == 2:
				$"../HOSUEE".placesforkitchen.fill(null)
				$"../HOSUEE".placesforbedroom.fill(null)
				$"../HOSUEE".placesforbathroom.fill(null)
				$"../HOSUEE".GETOUTsecondfloor()
				$"../HOSUEE".placesforgarage.fill(null)
				handlelevelhandler = false
			if Settingsofsettings.levelitisasofnow == 3:
				$"../HOSUEE".GETOUTsecondfloor()
				handlelevelhandler = false
			if Settingsofsettings.levelitisasofnow == 4:
				$"../HOSUEE".GETOUTgarage()
				$"../HOSUEE".GETOUTsecondfloor()
				handlelevelhandler = false
			if Settingsofsettings.levelitisasofnow == 5:
				$"../HOSUEE".GETOUTsecondfloor()
				handlelevelhandler = false
		if Settingsofsettings.currentphase == 1:
			if Settingsofsettings.levelitisasofnow == 1:
				$"../HOSUEE".GETOUTkitchen()
				$"../HOSUEE".GETOUTbathroom()
				$"../HOSUEE".GETOUTbedroom()
				$"../HOSUEE".GETOUTsecondfloor()
				$"../HOSUEE".placesforgarage[2] = null
				handlelevelhandler = false
			if Settingsofsettings.levelitisasofnow == 2:
				$"../HOSUEE".GETOUTkitchen()
				$"../HOSUEE".GETOUTbathroom()
				$"../HOSUEE".GETOUTsecondfloor()
				$"../HOSUEE".placesforgarage[2] = null
				$"../HOSUEE".placesforbedroom[2] = null
				handlelevelhandler = false
			if Settingsofsettings.levelitisasofnow == 3:
				$"../HOSUEE".GETOUTbathroom()
				$"../HOSUEE".GETOUTsecondfloor()
				handlelevelhandler = false
			if Settingsofsettings.levelitisasofnow == 4:
				$"../HOSUEE".GETOUTgarage()
				$"../HOSUEE".GETOUTsecondfloor()
				handlelevelhandler = false
			if Settingsofsettings.levelitisasofnow == 5:
				$"../HOSUEE".GETOUTsecondfloor()
				handlelevelhandler = false
		if Settingsofsettings.currentphase == 2:
			if Settingsofsettings.levelitisasofnow == 1:
				$"../HOSUEE".GETOUTgarage()
				$"../HOSUEE".GETOUTbathroom()
				$"../HOSUEE".GETOUTbedroom()
				$"../HOSUEE".GETOUTsecondfloor()
				$"../HOSUEE".placesforkitchen[2] = null
				handlelevelhandler = false
			if Settingsofsettings.levelitisasofnow == 2:
				$"../HOSUEE".GETOUTgarage()
				$"../HOSUEE".GETOUTbedroom()
				$"../HOSUEE".GETOUTsecondfloor()
				$"../HOSUEE".placesforkitchen[2] = null
				handlelevelhandler = false
			if Settingsofsettings.levelitisasofnow == 3:
				$"../HOSUEE".GETOUTgarage()
				$"../HOSUEE".GETOUTsecondfloor()
				$"../HOSUEE".placesforkitchen[2] = null
				handlelevelhandler = false
			if Settingsofsettings.levelitisasofnow == 4:
				handlelevelhandler = false
		if Settingsofsettings.currentphase == 3:
			if Settingsofsettings.levelitisasofnow == 1:
				$"../HOSUEE".GETOUTbathroom()
				$"../HOSUEE".GETOUTbedroom()
				$"../HOSUEE".GETOUTsecondfloor()
				handlelevelhandler = false
			if Settingsofsettings.levelitisasofnow == 2:
				$"../HOSUEE".GETOUTgarage()
				$"../HOSUEE".GETOUTbedroom()
				$"../HOSUEE".placesforkitchen[2] = null
				$"../HOSUEE".placesforbathroom[2] = null
				handlelevelhandler = false
			if Settingsofsettings.levelitisasofnow == 3:
				$"../HOSUEE".GETOUTbathroom()
				handlelevelhandler = false
			if Settingsofsettings.levelitisasofnow == 4:
				handlelevelhandler = false
		if Settingsofsettings.currentphase == 4:
			if Settingsofsettings.levelitisasofnow == 1:
				handlelevelhandler = false
			if Settingsofsettings.levelitisasofnow == 2:
				$"../HOSUEE".GETOUTsecondfloor()
				handlelevelhandler = false
			if Settingsofsettings.levelitisasofnow == 3:
				handlelevelhandler = false
			if Settingsofsettings.levelitisasofnow == 4:
				handlelevelhandler = false
		if Settingsofsettings.currentphase == 5:
			if Settingsofsettings.levelitisasofnow == 1:
				handlelevelhandler = false
			if Settingsofsettings.levelitisasofnow == 2:
				handlelevelhandler = false
			if Settingsofsettings.levelitisasofnow == 3:
				handlelevelhandler = false
			if Settingsofsettings.levelitisasofnow == 4:
				handlelevelhandler = false
