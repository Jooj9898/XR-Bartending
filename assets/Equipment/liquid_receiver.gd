extends Area3D

@export var capacity_ml: float = 250.0
@export var current_ml: float = 0.0

var ingredients: Dictionary = {}

func add_liquid(ingredient: String, amount: float) -> void:
	var accepted = minf(amount, capacity_ml - current_ml)

	if accepted <= 0.0:
		return

	current_ml += accepted

	ingredients[ingredient] = ingredients.get(ingredient, 0.0) + accepted

func empty() -> void:
	current_ml = 0.0
	ingredients.clear()
