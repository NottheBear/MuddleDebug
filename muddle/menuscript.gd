extends Control
var stupid = 0 

<<<<<<< HEAD
var jiggle_physics_max = ["trouble ", "puddle ", "cuddle ", "double ", "couple "]

func plzstopwithfunctionsluiz() -> void:
	if Globalization.beeh:
		$but.show()
		$AudioStreamPlayer.stream = preload("res://goat-simulator.mp3")
		$AudioStreamPlayer.play()
	else:
		pass
		
func _ready() -> void:
	plzstopwithfunctionsluiz()
func stupid() -> void:
	$Label2.show()
	$Timer.start()
=======
>>>>>>> 7fc3d862fb8f680a53e044539d4351ff44b54b46
func _on_timer_timeout() -> void:
	$Label2.hide()
	$Sprite2D.hide()
func _on_button_2_pressed() -> void:
	get_tree().quit()
func _on_button_3_pressed() -> void:
	stupid += 1
	if stupid == 10:
		$Label2.text = "BEEH"
		$Sprite2D.show()
		$Label2.show()
		$Timer.start()
		$AudioStreamPlayer2.play()
		$AudioStreamPlayer.stop()
		$AudioStreamPlayer3.play()
		Globalization.unlocksmth()





func _on_but_pressed() -> void:
	Globalization.set_beeh(false)
	$but.text = "done! restart ur game for normal %s gameplay" % jiggle_physics_max.pick_random()
