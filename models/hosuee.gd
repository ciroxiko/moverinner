extends Node3D
@onready var whattodonow: Array = ["bathroom","kitchen","garage","bedroom"]
@onready var roomstorandomize: Array = ["bathroom","kitchen","garage","bedroom"]
@onready var placesforkitchen: Array = [$RANDOMLOCATIONS/kitchen/bathroom, $RANDOMLOCATIONS/kitchen/kitchen, $RANDOMLOCATIONS/kitchen/garage, $RANDOMLOCATIONS/kitchen/bedroom]
@onready var placesforgarage: Array = [$RANDOMLOCATIONS/garage/bathroom, $RANDOMLOCATIONS/garage/kitchen, $RANDOMLOCATIONS/garage/garage, $RANDOMLOCATIONS/garage/bedroom]
@onready var placesforbedroom: Array = [$RANDOMLOCATIONS/bedroom/bathroom, $RANDOMLOCATIONS/bedroom/kitchen, $RANDOMLOCATIONS/bedroom/garage, $RANDOMLOCATIONS/bedroom/bedroom]
@onready var placesforbathroom: Array = [$RANDOMLOCATIONS/bathroom/bathroom, $RANDOMLOCATIONS/bathroom/kitchen, $RANDOMLOCATIONS/bathroom/garage, $RANDOMLOCATIONS/bathroom/bedroom]
@onready var kitchen: MeshInstance3D = $Cube_003
@onready var garage: MeshInstance3D = $Cube_013
@onready var bathroom: MeshInstance3D = $Cube_009
@onready var bedroom: MeshInstance3D = $Cube_010
@onready var currentroomtoranomize
@onready var spotchooser
@onready var bathroomNOT:bool = false
@onready var bedroomNOT:bool = false
@onready var kitchenNOT:bool = false
@onready var garageNOT:bool = false
var bathroomOCCUPIED:bool = false
var kitchenOCCUPIED:bool = false
var garageOCCUPIED:bool = false
var bedroomOCCUPIED:bool = false
var whatnow = 4
var checkersofrooms = 1
var finishingup:bool = false

@onready var boxestodelete: Array = [0,1,2,3,4,5,6,7,8,9,10,11,12,13,14]
@onready var countsofboxes = int(randf_range(Settingsofsettings.boxesmin,Settingsofsettings.boxesmax))
@onready var boxes: Array = [$tableforkitchen,$oven,$fridge,$bathub,$sink,$toilet,$bedsidetabel1,$bedsidetabel2,$closet,$bed,$tablegarage,$shelf,$car,$couch,$rug]
@onready var packagesspots: Array = [$Cube_003/packagegoeshere1, $Cube_003/packagegoeshere2, $Cube_003/packagegoeshere3, $Cube_009/packagegoeshere4, $Cube_009/packagegoeshere5, $Cube_009/packagegoeshere6, $Cube_010/packagegoeshere7, $Cube_010/packagegoeshere8, $Cube_010/packagegoeshere9, $Cube_010/packagegoeshere10, $Cube_013/packagegoeshere11, $Cube_013/packagegoeshere12, $Cube_013/packagegoeshere13, $Cube/packagegoeshere14, $Cube/packagegoeshere15]
var boxphase = 1

func GETOUTbathroom():
	placesforbathroom[0] = null
	placesforbathroom[1] = null
	placesforbathroom[2] = null
	placesforbathroom[3] = null
	bathroom.call_deferred("free")

func GETOUTbedroom():
	placesforbedroom[0] = null
	placesforbedroom[1] = null
	placesforbedroom[2] = null
	placesforbedroom[3] = null
	bedroom.call_deferred("free")

func GETOUTkitchen():
	placesforkitchen[0] = null
	placesforkitchen[1] = null
	placesforkitchen[2] = null
	placesforkitchen[3] = null
	kitchen.call_deferred("free")

func GETOUTgarage():
	placesforgarage[0] = null
	placesforgarage[1] = null
	placesforgarage[2] = null
	placesforgarage[3] = null
	garage.call_deferred("free")

func GETOUTsecondfloor():
	$secondfloor.call_deferred("free")
	$Cube_005/StaticBody3D.position.z = 0
	$Cube_005.set_blend_shape_value(0,0)

func _ready() -> void:
	print(str("random number to get off ",countsofboxes + 1))
	

func _process(delta: float) -> void:
	if whattodonow.size() != 0:
		currentroomtoranomize = whattodonow.pick_random()
		if currentroomtoranomize == "bathroom":
			spotchooser = placesforbathroom.pick_random()
			if spotchooser != null:
				if spotchooser == $RANDOMLOCATIONS/bathroom/bathroom:
					if bathroomOCCUPIED == false:
						bathroom.position = $RANDOMLOCATIONS/bathroom/bathroom.position
						bathroom.rotation = $RANDOMLOCATIONS/bathroom/bathroom.rotation
						placesforbathroom[0] = null
						placesforkitchen[0] = null
						placesforgarage[0] = null
						placesforbedroom[0] = null
						bathroomOCCUPIED = true
					else:
						if placesforbathroom != null:
							#$Cube_009/packagegoeshere4.box.call_deferred("free")
							#$Cube_009/packagegoeshere5.box.call_deferred("free")
							#$Cube_009/packagegoeshere6.box.call_deferred("free")
							bathroom.call_deferred("free")
				if spotchooser == $RANDOMLOCATIONS/bathroom/kitchen:
					if kitchenOCCUPIED == false:
						bathroom.position = $RANDOMLOCATIONS/bathroom/kitchen.position
						bathroom.rotation = $RANDOMLOCATIONS/bathroom/kitchen.rotation
						placesforbathroom[1] = null
						placesforkitchen[1] = null
						placesforgarage[1] = null
						placesforbedroom[1] = null
						kitchenOCCUPIED = true
						$Cube_009/bathroomkitchen.position.z = 0.004
					else:
						if placesforbathroom != null:
							#$Cube_009/packagegoeshere4.box.call_deferred("free")
							#$Cube_009/packagegoeshere5.box.call_deferred("free")
							#$Cube_009/packagegoeshere6.box.call_deferred("free")
							bathroom.call_deferred("free")
				if spotchooser == $RANDOMLOCATIONS/bathroom/garage:
					if garageOCCUPIED == false:
						bathroom.position = $RANDOMLOCATIONS/bathroom/garage.position
						bathroom.rotation = $RANDOMLOCATIONS/bathroom/garage.rotation
						placesforbathroom[2] = null
						placesforkitchen[2] = null
						placesforgarage[2] = null
						placesforbedroom[2] = null
						garageOCCUPIED = true
						$Cube_009/bathroomgarage.position.z = 0.004
					else:
						if placesforbathroom != null:
							#$Cube_009/packagegoeshere4.box.call_deferred("free")
							#$Cube_009/packagegoeshere5.box.call_deferred("free")
							#$Cube_009/packagegoeshere6.box.call_deferred("free")
							bathroom.call_deferred("free")
				if spotchooser == $RANDOMLOCATIONS/bathroom/bedroom:
					if bedroomOCCUPIED == false:
						bathroom.position = $RANDOMLOCATIONS/bathroom/bedroom.position
						bathroom.rotation = $RANDOMLOCATIONS/bathroom/bedroom.rotation
						placesforbathroom[3] = null
						placesforkitchen[3] = null
						placesforgarage[3] = null
						placesforbedroom[3] = null
						bedroomOCCUPIED = true
					else:
						if placesforbathroom != null:
							#$Cube_009/packagegoeshere4.box.call_deferred("free")
							#$Cube_009/packagegoeshere5.box.call_deferred("free")
							#$Cube_009/packagegoeshere6.box.call_deferred("free")
							bathroom.call_deferred("free")
				print(str(currentroomtoranomize,spotchooser, " position: ",spotchooser.position, " rotation: ",spotchooser.rotation))
				whattodonow.erase("bathroom")
			#else:
				#whattodonow.erase("bathroom")
				#bathroom.queue_free()
		if currentroomtoranomize == "kitchen":
			spotchooser = placesforkitchen.pick_random()
			if spotchooser != null:
				if spotchooser == $RANDOMLOCATIONS/kitchen/bathroom:
					if bathroomOCCUPIED == false:
						kitchen.position = $RANDOMLOCATIONS/kitchen/bathroom.position
						kitchen.rotation = $RANDOMLOCATIONS/kitchen/bathroom.rotation
						placesforbathroom[0] = null
						placesforkitchen[0] = null
						placesforgarage[0] = null
						placesforbedroom[0] = null
						
						bathroomOCCUPIED = true
						$Cube_003/kitchenbathroom.position.z = 0.0
					else:
						if placesforkitchen != null:
							#$Cube_003/packagegoeshere1.box.call_deferred("free")
							#$Cube_003/packagegoeshere2.box.call_deferred("free")
							#$Cube_003/packagegoeshere3.box.call_deferred("free")
							kitchen.call_deferred("free")
				if spotchooser == $RANDOMLOCATIONS/kitchen/kitchen:
					if kitchenOCCUPIED == false:
						kitchen.position = $RANDOMLOCATIONS/kitchen/kitchen.position
						kitchen.rotation = $RANDOMLOCATIONS/kitchen/kitchen.rotation
						placesforbathroom[1] = null
						placesforkitchen[1] = null
						placesforgarage[1] = null
						placesforbedroom[1] = null
						kitchenOCCUPIED = true
					else:
						if placesforkitchen != null:
							#$Cube_003/packagegoeshere1.box.call_deferred("free")
							#$Cube_003/packagegoeshere2.box.call_deferred("free")
							#$Cube_003/packagegoeshere3.box.call_deferred("free")
							kitchen.call_deferred("free")
				if spotchooser == $RANDOMLOCATIONS/kitchen/garage:
					if garageOCCUPIED == false:
						kitchen.position = $RANDOMLOCATIONS/kitchen/garage.position
						kitchen.rotation = $RANDOMLOCATIONS/kitchen/garage.rotation
						placesforbathroom[2] = null
						placesforkitchen[2] = null
						placesforgarage[2] = null
						placesforbedroom[2] = null
						garageOCCUPIED = true
					else:
						if placesforkitchen != null:
							#$Cube_003/packagegoeshere1.box.call_deferred("free")
							#$Cube_003/packagegoeshere2.box.call_deferred("free")
							#$Cube_003/packagegoeshere3.box.call_deferred("free")
							kitchen.call_deferred("free")
				if spotchooser == $RANDOMLOCATIONS/kitchen/bedroom:
					if bedroomOCCUPIED == false:
						kitchen.position = $RANDOMLOCATIONS/kitchen/bedroom.position
						kitchen.rotation = $RANDOMLOCATIONS/kitchen/bedroom.rotation
						placesforbathroom[3] = null
						placesforkitchen[3] = null
						placesforgarage[3] = null
						placesforbedroom[3] = null
						bedroomOCCUPIED = true
						$Cube_003/kitchenbedroom.position.z = 0.0
					else:
						if placesforkitchen != null:
							#$Cube_003/packagegoeshere1.box.call_deferred("free")
							#$Cube_003/packagegoeshere2.box.call_deferred("free")
							#$Cube_003/packagegoeshere3.box.call_deferred("free")
							kitchen.call_deferred("free")
				print(str(currentroomtoranomize,spotchooser, " position: ",spotchooser.position, " rotation: ",spotchooser.rotation))
				whattodonow.erase("kitchen")
			#else:
				#whattodonow.erase("kitchen")
				#kitchen.queue_free()
		if currentroomtoranomize == "garage":
			spotchooser = placesforgarage.pick_random()
			if spotchooser != null:
				if spotchooser == $RANDOMLOCATIONS/garage/bathroom:
					if bathroomOCCUPIED == false:
						garage.position = $RANDOMLOCATIONS/garage/bathroom.position
						garage.rotation = $RANDOMLOCATIONS/garage/bathroom.rotation
						placesforbathroom[0] = null
						placesforkitchen[0] = null
						placesforgarage[0] = null
						placesforbedroom[0] = null
						$Cube_013/garagebathroom.position.z = 0.004
						bathroomOCCUPIED = true
						$Cube_018.position.y = -20
					else:
						if placesforgarage != null:
							#$Cube_013/packagegoeshere11.box.call_deferred("free")
							#$Cube_013/packagegoeshere12.box.call_deferred("free")
							#$Cube_013/packagegoeshere13.box.call_deferred("free")
							garage.call_deferred("free")
				if spotchooser == $RANDOMLOCATIONS/garage/kitchen:
					if kitchenOCCUPIED == false:
						garage.position = $RANDOMLOCATIONS/garage/kitchen.position
						garage.rotation = $RANDOMLOCATIONS/garage/kitchen.rotation
						placesforbathroom[1] = null
						placesforkitchen[1] = null
						placesforgarage[1] = null
						placesforbedroom[1] = null
						kitchenOCCUPIED = true
						$Cube_013/garagekitchen.position.z = 0.0035
						$Cube_018.position.y = -20
					else:
						if placesforgarage != null:
							#$Cube_013/packagegoeshere11.box.call_deferred("free")
							#$Cube_013/packagegoeshere12.box.call_deferred("free")
							#$Cube_013/packagegoeshere13.box.call_deferred("free")
							garage.call_deferred("free")
				if spotchooser == $RANDOMLOCATIONS/garage/garage:
					if garageOCCUPIED == false:
						garage.position = $RANDOMLOCATIONS/garage/garage.position
						garage.rotation = $RANDOMLOCATIONS/garage/garage.rotation
						placesforbathroom[2] = null
						placesforkitchen[2] = null
						placesforgarage[2] = null
						placesforbedroom[2] = null
						garageOCCUPIED = true
					else:
						if placesforgarage != null:
							#$Cube_013/packagegoeshere11.box.call_deferred("free")
							#$Cube_013/packagegoeshere12.box.call_deferred("free")
							#$Cube_013/packagegoeshere13.box.call_deferred("free")
							garage.call_deferred("free")
				if spotchooser == $RANDOMLOCATIONS/garage/bedroom:
					if bedroomOCCUPIED == false:
						garage.position = $RANDOMLOCATIONS/garage/bedroom.position
						garage.rotation = $RANDOMLOCATIONS/garage/bedroom.rotation
						placesforbathroom[3] = null
						placesforkitchen[3] = null
						placesforgarage[3] = null
						placesforbedroom[3] = null
						$Cube_013/garagebathroom.position.z = 0.004
						bedroomOCCUPIED = true
						$Cube_018.position.y = -20
					else:
						if placesforgarage != null:
							#$Cube_013/packagegoeshere11.box.call_deferred("free")
							#$Cube_013/packagegoeshere12.box.call_deferred("free")
							#$Cube_013/packagegoeshere13.box.call_deferred("free")
							garage.call_deferred("free")
				print(str(currentroomtoranomize,spotchooser, " position: ",spotchooser.position, " rotation: ",spotchooser.rotation))
				whattodonow.erase("garage")
			#else:
				#garageinkitchenplace = false
				#whattodonow.erase("garage")
				#garage.queue_free()
		if currentroomtoranomize == "bedroom":
			spotchooser = placesforbedroom.pick_random()
			if spotchooser != null:
				if spotchooser == $RANDOMLOCATIONS/bedroom/bathroom:
					if bathroomOCCUPIED == false:
						bedroom.position = $RANDOMLOCATIONS/bedroom/bathroom.position
						bedroom.rotation = $RANDOMLOCATIONS/bedroom/bathroom.rotation
						placesforbathroom[0] = null
						placesforkitchen[0] = null
						placesforgarage[0] = null
						placesforbedroom[0] = null
						bathroomOCCUPIED = true
					else:
						if placesforbedroom != null:
							#$Cube_010/packagegoeshere10.box.call_deferred("free")
							#$Cube_010/packagegoeshere9.box.call_deferred("free")
							#$Cube_010/packagegoeshere8.box.call_deferred("free")
							#$Cube_010/packagegoeshere7.box.call_deferred("free")
							bedroom.call_deferred("free")
				if spotchooser == $RANDOMLOCATIONS/bedroom/kitchen:
					if kitchenOCCUPIED == false:
						bedroom.position = $RANDOMLOCATIONS/bedroom/kitchen.position
						bedroom.rotation = $RANDOMLOCATIONS/bedroom/kitchen.rotation
						placesforbathroom[1] = null
						placesforkitchen[1] = null
						placesforgarage[1] = null
						placesforbedroom[1] = null
						kitchenOCCUPIED = true
						$Cube_010/bedroomkitchen.position.z = 0.004
					else:
						if placesforbedroom != null:
							#$Cube_010/packagegoeshere10.box.call_deferred("free")
							#$Cube_010/packagegoeshere9.box.call_deferred("free")
							#$Cube_010/packagegoeshere8.box.call_deferred("free")
							#$Cube_010/packagegoeshere7.box.call_deferred("free")
							bedroom.call_deferred("free")
				if spotchooser == $RANDOMLOCATIONS/bedroom/garage:
					if garageOCCUPIED == false:
						bedroom.position = $RANDOMLOCATIONS/bedroom/garage.position
						bedroom.rotation = $RANDOMLOCATIONS/bedroom/garage.rotation
						placesforbathroom[2] = null
						placesforkitchen[2] = null
						placesforgarage[2] = null
						placesforbedroom[2] = null
						garageOCCUPIED = true
						$Cube_010/bedroomgarage.position.z = 0.004
					else:
						if placesforbedroom != null:
							#$Cube_010/packagegoeshere10.box.call_deferred("free")
							#$Cube_010/packagegoeshere9.box.call_deferred("free")
							#$Cube_010/packagegoeshere8.box.call_deferred("free")
							#$Cube_010/packagegoeshere7.box.call_deferred("free")
							bedroom.call_deferred("free")
				if spotchooser == $RANDOMLOCATIONS/bedroom/bedroom:
					if bedroomOCCUPIED == false:
						bedroom.position = $RANDOMLOCATIONS/bedroom/bedroom.position
						bedroom.rotation = $RANDOMLOCATIONS/bedroom/bedroom.rotation
						placesforbathroom[3] = null
						placesforkitchen[3] = null
						placesforgarage[3] = null
						placesforbedroom[3] = null
						bedroomOCCUPIED = true
					else:
						if placesforbedroom != null:
							#$Cube_010/packagegoeshere10.box.call_deferred("free")
							#$Cube_010/packagegoeshere9.box.call_deferred("free")
							#$Cube_010/packagegoeshere8.box.call_deferred("free")
							#$Cube_010/packagegoeshere7.box.call_deferred("free")
							bedroom.call_deferred("free")
				print(str(currentroomtoranomize,spotchooser, " position: ",spotchooser.position, " rotation: ",spotchooser.rotation))
				whattodonow.erase("bedroom")
			#else:
				#whattodonow.erase("bedroom")
				#bedroom.queue_free()
	else:
		if checkersofrooms != 0:
			if bathroom.position == $RANDOMLOCATIONS/bathroom/garage.position and bedroom.position == $RANDOMLOCATIONS/bedroom/kitchen.position and kitchen.position == $RANDOMLOCATIONS/kitchen/bathroom.position:
				$Cube_009.position = $bathroomfromgarage.position
				$Cube_009.rotation = $bathroomfromgarage.rotation
			if bathroom.position == $RANDOMLOCATIONS/bathroom/garage.position and garage.position == $RANDOMLOCATIONS/garage/kitchen.position and kitchen.position == $RANDOMLOCATIONS/kitchen/bathroom.position:
				$Cube_009.position = $bathroomfromgarage.position
				$Cube_009.rotation = $bathroomfromgarage.rotation
			if bedroom.position == $RANDOMLOCATIONS/bedroom/garage.position and bathroom.position == $RANDOMLOCATIONS/bathroom/kitchen.position and kitchen.position == $RANDOMLOCATIONS/kitchen/bathroom.position:
				bedroom.position = $bedroomfromgarage.position
				bedroom.rotation = $bedroomfromgarage.rotation
			if bedroom.position == $RANDOMLOCATIONS/bedroom/garage.position and bathroom == null:
				if garage.position == $RANDOMLOCATIONS/garage/kitchen.position and kitchen.position == $RANDOMLOCATIONS/kitchen/bathroom.position:
					bedroom.position = $bedroomfromgarage.position
					bedroom.rotation = $bedroomfromgarage.rotation
				elif bathroom.position == $RANDOMLOCATIONS/bathroom/kitchen.position and kitchen.position == $RANDOMLOCATIONS/kitchen/bedroom.position:
					bedroom.position = $bedroombutonthebathroomhroughthekitchenthankstogarage.position
					bedroom.rotation = $bedroombutonthebathroomhroughthekitchenthankstogarage.rotation
			if bedroom.position == $RANDOMLOCATIONS/bedroom/garage.position and garage.position == $RANDOMLOCATIONS/garage/kitchen.position and kitchen.position == $RANDOMLOCATIONS/kitchen/bathroom.position:
				bedroom.position = $bedroomfromgarage.position
				bedroom.rotation = $bedroomfromgarage.rotation
			if bedroom.position == $RANDOMLOCATIONS/bedroom/garage.position and bathroom.position == $RANDOMLOCATIONS/bathroom/kitchen.position and kitchen.position == $RANDOMLOCATIONS/kitchen/bedroom.position:
				bedroom.position = $bedroombutonthebathroomhroughthekitchenthankstogarage.position
				bedroom.rotation = $bedroombutonthebathroomhroughthekitchenthankstogarage.rotation
			if bedroom.position == $RANDOMLOCATIONS/bedroom/garage.position and garage.position == $RANDOMLOCATIONS/garage/kitchen.position and kitchen.position == $RANDOMLOCATIONS/kitchen/bedroom.position:
				bedroom.position = $bedroombutonthebathroomhroughthekitchenthankstogarage.position
				bedroom.rotation = $bedroombutonthebathroomhroughthekitchenthankstogarage.rotation
			
			if garage.position == $RANDOMLOCATIONS/garage/garage.position and bedroom.position == $RANDOMLOCATIONS/bedroom/kitchen.position and kitchen.position == $RANDOMLOCATIONS/kitchen/bathroom.position:
				garage.position = $garagebutonthebathroomside.position
				garage.rotation = $garagebutonthebathroomside.rotation
			if garage.position == $RANDOMLOCATIONS/garage/garage.position and bathroom.position == $RANDOMLOCATIONS/bathroom/kitchen.position and kitchen.position == $RANDOMLOCATIONS/kitchen/bathroom.position:
				garage.position = $garagebutonthebathroomside.position
				garage.rotation = $garagebutonthebathroomside.rotation
			#if garage.position == $garageduetogaragebathandbed.position and bathroom.position == $RANDOMLOCATIONS/bathroom/kitchen.position and kitchen.position == $RANDOMLOCATIONS/kitchen/bathroom.position and kitchen == null:
				#garage.queue_free()
			if garage.position == $RANDOMLOCATIONS/garage/garage.position and bedroom.position == $RANDOMLOCATIONS/bedroom/kitchen.position and kitchen.position == $RANDOMLOCATIONS/kitchen/bedroom.position:
				if kitchen != null:
					garage.position = $garageduetogaragebathandbed.position
					garage.rotation = $garageduetogaragebathandbed.rotation
					$Cube_013/garagebathroom.position.z = -0.046
					$Cube_013/garagekitchen.position.z = -0.076
				else:
					garage.call_deferred("free")
			if garage.position == $RANDOMLOCATIONS/garage/garage.position and bathroom.position == $RANDOMLOCATIONS/bathroom/kitchen.position and kitchen.position == $RANDOMLOCATIONS/kitchen/bedroom.position:
				if kitchen != null:
					garage.position = $garageduetogaragebathandbed.position
					garage.rotation = $garageduetogaragebathandbed.rotation
					kitchen.position = $RANDOMLOCATIONS/kitchen/garage.position
					kitchen.rotation = $RANDOMLOCATIONS/kitchen/garage.rotation
				else:
					garage.call_deferred("free")
			if garage.position == $RANDOMLOCATIONS/garage/kitchen.position and kitchen.position == $RANDOMLOCATIONS/kitchen/bedroom.position and bedroom.position != $RANDOMLOCATIONS/bedroom/garage.position and bathroom.position != $RANDOMLOCATIONS/bathroom/garage.position:
				var randomvar = int(randf_range(0,1))
				if bedroom.position != $RANDOMLOCATIONS/bedroom/bathroom.position:
					if randomvar == 0:
						kitchen.position = $RANDOMLOCATIONS/kitchen/garage.position
						kitchen.rotation = $RANDOMLOCATIONS/kitchen/garage.rotation
						bedroom.position = $RANDOMLOCATIONS/bedroom/bedroom.position
						bedroom.rotation = $RANDOMLOCATIONS/bedroom/bedroom.rotation
						garage.position = $RANDOMLOCATIONS/garage/kitchen.position
						garage.rotation = $RANDOMLOCATIONS/garage/kitchen.rotation
					else:
						garage.position = $garageduetogaragebathandbed.position
						garage.rotation = $garageduetogaragebathandbed.rotation
						$Cube_013/garagebathroom.position.z = -0.046
						$Cube_013/garagekitchen.position.z = -0.076
						bedroom.position = $RANDOMLOCATIONS/bedroom/kitchen.position
						bedroom.rotation = $RANDOMLOCATIONS/bedroom/kitchen.rotation
						$Cube_010/bedroomgarage.position.z = -0.046
						$Cube_010/bedroomkitchen.position.z = 0.004
			if garage.position == $RANDOMLOCATIONS/garage/kitchen.position and kitchen.position == $RANDOMLOCATIONS/kitchen/bedroom.position and bathroom.position == null:
				var randomvar = int(randf_range(0,1))
				if randomvar == 0:
					kitchen.position = $RANDOMLOCATIONS/kitchen/garage.position
					kitchen.rotation = $RANDOMLOCATIONS/kitchen/garage.rotation
				else:
					garage.position = $garageduetogaragebathandbed.position
					garage.rotation = $garageduetogaragebathandbed.rotation
			#if garage.position == $RANDOMLOCATIONS/garage/kitchen.position and kitchen.position == $RANDOMLOCATIONS/kitchen/bedroom.position and bedroom.position == $RANDOMLOCATIONS/bedroom/garage.position:
				#kitchen.position = $RANDOMLOCATIONS/kitchen/garage.position
				#kitchen.rotation = $RANDOMLOCATIONS/kitchen/garage.rotation
				#bedroom.position = $bedroomkitchengarage.position
				#bedroom.rotation = $bedroomkitchengarage.rotation
			if garage.position == $RANDOMLOCATIONS/garage/kitchen.position and kitchen.position == $RANDOMLOCATIONS/kitchen/bedroom.position and bathroom.position == $RANDOMLOCATIONS/bathroom/garage.position:
				bathroom.position = $RANDOMLOCATIONS/bathroom/kitchen.position
				bathroom.rotation = $RANDOMLOCATIONS/bathroom/kitchen.rotation
				$Cube_009/bathroomkitchen.position.z = 0.004
				$Cube_009/bathroomgarage.position.z = -0.046
				garage.position = $garageduetogaragebathandbed.position
				garage.rotation = $garageduetogaragebathandbed.rotation
			#if bedroom.position != $RANDOMLOCATIONS/bedrooom/kitchen.position and bathroom.position != $RANDOMLOCATIONS/bathroom/kitchen.position and kitchen.position != $RANDOMLOCATIONS/kitchen/kitchen.position and garage.position != $RANDOMLOCATIONS/garage/kitchen.position:
				#$Cube_006.position.y = 0.36
			if bedroom.position == $RANDOMLOCATIONS/bedroom/garage.position and bathroom.position == $RANDOMLOCATIONS/bathroom/kitchen.position and kitchen.position == $RANDOMLOCATIONS/kitchen/bedroom.position:
				bedroom.call_deferred("free")
			#if bedroom.position == $RANDOMLOCATIONS/bedroom/garage.position and garage.position == $RANDOMLOCATIONS/garage/kitchen.position and kitchen.position == $RANDOMLOCATIONS/kitchen/bedroom.position:
				#if $bed != null:
					#$bed.queue_free()
				#if $closet != null:
					#$closet.queue_free()
				#if $bedsidetabel2 != null:
					#$bedsidetabel2.queue_free()
				#if $bedsidetabel1 != null:
					#$bedsidetabel1.queue_free()
			#if kitchen.position == $RANDOMLOCATIONS/kitchen/garage.position and garage.position == $RANDOMLOCATIONS/garage/bathroom.position:
				#kitchen.position = $kitchenspotforwhengarageisatbathroom.position
				#kitchen.rotation = $kitchenspotforwhengarageisatbathroom.rotation
				#print("yeahmakethisbeconnecteddtothegarage")
			#if kitchen.position == $RANDOMLOCATIONS/kitchen/garage.position and garage.position == $RANDOMLOCATIONS/garage/bedroom.position:
				#kitchen.position = $kitchenspotforwhengarageisatbedroom.position
				#kitchen.rotation = $kitchenspotforwhengarageisatbedroom.rotation
			if bathroom.position == $RANDOMLOCATIONS/bathroom/garage.position and bedroom.position == $RANDOMLOCATIONS/bedroom/kitchen.position and kitchen.position == $RANDOMLOCATIONS/kitchen/bedroom.position:
				bathroom.call_deferred("free")
			if garage.position == $RANDOMLOCATIONS/garage/kitchen.position and bedroom.position == $RANDOMLOCATIONS/bedroom/garage.position and bathroom == null:
				bedroom.position = $bedroomfromgarage.position
				bedroom.rotation = $bedroomfromgarage.rotation
			if kitchen.position == $RANDOMLOCATIONS/kitchen/garage.position and garage.position != $RANDOMLOCATIONS/garage/kitchen.position:
				if garage.position == $RANDOMLOCATIONS/garage/bathroom.position:
					kitchen.position = $kitchenspotforwhengarageisatbathroom.position
					kitchen.rotation = $kitchenspotforwhengarageisatbathroom.rotation
				elif garage.position == $RANDOMLOCATIONS/garage/bedroom.position:
					kitchen.position = $kitchenspotforwhengarageisatbedroom.position
					kitchen.rotation = $kitchenspotforwhengarageisatbedroom.rotation
			#if kitchen.position == $RANDOMLOCATIONS/kitchen/bedroom.position and garage.position != $RANDOMLOCATIONS/garage/garage.position:
				#get_tree().quit()
			checkersofrooms = checkersofrooms -1
	if boxphase == 1:
		if countsofboxes != 0:
			boxestodelete.shuffle()
			boxestodelete.erase(countsofboxes)
			countsofboxes = countsofboxes - 1
			#print(countsofboxes)
			#print(boxestodelete.size())
		else:
			boxphase = 2
	else:
		if boxphase == 2:
			if boxestodelete.is_empty() == false:
				countsofboxes = boxestodelete.size()
				if countsofboxes != 0:
					countsofboxes = countsofboxes - 1
					boxestodelete.remove_at(0)
					if boxestodelete.is_empty() != true:
						if boxes[countsofboxes] != null:
							boxes[countsofboxes].call_deferred("free")
						if packagesspots[countsofboxes] != null:
							packagesspots[countsofboxes].model.show()
							packagesspots[countsofboxes].call_deferred("free")
					boxestodelete.shuffle()
			else:
				if kitchen == null:
					var fridge = find_child("fridge")
					var tableforkitchen = find_child("tableforkitchen")
					if fridge != null:
						$fridge.call_deferred("free")
					if tableforkitchen != null:
						$tableforkitchen.call_deferred("free")
				if bedroom == null:
					var bed = find_child("bed")
					var bedsidetabel1 = find_child("bedsidetabel1")
					var bedsidetabel2 = find_child("bedsidetabel2")
					var closet = find_child("closet")
					if bed != null:
						$bed.call_deferred("free")
					if bedsidetabel1 != null:
						$bedsidetabel1.call_deferred("free")
					if bedsidetabel2 != null:
						$bedsidetabel2.call_deferred("free")
					if closet != null:
						$closet.call_deferred("free")
				if garage == null:
					var tablegarage = find_child("tablegarage")
					var car = find_child("car")
					var shelf = find_child("shelf")
					if tablegarage != null:
						$tablegarage.call_deferred("free")
					if car != null:
						$car.call_deferred("free")
					if shelf != null:
						$shelf.call_deferred("free")
				if bathroom == null:
					var sink = find_child("sink")
					var bathub = find_child("bathub")
					var toilet = find_child("toilet")
					if sink != null:
						$sink.call_deferred("free")
					if bathub != null:
						$bathub.call_deferred("free")
					if toilet != null:
						$toilet.call_deferred("free")
				boxphase = 0

#FIGURE HTIS OUT!!!
