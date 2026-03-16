extends Control
class_name GameplayUI


@export var game_over : Control

# === Game Stats Counters ===

@onready var time_counter: Label = $Stats/HBoxContainer/VBoxContainer/TimeCounter
@onready var length_counter: Label = $Stats/HBoxContainer/VBoxContainer2/LenghtCounter
@onready var point_counter: Label = $Stats/HBoxContainer/VBoxContainer3/PointsCounter


# Called when the node enters the scene tree for the first time.
func _ready():
	# Connect game over signal to show Game Over panel
	Manager.game_over_signal.connect(_on_game_over)


# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta):
	length_counter.text = str(Manager.length)
	time_counter.text = str(Manager.time)
	point_counter.text = str(Manager.points)


func _on_game_over() -> void:
	# Show Game Over screen when game ends
	visible = false
	game_over.visible = true
