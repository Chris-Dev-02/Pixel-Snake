extends Area2D
class_name Food

var snake_controller: SnakeController

signal despawned

func _ready():
	snake_controller = get_tree().get_first_node_in_group("SnakeController")

func _on_area_entered(area):
	if area.name == "SnakeHead" or area.name == "SnakeSegment":
		Manager.sound_manager.play_bite()
		snake_controller._on_food_eaten()
		emit_signal("despawned")
		queue_free()

