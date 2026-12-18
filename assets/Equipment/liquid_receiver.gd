extends Area3D

@export var capacity_ml: float = 250.0
@export var current_ml: float = 0.0
@export var liquid_bottom_y: float = -0.04
@export var liquid_height: float = 0.08
@export var show_volume: bool = true
var ingredients: Dictionary = {}
var volume_label: Label3D
var liquid_visual: MeshInstance3D

func _ready() -> void:
	liquid_visual = get_node_or_null("../LiquidVisual") as MeshInstance3D
	if show_volume:
		volume_label = Label3D.new()
		volume_label.name = "VolumeDisplay"
		add_child(volume_label)
		volume_label.font_size = 32
		volume_label.pixel_size = 0.0007
		volume_label.outline_size = 6
		volume_label.billboard = BaseMaterial3D.BILLBOARD_ENABLED
		var shape = get_node_or_null("CollisionShape3D") as Node3D
		volume_label.position = Vector3(0, 0.06, 0)
		if shape != null:
			volume_label.position += shape.position
	update_visual()

func add_liquid(ingredient: String, amount: float) -> void:
	var accepted = minf(amount, maxf(0.0, capacity_ml - current_ml))
	if accepted <= 0.0:
		return
	current_ml += accepted
	ingredients[ingredient] = float(ingredients.get(ingredient, 0.0)) + accepted
	update_visual()

func take_liquid(amount: float) -> Dictionary:
	var transferred: Dictionary = {}
	if current_ml <= 0.0 or amount <= 0.0:
		return transferred
	var removed = minf(amount, current_ml)
	var ratio = removed / current_ml
	for ingredient in ingredients.keys():
		var quantity: float = float(ingredients[ingredient]) * ratio
		transferred[ingredient] = quantity
		ingredients[ingredient] = float(ingredients[ingredient]) - quantity
	current_ml = maxf(0.0, current_ml - removed)
	if current_ml <= 0.0001:
		empty()
	else:
		update_visual()
	return transferred

func empty() -> void:
	current_ml = 0.0
	ingredients.clear()
	update_visual()

func update_visual() -> void:
	if is_instance_valid(volume_label):
		volume_label.text = "%d / %d ml" % [roundi(current_ml), roundi(capacity_ml)]
	if not is_instance_valid(liquid_visual):
		return
	var ratio = clampf(current_ml / maxf(capacity_ml, 0.001), 0.0, 1.0)
	liquid_visual.visible = ratio > 0.0
	var cylinder = liquid_visual.mesh as CylinderMesh
	if cylinder != null:
		liquid_visual.scale.y = maxf(0.001, ratio * liquid_height / cylinder.height)
	else:
		liquid_visual.scale.y = maxf(0.001, ratio)
	liquid_visual.position.y = liquid_bottom_y + liquid_height * ratio * 0.5
