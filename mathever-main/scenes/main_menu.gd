extends Control

@onready var start_button: Button = $MarginContainer/HBoxContainer/LeftColumn/MenuButtons/StartButton
@onready var exit_button: Button = $MarginContainer/HBoxContainer/LeftColumn/MenuButtons/ExitButton

@onready var options_panel: ColorRect = $OptionsPanel
@onready var back_button: Button = $OptionsPanel/VBoxContainer/BackButton


func _ready() -> void:
	start_button.grab_focus()
	options_panel.hide()
	
	
	start_button.pressed.connect(_on_start_pressed)
	exit_button.pressed.connect(_on_exit_pressed)
	
	
	back_button.pressed.connect(_on_back_pressed)
	

func _on_start_pressed() -> void:
	print("START BUTTON PRESSED!")
	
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

func _on_options_pressed() -> void:
	options_panel.show()
	back_button.grab_focus()

func _on_exit_pressed() -> void:
	get_tree().quit()

func _on_back_pressed() -> void:
	options_panel.hide()
