extends Node3D
## Return dropped equipment to its original position so the session remains playable.

var starting_transforms: Dictionary = {}

func _ready() -> void:
	for child in get_children():
		if child is RigidBody3D and child.has_method("is_picked_up"):
			starting_transforms[child] = child.transform

func _physics_process(_delta: float) -> void:
	for body in starting_transforms:
		if not is_instance_valid(body) or body.is_picked_up():
			continue
		if body.position.y > 0.55 and absf(body.position.x) < 3.7 and absf(body.position.z) < 3.0:
			continue
		body.transform = starting_transforms[body]
		body.linear_velocity = Vector3.ZERO
		body.angular_velocity = Vector3.ZERO
		body.sleeping = false
		var liquid = body.get_node_or_null("LiquidReceiver")
		if liquid != null:
			liquid.empty()
