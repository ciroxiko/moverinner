extends Node3D
var workin: bool = false
var longcouch: bool = false
@export var prompt_message = "[E] Open Umbrella?"
@export var prompt_action = "umbrella"
var FINISHED = false
var startstuff = true
@export var extratimegiven = 10

# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	pass # Replace with function body.


# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta: float) -> void:
	if FINISHED == false:
		if workin == true:
			$AnimationPlayer.play("open")
			await $AnimationPlayer.animation_finished
			FINISHED = true
