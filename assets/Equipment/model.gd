@tool
extends MeshInstance3D

@export var align_glass: bool = false:
	set(value):
		if value and Engine.is_editor_hint():
			fit_glass()
		align_glass = false

func fit_glass() -> void:
	if mesh == null:
		return

	var bounds = mesh.get_aabb()

	scale = Vector3(
		0.08 / bounds.size.x,
		0.10 / bounds.size.y,
		0.08 / bounds.size.z
	)

	position = -bounds.get_center() * scale
	
	print("Original mesh size: ", bounds.size)
	print("Calculated scale: ", scale)
	print("Final mesh size: ", bounds.size * scale)
