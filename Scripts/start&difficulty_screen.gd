extends Node2D


@onready var difficulty_screen: Control = $CanvasLayer/Control/DifficultyScreen
@onready var main_menu_screen: Control = $CanvasLayer/Control/MainMenuScreen

func _on_play_pressed() -> void:
	main_menu_screen.hide()
	difficulty_screen.show()

func _on_quit_pressed() -> void:
	get_tree().quit()

func _on_easy_pressed() -> void:
	Game_Manager.difficulty = "Easy"
	get_tree().change_scene_to_file("res://Scenes/breakout.tscn")
	
func _on_normal_pressed() -> void:
	Game_Manager.difficulty = "Normal"
	get_tree().change_scene_to_file("res://Scenes/breakout.tscn")

func _on_hard_pressed() -> void:
	Game_Manager.difficulty = "Hard"
	get_tree().change_scene_to_file("res://Scenes/breakout.tscn")
