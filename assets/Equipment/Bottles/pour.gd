extends Marker3D

@export var pour_angle: float = 100.0
@export var ingredient_type: String = "Gin"
@export var pour_rate: float = 25.0

@onready var particles: GPUParticles3D = $LiquidParticles
@onready var ray: RayCast3D = $LiquidRay
@onready var source = get_node_or_null("../LiquidReceiver")

func _ready() -> void:
	if source != null:
		ray.add_exception(source)
# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta: float) -> void:
	var bottle_up = global_transform.basis.y.normalized()
	var angle = rad_to_deg(bottle_up.angle_to(Vector3.UP))
	
	var pouring = angle >= pour_angle
	if source != null:
		pouring = pouring and source.current_ml > 0.0
	particles.emitting = pouring
	
	if not pouring:
		return

	# Keep the ray pointing downwards
	ray.target_position = ray.to_local(
		ray.global_position + Vector3.DOWN * 0.6
	)

	ray.force_raycast_update()

	var receiver = ray.get_collider()

	var amount = pour_rate * delta

	if source == null:
		if receiver != null and receiver.has_method("add_liquid"):
			receiver.add_liquid(ingredient_type, amount)
	else:
		var transferred = source.take_liquid(amount)

		if receiver != null and receiver.has_method("add_liquid"):
			for ingredient in transferred:
				receiver.add_liquid(ingredient, transferred[ingredient])
