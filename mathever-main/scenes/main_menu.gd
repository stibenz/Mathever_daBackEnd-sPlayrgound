extends Control

@onready var start_button: Button = $MarginContainer/HBoxContainer/LeftColumn/MenuButtons/StartButton
<<<<<<< HEAD
@onready var credits_button: Button = $MarginContainer/HBoxContainer/LeftColumn/MenuButtons/CreditsButton
@onready var exit_button: Button = $MarginContainer/HBoxContainer/LeftColumn/MenuButtons/ExitButton

@onready var options_panel: ColorRect = $OptionsPanel
@onready var options_title: Label = $OptionsPanel/VBoxContainer/OptionsTitle
@onready var credits_label: Label = $OptionsPanel/VBoxContainer/Credits
@onready var back_button: Button = $OptionsPanel/VBoxContainer/BackButton
@onready var fade_rect: ColorRect = $FadeOverlay/FadeRect

@export var title_text: String = "Credits"
=======
@onready var exit_button: Button = $MarginContainer/HBoxContainer/LeftColumn/MenuButtons/ExitButton

@onready var options_panel: ColorRect = $OptionsPanel
@onready var back_button: Button = $OptionsPanel/VBoxContainer/BackButton

>>>>>>> cb7a67e7b6df28b3a197cb6d9f9eddfc154c69e7

func _ready() -> void:
	start_button.grab_focus()
	options_panel.hide()
<<<<<<< HEAD
	options_title.text = title_text
	
	start_button.pressed.connect(_on_start_pressed)
	credits_button.pressed.connect(_on_credits_pressed)
	exit_button.pressed.connect(_on_exit_pressed)
	
	back_button.pressed.connect(_on_back_pressed)
=======
	
	
	start_button.pressed.connect(_on_start_pressed)
	exit_button.pressed.connect(_on_exit_pressed)
	
	
	back_button.pressed.connect(_on_back_pressed)
	
>>>>>>> cb7a67e7b6df28b3a197cb6d9f9eddfc154c69e7

func _on_start_pressed() -> void:
	print("START BUTTON PRESSED!")
	
<<<<<<< HEAD
	var tween: Tween = create_tween()
	tween.tween_property(fade_rect, "color", Color(0, 0, 0, 1), 1.0)
	await tween.finished
	
=======
>>>>>>> cb7a67e7b6df28b3a197cb6d9f9eddfc154c69e7
	var possible_paths: Array[String] = [
		"res://main.tscn",
		"res://scenes/main.tscn",
		"res://combat_manager.tscn",
		"res://scenes/combat_manager.tscn"
	]
	
	for path in possible_paths:
		if ResourceLoader.exists(path):
			print("Found game scene! Loading: ", path)
			get_tree().change_scene_to_file(path)
			return
			
	push_error("Could not find your main game scene file!")

<<<<<<< HEAD
func _on_credits_pressed() -> void:
=======
func _on_options_pressed() -> void:
>>>>>>> cb7a67e7b6df28b3a197cb6d9f9eddfc154c69e7
	options_panel.show()
	back_button.grab_focus()

func _on_exit_pressed() -> void:
	get_tree().quit()

func _on_back_pressed() -> void:
	options_panel.hide()
<<<<<<< HEAD
	credits_button.grab_focus()
=======
>>>>>>> cb7a67e7b6df28b3a197cb6d9f9eddfc154c69e7
