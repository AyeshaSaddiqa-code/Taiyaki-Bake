extends Control

func _on_guided_button_pressed():
	get_tree().change_scene_to_file("res://Scenes/CustomerOrder.tscn")


func _on_free_cooking_button_pressed():
	get_tree().change_scene_to_file("res://Scenes/FreeCooking.tscn")
