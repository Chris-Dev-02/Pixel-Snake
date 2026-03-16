extends Timer
class_name SnakeTimer


func _ready():
	Manager.start_game_signal.connect(_on_start_game)


# Start timer when the signal is receive
func _on_start_game(_difficulty: Manager.Difficulty) -> void:
	start()


func _on_timeout() -> void:
	Manager.time += 1
