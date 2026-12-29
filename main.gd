
extends Node3D

# PLATFORM SETTINGS
@export var tilt_angle: float = 20.0
@export var tilt_speed: float = 35.0

# BALL SETTINGS
@export var ball_start_position: Vector3 = Vector3(0, 1.1, 0)
@export var fall_limit: float = -10.0

# NODE REFERENCES
@onready var platform: AnimatableBody3D = $PlatformPivot/Platform
@onready var ball: RigidBody3D = $Ball
@onready var joystick = $MobileControls/Joystick

@onready var goal: Area3D = $PlatformPivot/Platform/Goal
@onready var red_boxes: Node3D = $PlatformPivot/Platform/RedBoxes

@onready var result_panel: Control = $ResultsUI/Panel
@onready var result_label: Label = $ResultsUI/Panel/VBoxContainer/ResultLabel
@onready var play_again_button: Button = $ResultsUI/Panel/VBoxContainer/PlayAgainButton
@onready var quit_button: Button = $ResultsUI/Panel/VBoxContainer/QuitButton

# JOYSTICK INPUT
var joystick_input: Vector2 = Vector2.ZERO

# TARGET PLATFORM ANGLE
var target_tilt: Vector2 = Vector2.ZERO

# GAME STATUS
var game_over: bool = false


func _ready() -> void:
	ball.sleeping = false

	result_panel.visible = false

	joystick.joystick_moved.connect(_on_joystick_moved)

	goal.body_entered.connect(_on_goal_body_entered)

	for red_box in red_boxes.get_children():
		if red_box is Area3D:
			red_box.body_entered.connect(_on_red_box_body_entered)

	play_again_button.pressed.connect(_on_play_again_pressed)
	quit_button.pressed.connect(_on_quit_pressed)


func _physics_process(delta: float) -> void:

	if game_over:
		return

	var input_direction := joystick_input

	if input_direction.length() > 1.0:
		input_direction = input_direction.normalized()

	target_tilt.x = input_direction.y * tilt_angle
	target_tilt.y = input_direction.x * tilt_angle

	var current := platform.rotation_degrees

	current.x = move_toward(
		current.x,
		target_tilt.x,
		tilt_speed * delta
	)

	current.z = move_toward(
		current.z,
		-target_tilt.y,
		tilt_speed * delta
	)

	platform.rotation_degrees = current

	if input_direction.length() > 0.05:
		ball.sleeping = false

	if ball.global_position.y < fall_limit:
		show_result("YOU LOSE!")


func _on_joystick_moved(direction: Vector2) -> void:
	if not game_over:
		joystick_input = direction


func _on_goal_body_entered(body: Node3D) -> void:
	if body == ball:
		show_result("CONGRATULATIONS! YOU WIN!")


func _on_red_box_body_entered(body: Node3D) -> void:
	if body == ball:
		show_result("CONGRATULATIONS! YOU LOSE!")


func show_result(message: String) -> void:
	if game_over:
		return

	game_over = true
	joystick_input = Vector2.ZERO

	ball.freeze = true

	result_label.text = message
	result_panel.visible = true


func _on_play_again_pressed() -> void:
	get_tree().reload_current_scene()


func _on_quit_pressed() -> void:
	get_tree().quit()
