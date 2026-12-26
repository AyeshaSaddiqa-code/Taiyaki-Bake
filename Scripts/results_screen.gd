extends Control

@onready var play_again_button= $PlayAgainButton
@onready var filling_label= $FillingLabel
@onready var coins_label= $CoinsLabel
@onready var rating_label= $RatingLabel
@onready var message_label= $MessageLabel

func _ready():
	play_again_button.pressed.connect(_on_play_again_pressed)
	filling_label.text= "Filling: " + GameData.selected_filling
	coins_label.text= "Total Coins: " + str(GameData.coins)
	if GameData.selected_filling== GameData.customer_order:
		rating_label.text= "Rating: Excellent"
		message_label.text= "This is exactly what I wanted! So delicious!"
	else: 
		rating_label.text= "Rating: Poor"
		message_label.text= "Oh! I asked for a different filling, but thanks anyway."	
func _on_play_again_pressed():
	get_tree().change_scene_to_file("res://Scenes/CustomerOrder.tscn")
