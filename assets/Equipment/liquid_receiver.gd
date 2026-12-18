extends Area3D

@export var capacity_ml: float = 250.0
@export var current_ml: float = 0.0
@export var liquid_bottom_y: float = -0.04
@export var liquid_height: float = 0.08

@onready var liquid_visual: MeshInstance3D = \
	get_node_or_null("../LiquidVisual")

var ingredients: Dictionary = {}

func _ready() -> void:
	update_visual()


func add_liquid(ingredient: String, amount: float) -> void:
	var accepted = minf(amount, capacity_ml - current_ml)

	if accepted <= 0.0:
		return

	current_ml += accepted

	ingredients[ingredient] = ingredients.get(ingredient, 0.0) + accepted
	
	update_visual()
	
func update_visual() -> void:
	if liquid_visual == null:
		return
		
	var fill_ratio = clampf(current_ml / capacity_ml, 0.0, 1.0)

	liquid_visual.visible = current_ml > 0.0
	liquid_visual.scale.y = maxf(fill_ratio, 0.001)
	liquid_visual.position.y = liquid_bottom_y + (
	liquid_height * fill_ratio / 2.0
	)
func empty() -> void:
	current_ml = 0.0
	ingredients.clear()
	update_visual()
	
func take_liquid(amount: float) -> Dictionary:
	var transferred: Dictionary = {}

	if current_ml <= 0.0:
		return transferred

	var removed = minf(amount, current_ml)
	var ratio = removed / current_ml

	for ingredient in ingredients.keys():
		var quantity = ingredients[ingredient] * ratio
		transferred[ingredient] = quantity
		ingredients[ingredient] -= quantity

	current_ml -= removed

	if current_ml <= 0.0:
		empty()
	else:
		update_visual()

	return transferred
