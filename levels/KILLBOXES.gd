extends Area3D

func _process(delta: float) -> void:
	if $"..".howmanyboxes.size() == 0:
		hide()

func _on_body_entered(body) -> void:
	if body.is_in_group("pickable"):
		body.call_deferred("free")
		$"../truck/Cube_001/boxes".position.z = $"../truck/Cube_001/boxes".position.z + 0.5
