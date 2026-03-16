extends Node2D
class_name SnakeController

# === Constants & Game Settings ===

## Initial move delay in seconds (modified by difficulty).
var MOVE_TIME: float = 0.2

## Current direction of snake movement.
var direction: Vector2 = Vector2.RIGHT

## Start position for swipe detection.
var swipe_start: Vector2 = Vector2.ZERO

## Time accumulator for movement updates.
var move_timer: float = 0.0

## Snake segments including the head.
var snake_body: Array[Node2D] = []

## Grid cell size (in pixels).
var grid_size: int = 32

## Half of the grid size (used for wrapping logic).
var half_grid_size: float = 16.0

## Whether screen wrapping is enabled.
var wrap_enabled: bool = false

## Size of the screen (used for boundaries).
var screen_size: Vector2 = Vector2.ZERO

var can_turn_180_degrees: bool

# === Scene References ===

@onready var head_scene: PackedScene = preload("res://Scenes/Player/snake_head.tscn")
@onready var segment_scene: PackedScene = preload("res://Scenes/Player/snake_segment.tscn")
@onready var marker: Marker2D = $Marker2D

## Reference to the food or obstacle spawner.
@export var spawner: GeneralSpawner

## Instanced head node.
var head_node: Node2D

# === Lifecycle ===

func _ready() -> void:
	# Connects to the game start signal from the manager.
	Manager.start_game_signal.connect(_on_start_game)

func _process(delta: float) -> void:
	# Handles movement timing and input each frame.
	move_timer += delta

	_handle_input()

	if move_timer >= MOVE_TIME:
		move_timer = 0.0
		_move()

func _unhandled_input(event: InputEvent) -> void:
	# Detects swipe gestures on touch screens.
	if event is InputEventScreenTouch and event.pressed:
		swipe_start = event.position
	elif event is InputEventScreenDrag:
		var drag_event := event as InputEventScreenDrag
		var delta: Vector2 = drag_event.position - swipe_start
		if delta.length() > 50:
			if abs(delta.x) > abs(delta.y):
				if delta.x > 0 and direction != Vector2.LEFT:
					direction = Vector2.RIGHT
				elif delta.x < 0 and direction != Vector2.RIGHT:
					direction = Vector2.LEFT
			else:
				if delta.y > 0 and direction != Vector2.UP:
					direction = Vector2.DOWN
				elif delta.y < 0 and direction != Vector2.DOWN:
					direction = Vector2.UP

# === Game Start ===

func _on_start_game(difficulty: Manager.Difficulty) -> void:
	# Initializes the snake and sets game difficulty.
	screen_size = get_viewport_rect().size
	
	head_node = head_scene.instantiate()
	head_node.position = marker.position
	add_child(head_node)
	snake_body.append(head_node)

	half_grid_size = grid_size / 2.0

	match difficulty:
		Manager.Difficulty.NONE:
			MOVE_TIME = 0.2
			wrap_enabled = true
			can_turn_180_degrees = false
		Manager.Difficulty.EASY:
			MOVE_TIME = 0.2
			wrap_enabled = true
			can_turn_180_degrees = false
		Manager.Difficulty.MEDIUM:
			MOVE_TIME = 0.1
			wrap_enabled = true
			can_turn_180_degrees = true
		Manager.Difficulty.HARD:
			MOVE_TIME = 0.05
			wrap_enabled = false
			can_turn_180_degrees = true
	

# === Input Handling ===

func _handle_input() -> void:
	# Handles directional keyboard input via Input Map.
	if can_turn_180_degrees:
		if Input.is_action_just_pressed("move_up"):
			direction = Vector2.UP
		elif Input.is_action_just_pressed("move_down"):
			direction = Vector2.DOWN
		elif Input.is_action_just_pressed("move_left"):
			direction = Vector2.LEFT
		elif Input.is_action_just_pressed("move_right"):
			direction = Vector2.RIGHT
	else:
		if Input.is_action_just_pressed("move_up") and direction != Vector2.DOWN:
			direction = Vector2.UP
		elif Input.is_action_just_pressed("move_down") and direction != Vector2.UP:
			direction = Vector2.DOWN
		elif Input.is_action_just_pressed("move_left") and direction != Vector2.RIGHT:
			direction = Vector2.LEFT
		elif Input.is_action_just_pressed("move_right") and direction != Vector2.LEFT:
			direction = Vector2.RIGHT

	# Debug/play shortcut: allows transition from main menu to gameplay.
	if Input.is_action_just_pressed("play"):
		if Manager.current_state == Manager.GameState.MAIN_MENU:
			Manager.set_current_game_state(Manager.GameState.GAME)

# === Movement ===

func _move() -> void:
	if Manager.current_state != Manager.GameState.GAME:
		return

	var new_head_pos := head_node.position + direction * grid_size

	if wrap_enabled:
		# Wrap snake around screen edges.
		if new_head_pos.x < 0:
			new_head_pos.x = screen_size.x - half_grid_size
		elif new_head_pos.x >= screen_size.x:
			new_head_pos.x = 0 + half_grid_size
		if new_head_pos.y < 0:
			new_head_pos.y = screen_size.y - half_grid_size
		elif new_head_pos.y >= screen_size.y:
			new_head_pos.y = 0 - half_grid_size
	else:
		# Game over if snake hits wall.
		if new_head_pos.x < 0 or new_head_pos.x >= screen_size.x or \
		   new_head_pos.y < 0 or new_head_pos.y >= screen_size.y:
			_game_over()
			return

	# Check self-collision
	for i in range(1, snake_body.size()):
		if snake_body[i].position == new_head_pos:
			_game_over()
			return

	# Shift body segments
	for i in range(snake_body.size() - 1, 0, -1):
		snake_body[i].position = snake_body[i - 1].position

	# Move head to new position
	head_node.position = new_head_pos

	# Update spawner with new snake body reference
	spawner.update_snake_body(snake_body)

# === Growth ===

## Public method to grow the snake.
func grow() -> void:
	call_deferred("_deferred_grow")

func _deferred_grow() -> void:
	var segment := segment_scene.instantiate()
	segment.position = snake_body[-1].position
	add_child(segment)
	snake_body.append(segment)
	Manager.length += 1

# === Game Over ===

func _game_over() -> void:
	Manager.set_game_over()

# === Event Hook ===

func _on_food_eaten() -> void:
	# Hook for when the snake eats food.
	grow()
