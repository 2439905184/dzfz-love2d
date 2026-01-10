extends Spatial

var times = 0

func _ready():
	var file = File.new()
	file.open("user://data.json",File.READ)
	if file.file_exists("user://data.json"):
		var json = parse_json(file.get_as_text())
		times = json.times
		$Label.text = "次数:" + str(times)
	pass # Replace with function body.


func _on_Label_pressed():
	var file = File.new()
	file.open("user://data.json",File.WRITE)
	file.store_string(to_json({"times":times}))
	pass # Replace with function body.

func _input(event):
	if event is InputEventMouseButton:
		if event.button_index == BUTTON_WHEEL_DOWN:
			times+=1
			$Label.text = "次数:" + str(times)
			$fozhu.rotation_degrees+=20
			#print_debug($fozhu.rotation_degrees)
	pass

func _process(delta):
	#$fozhu.rotation_degrees += 30*delta
	pass
func _on_CheckButton_toggled(button_pressed):
	if button_pressed:
		$AudioStreamPlayer.play()
	else:
		$AudioStreamPlayer.stop()
	pass # Replace with function body.


func _on_ResetButton_pressed():
	times = 0
	$Label.text = "次数:" + str(times)
	var file = File.new()
	file.open("user://data.json",File.WRITE)
	file.store_string(to_json({"times":times}))
	pass # Replace with function body.
