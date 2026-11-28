extends Node
var ambience: AudioStreamPlayer
var effects: AudioStreamPlayer
const RATE:=22050
func _ready():
 ambience=AudioStreamPlayer.new()
 ambience.volume_db=-25
 add_child(ambience)
 ambience.stream=_tone(48.0,4.0,true,true)
 ambience.play()
 effects=AudioStreamPlayer.new()
 effects.volume_db=-8
 add_child(effects)
func _tone(freq: float,duration: float,looping: bool,rich: bool=false)->AudioStreamWAV:
 var frames:=int(RATE*duration)
 var data:=PackedByteArray()
 data.resize(frames*2)
 for i in range(frames):
  var t:=float(i)/RATE
  var v:=sin(TAU*freq*t)*0.18
  if rich: v+=sin(TAU*freq*1.51*t)*0.09+sin(TAU*freq*2.07*t)*0.04
  data.encode_s16(i*2,int(clampf(v,-1.0,1.0)*32767))
 var wav:=AudioStreamWAV.new()
 wav.format=AudioStreamWAV.FORMAT_16_BITS
 wav.mix_rate=RATE
 wav.data=data
 if looping:
  wav.loop_mode=AudioStreamWAV.LOOP_FORWARD
  wav.loop_end=frames
 return wav
func play_footstep(running: bool):
 effects.stream=_tone(85.0 if running else 62.0,0.12,false,true)
 effects.play()
func play_monster_alert():
 effects.stream=_tone(34.0,1.4,false,true)
 effects.play()
