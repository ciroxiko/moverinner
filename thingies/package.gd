extends RigidBody3D
@export var CHALLENGE_item: bool = false
@export var texty: String = "test"
@export var texture: Texture 
var collidefactor = 5
var knockback_resistance = 0
@export var willtheyshowupornah: bool = true
var isusedinlevel: bool = false

# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	if willtheyshowupornah == true:
		$Sprite3D.texture = texture
		$Label3D.text = texty
func knockback(k: Knockback):
	#linear_velocity += (global_transform.origin - k.knockback_origin).normalized() * k.knockback_force
	if visible == true:
		print("knockback")
		linear_velocity.y += k.knockback_force

func _on_body_entered(body: Node) -> void:
	if abs(self.linear_velocity.x)>collidefactor or abs(self.linear_velocity.y)>collidefactor or abs(self.linear_velocity.z)>collidefactor:
		$AudioStreamPlayer3D.pitch_scale = randf_range(0.80,1.5)
		$AudioStreamPlayer3D.play()
