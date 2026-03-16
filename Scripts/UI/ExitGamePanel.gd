extends Control


# Called when the node enters the scene tree for the first time.
func _ready():
	pass # Replace with function body.


# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta):
	pass


func _on_accept_exit_button_pressed():
	get_tree().quit()
	Manager.sound_manager.play_click()


func _on_deny_deny_button_pressed():
	visible = false
	Manager.sound_manager.play_click()
