extends RigidBody3D
@export var CHALLENGE_item: bool = false
@export var texty: String = "test"
@export var texture: Texture 
var collidefactor = 5
var knockback_resistance = 0
var exploding: bool = false
var isusedinlevel: bool = false
var nomorescorebud: bool = false
# Called when the node enters the scene tree for the first time.
func knockback(k: Knockback):
	#linear_velocity += (global_transform.origin - k.knockback_origin).normalized() * k.knockback_force
	if visible == true:
		print("knockback")
		linear_velocity.y += k.knockback_force

func _unhandled_input(event: InputEvent) -> void:
	if isusedinlevel == true:
		if nomorescorebud == false:
			$"..".thingiestoexplode = $"..".thingiestoexplode + 1
			nomorescorebud = true

func _on_body_entered(body: Node) -> void:
	if abs(self.linear_velocity.x)>collidefactor or abs(self.linear_velocity.y)>collidefactor or abs(self.linear_velocity.z)>collidefactor:
		$AudioStreamPlayer3D.pitch_scale = randf_range(0.80,1.5)
		$AudioStreamPlayer3D.play()

func exploshion():
	if isusedinlevel == true:
		$exploshionboomb.play("boomb")
		exploding = true
		await $exploshionboomb.animation_finished
		call_deferred("free")
		


func _on_area_3d_body_entered(body) -> void:
	if exploding == true:
		print(body.name)
		if body.name != "Node3D":
			if body.name != "grass":
				if body.get_parent().name != "grass":
					if body.name != "player":
						if body.is_in_group("pickable"):
							body.call_deferred("free")
						else:
							if body.get_parent().is_in_group("COWS"):
								body.call_deferred("free")
								body.get_parent().call_deferred("free")
								Settingsofsettings.extratimeugot = $"..".extratimeuget
