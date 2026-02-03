extends CanvasLayer

var time_left = 40
var collected_coins = 0  # Track the number of coins collected

func _ready() -> void:
	$CoinsLabel.text = "0"
	update_timer_label()
	$CountdownTimer.start()
	$LabelWin.visible = false  # Hide the "You Win!" message initially
	$LabelLose.visible = false  # Hide the "Game Over!" message initially

func _on_countdown_timer_timeout() -> void:
	time_left -= 1
	update_timer_label()

	# Check if the timer reaches zero
	if time_left <= 0:
		$CountdownTimer.stop()
		if collected_coins < 6:  # Game Over condition
			show_game_over()  # Show "Game Over" message
		# No need to check for win here anymore, the coin script will handle that.

func _on_body_entered(body: Node3D) -> void:
	# When a coin is collected, increment the coin counter
	collected_coins += 1
	$CoinsLabel.text = str(collected_coins)
	update_timer_label()

	# Check if you win (6 coins collected)
	if collected_coins >= 6 and time_left > 0:
		$CountdownTimer.stop()
		show_win()  # Show "You Win!" message

func update_timer_label() -> void:
	$TimerLabel.text = str(time_left)

func show_win() -> void:
	$LabelWin.visible = true  # Display the "You Win!" message
	# Wait for a few seconds before completely stopping the game
	await get_tree().create_timer(2.0).timeout
	stop_game()  # Call stop_game to end everything after the win message

func show_game_over() -> void:
	$LabelLose.visible = true  # Display the "Game Over!" message
	# Wait for a few seconds before completely stopping the game
	await get_tree().create_timer(2.0).timeout
	stop_game()  # Call stop_game to end everything after the game over message

# Function to stop the game after win or game over
func stop_game() -> void:
	# Disable the timer and stop further actions
	$CountdownTimer.stop()
	# Optionally, you can stop any other ongoing processes here
	# For example, disable player controls if needed
	print("Game has ended!")
	# You can choose to exit the game or just stop all processes
	# To completely exit the game:
	get_tree().quit()  # This will quit the game. Remove this if you want the game to just stop but not quit.
