extends RigidBody3D
var targets: Array = []
@export var knockback_force: float



func _on_area_3d_body_entered(body: Node3D) -> void:
	targets.append(body)


func _on_area_3d_body_exited(body: Node3D) -> void:
	targets.erase(body)


func _on_delay_timeout() -> void:
	$AnimationPlayer2.play("blow")
	var k = Knockback.new()
	k.knockback_force = knockback_force
	k.knockback_origin = global_transform.origin
	knockback_bodies(k)
	

func knockback_bodies(k: Knockback):
	for target in targets:
		if target.has_method("knockback"):
			target.knockback(k)
			$AudioStreamPlayer3D.pitch_scale = randf_range(0.5,1.5)
			$AudioStreamPlayer3D.play()
