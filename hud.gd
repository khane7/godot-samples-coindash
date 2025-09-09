extends CanvasLayer



signal startGame


func _on_timer_timeout():
	$Message.hide()



func updateScore (value):
	$MarginContainer/Score.text = str(value)
	
func updateTime(value):
	$MarginContainer/Time.text = str(value)
	

func showMessage(text):
	$Message.text = text
	$Message.show()
	$Timer.start()
	
func showGameOver():
	showMessage("Game Over!")
	await $Timer.timeout
	$StartButton.show()
	$Message.text = "Coin Dash!"
	$Message.show()


func _on_start_button_pressed():
	$StartButton.hide()
	$Message.hide()
	startGame.emit()
