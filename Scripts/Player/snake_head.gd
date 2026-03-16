extends Area2D
class_name SnakeHead


func _on_area_entered(area):
	if area.name == "SnakeSegment":
		pass
		#if Manager.current_state == Manager.GameState.GAME:
		#	Manager.current_state = Manager.GameState.GAME_OVER
