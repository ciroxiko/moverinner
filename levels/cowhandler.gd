extends Node3D
var randomgrouptoattack= int(randf_range(0,3))
@onready var kidsoftheparenttodeactivate:Array
@onready var counterofthekidsofthegroup = 0
@onready var cowsattacks: Array = [$group1, $group2, $group3, $group4]
@onready var onechosen: Node3D
var currentammountofcowattacks: int
# Called when the node enters the scene tree for the first time.
	

# Called every frame. 'delta' is the elapsed time since the previous frame.
func cowspawn():
	
	$AnimationPlayer.play("COWALAERT")
	onechosen.show()

func _process(delta: float) -> void:
	if counterofthekidsofthegroup != 0:
		counterofthekidsofthegroup = counterofthekidsofthegroup - 1
		kidsoftheparenttodeactivate[counterofthekidsofthegroup].on = true
		kidsoftheparenttodeactivate[counterofthekidsofthegroup].kicked = false
		kidsoftheparenttodeactivate[counterofthekidsofthegroup].show()


func _on_timer_timeout() -> void:
	if randomgrouptoattack == 0:
		currentammountofcowattacks = 3
		randomgrouptoattack=int(randf_range(0,currentammountofcowattacks))
		cowsattacks = [$group1, $group2, $group3, $group4]
		onechosen = cowsattacks[randomgrouptoattack]
		cowsattacks.remove_at(randomgrouptoattack)
		currentammountofcowattacks = cowsattacks.size()
		randomgrouptoattack=int(randf_range(0,currentammountofcowattacks))
		kidsoftheparenttodeactivate=onechosen.get_children()
		counterofthekidsofthegroup=kidsoftheparenttodeactivate.size()
	else:
		cowsattacks.remove_at(randomgrouptoattack)
		currentammountofcowattacks = cowsattacks.size()
		randomgrouptoattack=int(randf_range(0,currentammountofcowattacks))
		onechosen = cowsattacks[randomgrouptoattack]
		kidsoftheparenttodeactivate=onechosen.get_children()
		counterofthekidsofthegroup=kidsoftheparenttodeactivate.size()
	cowspawn()
	$Timer.wait_time = int(randf_range(15,35))
