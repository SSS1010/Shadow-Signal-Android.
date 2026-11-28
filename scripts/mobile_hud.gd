extends CanvasLayer
var player: CharacterBody3D
var move_finger := -1
var look_finger := -1
var move_origin := Vector2.ZERO
func _ready():
 player=get_parent().get_node("Player")
 var hint:=Label.new()
 hint.text="LEFT: MOVE   RIGHT: LOOK   RUN MAKES NOISE"
 hint.position=Vector2(20,18)
 hint.add_theme_font_size_override("font_size",16)
 hint.add_theme_color_override("font_color",Color(0.85,0.88,0.92,0.9))
 add_child(hint)
 var light:=_button("LIGHT",Vector2(20,-88))
 light.pressed.connect(player.toggle_flashlight)
 var run:=_button("RUN",Vector2(144,-88))
 run.button_down.connect(func(): player.set_sprinting(true))
 run.button_up.connect(func(): player.set_sprinting(false))
func _button(caption: String, pos: Vector2)->Button:
 var b:=Button.new()
 b.text=caption
 b.custom_minimum_size=Vector2(112,56)
 b.anchor_top=1.0
 b.anchor_bottom=1.0
 b.offset_left=pos.x
 b.offset_top=pos.y
 b.offset_right=pos.x+112
 b.offset_bottom=pos.y+64
 b.add_theme_font_size_override("font_size",18)
 add_child(b)
 return b
func _input(event):
 var width:=get_viewport().get_visible_rect().size.x
 if event is InputEventScreenTouch:
  if event.pressed:
   if event.position.x<width*0.48 and move_finger==-1:
    move_finger=event.index
    move_origin=event.position
   elif event.position.x>=width*0.48 and look_finger==-1: look_finger=event.index
  else:
   if event.index==move_finger:
    move_finger=-1
    player.set_mobile_move(Vector2.ZERO)
   if event.index==look_finger: look_finger=-1
 elif event is InputEventScreenDrag:
  if event.index==move_finger: player.set_mobile_move(((event.position-move_origin)/85.0).limit_length(1.0))
  elif event.index==look_finger: player.look_by(event.relative*0.75)
