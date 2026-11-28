extends CanvasLayer

var player: CharacterBody3D
var move_finger := -1
var look_finger := -1
var move_origin := Vector2.ZERO
var move_vector := Vector2.ZERO
var flashlight_button: Button

func _ready() -> void:
	player = get_parent().get_node("Player")

	var hint := Label.new()
	hint.text = "LEFT SIDE: MOVE     RIGHT SIDE: LOOK"
	hint.position = Vector2(20, 18)
	hint.add_theme_font_size_override("font_size", 18)
	hint.add_theme_color_override("font_color", Color(0.82, 0.86, 0.9, 0.8))
	add_child(hint)

	var button := Button.new()
	flashlight_button = button
	button.text = "LIGHT"
	button.custom_minimum_size = Vector2(112, 56)
	button.anchor_left = 1.0
	button.anchor_top = 1.0
	button.anchor_right = 1.0
	button.anchor_bottom = 1.0
	button.offset_left = -136
	button.offset_top = -88
	button.offset_right = -20
	button.offset_bottom = -24
	button.add_theme_font_size_override("font_size", 18)
	button.pressed.connect(player.toggle_flashlight)
	add_child(button)

func _input(event: InputEvent) -> void:
	var screen_width := get_viewport().get_visible_rect().size.x
	if event is InputEventScreenTouch:
		if event.pressed:
			if event.position.x < screen_width * 0.48 and move_finger == -1:
				move_finger = event.index
				move_origin = event.position
				move_vector = Vector2.ZERO
			elif event.position.x >= screen_width * 0.48 and look_finger == -1:
				look_finger = event.index
		else:
			if event.index == move_finger:
				move_finger = -1
				move_vector = Vector2.ZERO
				player.set_mobile_move(Vector2.ZERO)
			if event.index == look_finger:
				look_finger = -1
	elif event is InputEventScreenDrag:
		if event.index == move_finger:
			move_vector = ((event.position - move_origin) / 85.0).limit_length(1.0)
			player.set_mobile_move(move_vector)
		elif event.index == look_finger:
			player.look_by(event.relative * 0.75)
