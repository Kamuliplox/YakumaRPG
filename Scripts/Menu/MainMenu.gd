extends Control

@onready var option_button = $menuContainer/optionButton
@onready var arrow_up = $arrowUp
@onready var arrow_down = $arrowDown
@onready var select_optionSound = $selectOption
@onready var change_optionSound = $changeOption
var options = ["play","config","quit"]
var current_index = 0

func _ready():
	arrow_up.play("arrowUp")
	arrow_down.play("default")
	update_button_sprite()
	update_arrows()

func _input(event):
	if event.is_action_pressed("ui_up"):
		current_index = max(0,current_index-1)
		update_button_sprite()
		change_optionSound.play()
		update_arrows()
	elif event.is_action_pressed("ui_down"):
		current_index = min(options.size()-1,current_index+1)
		update_button_sprite()
		change_optionSound.play()
		update_arrows()
	elif event.is_action_pressed("ui_accept"):
		select_optionSound.play()
		select_option()

func update_button_sprite():
	match current_index:
		0:
			option_button.texture = preload("res://Assets/Images/Menu/playButton.png")
		1: 
			option_button.texture = preload("res://Assets/Images/Menu/configButton.png")
		2: 
			option_button.texture = preload("res://Assets/Images/Menu/exitButton.png")

func update_arrows():
	arrow_up.visible = current_index > 0
	arrow_down.visible = current_index < options.size() - 1

func select_option():
	match current_index:
		0:
			print("play selected")
		1:
			print("conf selected")
		2:
			print("exit")
			
