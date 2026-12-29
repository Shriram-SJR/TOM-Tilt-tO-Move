
extends Control

signal joystick_moved(direction: Vector2)

@export var joystick_radius: float = 75.0
@export var knob_radius: float = 28.0

var direction := Vector2.ZERO
var dragging := false
var joystick_visible := false

var joystick_center := Vector2.ZERO
var knob_position := Vector2.ZERO

var active_touch_index := -1
var using_mouse := false


func _ready() -> void:
	# Make the joystick control cover the entire screen.
	set_anchors_and_offsets_preset(Control.PRESET_FULL_RECT)

	# Allow this control to receive touches and mouse clicks.
	mouse_filter = Control.MOUSE_FILTER_STOP

	queue_redraw()


func _draw() -> void:
	if not joystick_visible:
		return

	# Draw joystick base.
	draw_circle(
		joystick_center,
		joystick_radius,
		Color(0.08, 0.10, 0.16, 0.65)
	)

	# Draw outer border.
	draw_arc(
		joystick_center,
		joystick_radius,
		0.0,
		TAU,
		64,
		Color(0.8, 0.85, 1.0, 0.8),
		3.0
	)

	# Draw joystick knob.
	draw_circle(
		knob_position,
		knob_radius,
		Color(0.2, 0.65, 1.0, 0.95)
	)

	# Draw knob border.
	draw_arc(
		knob_position,
		knob_radius,
		0.0,
		TAU,
		48,
		Color.WHITE,
		3.0
	)


func _gui_input(event: InputEvent) -> void:

	# MOBILE TOUCH
	if event is InputEventScreenTouch:

		if event.pressed and not dragging:
			active_touch_index = event.index
			using_mouse = false
			start_joystick(event.position)

		elif not event.pressed and event.index == active_touch_index:
			reset_joystick()

	elif event is InputEventScreenDrag:
		if dragging and not using_mouse:
			if event.index == active_touch_index:
				update_joystick(event.position)

	# COMPUTER MOUSE
	elif event is InputEventMouseButton:

		if event.button_index == MOUSE_BUTTON_LEFT:

			if event.pressed and not dragging:
				using_mouse = true
				start_joystick(event.position)

			elif not event.pressed and using_mouse:
				reset_joystick()

	elif event is InputEventMouseMotion:
		if dragging and using_mouse:
			update_joystick(event.position)


func start_joystick(position: Vector2) -> void:
	dragging = true
	joystick_visible = true

	# Keep the joystick circle inside the screen.
	joystick_center = Vector2(
		clamp(position.x, joystick_radius, size.x - joystick_radius),
		clamp(position.y, joystick_radius, size.y - joystick_radius)
	)

	knob_position = joystick_center
	direction = Vector2.ZERO

	joystick_moved.emit(Vector2.ZERO)
	queue_redraw()


func update_joystick(position: Vector2) -> void:
	var offset := position - joystick_center

	direction = offset.limit_length(joystick_radius)
	direction /= joystick_radius

	knob_position = joystick_center + direction * joystick_radius

	joystick_moved.emit(direction)
	queue_redraw()


func reset_joystick() -> void:
	dragging = false
	joystick_visible = false
	using_mouse = false
	active_touch_index = -1

	direction = Vector2.ZERO

	joystick_moved.emit(Vector2.ZERO)
	queue_redraw()
