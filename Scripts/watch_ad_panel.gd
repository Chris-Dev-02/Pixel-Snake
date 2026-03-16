extends Control

#@onready var main_panel_label: Label = $UnlockPanel/WatchAd
@export var ad_panel : Control
@export var game_over_panel : Control

# Called when the node enters the scene tree for the first time.
func _ready():
	#main_panel_label.text = main_panel_label.text.replace("{amount}", str(30))
	pass


# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(_delta):
	pass


func _on_accept_watch_button_pressed():
	visible = false
	game_over_panel.visible = false
	ad_panel.visible = true
	Manager.sound_manager.play_click()


func _on_deny_watch_button_pressed():
	visible = false
	Manager.sound_manager.play_click()

