extends AnimatedSprite2D
var startred: bool = false
var talking: bool = false
var dialogleft: int = 0
#var expression: String = "0"
@onready var boxmandialogueSTART: Array = ["Hey, im box man! welcome to the 'move inner' box hasty inhabitings move in er training program!","welcome to the tutorial phase,, we will go over ALL you need to know to prepare yourself for the job.","crouch right into that house and follow the writting on the walls,,","I left those up by myself btw! they're some hints to help you guide yourself around the workplace.","btw you walk with 'WASD' or Arrow Keys..","this level is mostly just about hte basics of the movement,, each tutorial level will explain some different aspect"]
@onready var boxmandialogueWIN: Array = ["GREAT JOB.","Press 'show results',, this'll display your total score, WHICH is determined by the time you took to finish the job!!","just uh,, go to the Next level now.."]
@onready var boxmandialogueLEVEL2: Array = ["You're pretty good at this!, lets uh,, keep goin..","you see that box over there?","head towards it and pick it up with [F] then head inside,, its time to teach you about boxes!","as always,, follow the texts on the walls."]
@onready var boxmandialogueLEVEL3: Array = ["ok lets change things up a bit...","test time!","just uh, go in there and place them boxes in their respective places!","do remember though,, not all houses have the same structure!","rooms will be in different places most of time, but the stuff inside? same place everytime.","best of luck, you'll have 4 minutes to pass this, its ALOT of time I know but im sure you'll do just fine.","remember, you're paid by the second! dont take too long!","boxman OUT!"]
@onready var boxmandialogueLEVEL4: Array = ["great job so far!","BUT here comes the MOST important lesson,,,","'commitment'","commitment is a very important yet optional thing in this line of work,","whenever you finish your job of moving everything in, you get two choices.","go back to the truck","oor","fully commit to bettering the enviroment of the client","here at H.I.corp,, we truly appreciate employee incentive,","so much so that if you were to FULLY commit to bettering the residents home, we'll give you extra time as a bonus.","of course, the bonus would depend on the ammount of commitment you put into it.","if you were to attempt fully commit but then bail on it half way through,","we would be legally required to take a quarter of your bonus time gained off.","remember, time is of the essence.", "can't exactly stretch it forever yknow","...anywho,","best of luck!"]
@onready var boxmandialogueLEVEL5: Array = ["well, here we are,","last part of the tutorial phase!","specifically, THE CHALLENGE LEVEL of the phase!","every last level from a phase ends with a CHALLENGE LEVEL.","a level that challenges the employee's skills with extra obligatory objectives to complete whilst completing the main objective too!","in this one specifically you'll have to ALSO take care of moving in the lights of the house's rooms,","remember, we recommend putting the living room light first so you dont get lost in the dark,","other than that... good luck!","if you've gotten this far im sure you'll be able to do this no problem.","pleasure teachin you da ropes. bye!"]
# Called when the node enters the scene tree for the first time.
func boxmanTALKboxman(dialogrn: int,expression: int,dialogtrack: Array) -> void:
	if startred == true:
		if dialogleft != 1:
			$Sprite2D.show()
			$Sprite2D/Label.text = dialogtrack[dialogrn]
			$AnimationPlayer.play("dialog")
			play(str("talk",expression))
			dialogleft = dialogleft - 1
		else:
			play("talk0")
			$Sprite2D.hide()
	else:
		$Sprite2D.show()
		$Sprite2D/Label.text = dialogtrack[dialogrn]
		$AnimationPlayer.play("dialog")
		play(str("talk",str(expression)))
		dialogleft=dialogtrack.size()
		startred = true
