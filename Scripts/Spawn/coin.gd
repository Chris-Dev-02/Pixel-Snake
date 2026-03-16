extends Area2D
class_name Coin

var snake_controller: SnakeController

signal despawned

func _ready():
	$AnimationPlayer.play("rotation")
	snake_controller = get_tree().get_first_node_in_group("SnakeController")
	


func _on_area_entered(area):
	if area.name == "SnakeHead" or area.name == "SnakeSegment":
		Manager.sound_manager.play_coin()
		Manager.points += 1
		emit_signal("despawned")
		queue_free()
