extends Node2D
@onready var button: Button = $Button
@onready var button_2: Button = $Button2

func _on_play_pressed():
	get_tree().change_scene_to_file("res://scenes/Level.tscn")

func _on_quit_pressed():
	get_tree().quit()
