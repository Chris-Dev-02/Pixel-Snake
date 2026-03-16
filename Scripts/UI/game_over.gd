extends Control
class_name GameOverUI


@export var main_panel : Control


# Called when the node enters the scene tree for the first time.
func _ready():
	pass


# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta):
	pass


func _on_go_to_main_menu_button_pressed():
	visible = false
	main_panel.visible = true
	Manager.reload_game_level()
	Manager.sound_manager.play_click()


func _on_play_ad_button_pressed():
	$Control.visible = true
	Manager.sound_manager.play_click()
