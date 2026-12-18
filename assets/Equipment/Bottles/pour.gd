extends Marker3D

@export var ingredient_type: String = "Gin"
@export var pour_angle: float = 100.0
@export var pour_rate: float = 25.0
@export var show_ingredient_label: bool = true
@onready var particles: GPUParticles3D = $LiquidParticles
@onready var ray: RayCast3D = $LiquidRay
@onready var source: Area3D = get_node_or_null("../LiquidReceiver") as Area3D

func _ready() -> void:
	particles.emitting = false
	if source != null:
		ray.add_exception(source)
	elif show_ingredient_label:
		var label = Label3D.new()
		label.text = ingredient_type
		label.font_size = 32
		label.pixel_size = 0.0008
		label.outline_size = 6
		label.billboard = BaseMaterial3D.BILLBOARD_ENABLED
		label.position.y = 0.06
		add_child(label)

func _physics_process(delta: float) -> void:
	var angle = rad_to_deg(global_transform.basis.y.normalized().angle_to(Vector3.UP))
	var pouring = angle >= pour_angle
	if source != null:
		pouring = pouring and float(source.get("current_ml")) > 0.0
	particles.emitting = pouring
	if not pouring:
		return
	ray.target_position = ray.to_local(ray.global_position + Vector3.DOWN * 0.6)
	ray.force_raycast_update()
	var receiver: Object = null
	if ray.is_colliding():
		receiver = ray.get_collider()
	if receiver != null and not receiver.has_method("add_liquid"):
		receiver = null
	var amount = pour_rate * delta
	if source == null:
		if receiver != null:
			receiver.call("add_liquid", ingredient_type, amount)
	else:
		var transferred: Dictionary = source.call("take_liquid", amount)
		if receiver != null and receiver != source:
			for ingredient in transferred:
				receiver.call("add_liquid", ingredient, transferred[ingredient])
