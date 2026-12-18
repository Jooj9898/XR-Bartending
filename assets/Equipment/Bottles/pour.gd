extends Marker3D

@export var pour_angle: float = 100.0
@export var ingredient_type: String = "Gin"
@export var remaining_ml: float = 700.0
@export var pour_rate: float = 25.0

@onready var particles: GPUParticles3D = $LiquidParticles


# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta: float) -> void:
	var bottle_up = global_transform.basis.y.normalized()
	var angle = rad_to_deg(bottle_up.angle_to(Vector3.UP))
	
	if angle >= pour_angle and remaining_ml > 0:
		particles.emitting = true
		
		var amount = minf(pour_rate * delta, remaining_ml)
		remaining_ml -= amount
	else:
		particles.emitting = false
	
	particles.emitting = angle >= pour_angle
