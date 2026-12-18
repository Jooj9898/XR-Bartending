extends Node3D

signal order_served(correct: bool)
@export var tolerance_ml: float = 8.0
@export var serving_delay: float = 0.7
@onready var serve_area: Area3D = $ServeArea
@onready var order_label: Label3D = $OrderLabel
@onready var result_audio: AudioStreamPlayer3D = $ResultAudio
const SUCCESS_SOUND = preload("res://assets/Gameplay/Audio/success.wav")
const RETRY_SOUND = preload("res://assets/Gameplay/Audio/retry.wav")
var recipes: Array[Dictionary] = [
	{"name": "Gin & Tonic", "ingredients": {"Gin": 50.0, "Tonic": 150.0}},
	{"name": "Vodka Tonic", "ingredients": {"Vodka": 50.0, "Tonic": 150.0}},
	{"name": "House Mix", "ingredients": {"Gin": 25.0, "Vodka": 25.0, "Tonic": 150.0}}
]
var order_index: int = 0
var score: int = 0
var attempts: int = 0
var candidate: Node3D
var candidate_time: float = 0.0
var submitted: bool = false
var feedback: String = "Prepare the requested cocktail."

func _ready() -> void:
	update_display()

func _physics_process(delta: float) -> void:
	var serving_glass: Node3D = null
	for body in serve_area.get_overlapping_bodies():
		if not body.is_in_group("serving_glass"):
			continue
		if body.has_method("is_picked_up") and bool(body.call("is_picked_up")):
			continue
		serving_glass = body
		break
	if serving_glass == null:
		candidate = null
		candidate_time = 0.0
		submitted = false
		return
	if serving_glass != candidate:
		candidate = serving_glass
		candidate_time = 0.0
		submitted = false
	if submitted:
		return
	if candidate.global_transform.basis.y.normalized().dot(Vector3.UP) < 0.7:
		candidate_time = 0.0
		return
	candidate_time += delta
	if candidate_time >= serving_delay:
		submitted = true
		serve_drink(candidate)

func serve_drink(glass: Node3D) -> void:
	var receiver = glass.get_node_or_null("LiquidReceiver")
	if receiver == null or not receiver.has_method("empty"):
		return
	if float(receiver.get("current_ml")) <= 0.0:
		feedback = "Glass is empty. Remove it and prepare a drink."
		update_display()
		return
	attempts += 1
	var contents: Dictionary = receiver.get("ingredients")
	var problem = validate_recipe(contents)
	if problem == "":
		score += 1
		feedback = "Correct cocktail! Score +1"
		order_index = (order_index + 1) % recipes.size()
	else:
		feedback = "Incorrect cocktail!\n" + problem + "\nTry again."
	receiver.call("empty")
	if DisplayServer.get_name() != "headless":
		result_audio.stream = SUCCESS_SOUND if problem == "" else RETRY_SOUND
		result_audio.play()
	update_display()
	order_served.emit(problem == "")

func validate_recipe(contents: Dictionary) -> String:
	var expected: Dictionary = recipes[order_index]["ingredients"]
	for ingredient in expected.keys():
		var actual: float = float(contents.get(ingredient, 0.0))
		var required: float = float(expected[ingredient])
		if absf(actual - required) > tolerance_ml:
			return "%s: %d / %d ml" % [ingredient, roundi(actual), roundi(required)]
	for ingredient in contents.keys():
		if not expected.has(ingredient) and float(contents[ingredient]) > 3.0:
			return "Unexpected ingredient: " + str(ingredient)
	return ""

func update_display() -> void:
	var recipe: Dictionary = recipes[order_index]
	var expected: Dictionary = recipe["ingredients"]
	var message = "ORDER #%d\n%s\n\n" % [score + 1, recipe["name"]]
	for ingredient in expected.keys():
		message += "%d ml %s\n" % [roundi(float(expected[ingredient])), ingredient]
	message += "\nScore: %d | Attempts: %d\n\n%s" % [score, attempts, feedback]
	message += "\nPlace finished glass on green pad."
	order_label.text = message
