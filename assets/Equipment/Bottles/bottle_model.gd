@tool
extends MeshInstance3D

@export var target_height: float = 0.28

@export_tool_button("Align Bottle")
var align_action = align_bottle

func align_bottle() -> void:
	if mesh == null:
		return

	position = Vector3.ZERO
	rotation_degrees = Vector3(-90, 0, 0)
	scale = Vector3.ONE

	var bounds = transform * mesh.get_aabb()

	var scale_factor = target_height / bounds.size.y
	scale = Vector3.ONE * scale_factor

	bounds = transform * mesh.get_aabb()

	position = Vector3(
		-bounds.get_center().x,
		-bounds.position.y,
		-bounds.get_center().z
	)
