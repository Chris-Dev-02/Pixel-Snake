extends Area2D
class_name Wall

var snake_controller: SnakeController

signal despawned

func _ready():
	snake_controller = get_tree().get_first_node_in_group("SnakeController")

func _on_area_entered(area):
	if area.name == "SnakeHead" or area.name == "SnakeSegment":
		Manager.set_game_over()
