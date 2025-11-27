# Game.gd (A simplified implementation)

extends Control

# References to your UI nodes
@onready var title_label = $UI_Container/TitleLabel
@onready var image_container = $UI_Container/ImageContainer
@onready var description_text = $UI_Container/DescriptionText
@onready var choices_container = $UI_Container/ChoicesContainer

# Story data loaded from JSON
var story_data = {}
var current_scene_id = "start_scene"

# Game state variables (for the 'Reality Drift' effect)
var reality_drift = 0

func _ready():
	# 1. Load the JSON data
	load_story_data("res://text/story_data.json")
	# 2. Start the game
	load_scene(current_scene_id)

func load_story_data(path):
	var file = FileAccess.open(path, FileAccess.READ)
	if FileAccess.get_open_error() != OK:
		print("Error loading JSON: ", FileAccess.get_open_error())
		return
		
	var json_string = file.get_as_text()
	var json_result = JSON.parse_string(json_string)
	
	if json_result is Dictionary:
		story_data = json_result
	else:
		# Handle parse error
		print("JSON Parse Error: ", json_result)

func load_scene(scene_id):
	if not story_data.has(scene_id):
		print("Error: Scene ID not found: ", scene_id)
		return
		
	current_scene_id = scene_id
	var scene = story_data[scene_id]
	
	# --- Update UI Elements ---
	title_label.text = scene.title
	description_text.text = scene.description
	
	# Handle Image
	if scene.has("image"):
		image_container.texture = load(scene.image)
		image_container.visible = true
	else:
		image_container.visible = false
		
	# --- Create Choices (The Plug and Play Part) ---
	
	# Clear old choices
	for child in choices_container.get_children():
		child.queue_free()
		
	# Generate new buttons based on JSON choices
	for i in range(scene.choices.size()):
		var choice_data = scene.choices[i]
		var new_button = Button.new()
		new_button.text = choice_data.text
		
		# Connect the button's pressed signal to a handler function
		# We bind the index 'i' so the handler knows which choice was pressed
		new_button.pressed.connect(on_choice_pressed.bind(i))
		
		choices_container.add_child(new_button)


# Signal Handler for button presses
func on_choice_pressed(choice_index):
	var scene = story_data[current_scene_id]
	var choice_data = scene.choices[choice_index]
	
	# 1. Apply effects (The Mechanic)
	if choice_data.has("effect"):
		apply_effect(choice_data.effect)

	# 2. Transition to the next scene (The Navigation)
	load_scene(choice_data.next_scene_id)

func apply_effect(effect_data):
	if effect_data.has("reality_drift"):
		reality_drift += effect_data.reality_drift
		print("Reality Drift increased to: ", reality_drift) 
	# Add more mechanics here (e.g., inventory updates, flags)
