extends Area3D

const ROT_SPEED = 2
@export var hud : CanvasLayer  # Reference to the HUD CanvasLayer

# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	pass

# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta: float) -> void:
	rotate_y(deg_to_rad(ROT_SPEED))

# When a body (the player) enters the coin's area
func _on_body_entered(body: Node3D) -> void:
	# Update global coin count
	Global.coins += 1
	hud.get_node("CoinsLabel").text = str(Global.coins)

	# When 6 coins are collected, trigger win logic
	if Global.coins >= 6:
		# Show the "You Win!" message from the HUD
		hud.show_win()  # This triggers the win message and waits before changing the scene
		# Stop rotating the coin (optional, but better visual feedback)
		$AnimationPlayer.play("bounce")
		# Remove the coin after it has been collected
		queue_free()
	else:
		# Optional: play the bounce animation for visual feedback
		$AnimationPlayer.play("bounce")
		# Remove the coin after animation is finished
		queue_free()
