# Filename: player_controller.gd
# This script should be attached to a CharacterBody2D node.

extends CharacterBody2D

# EXPORT VARIABLES
# Using @export allows you to edit these variables directly in the Godot Inspector.
# This is great for fine-tuning gameplay without changing the code.
@export var speed = 300.0
@export var friction = 0.1 # How quickly the character stops. 0 = instant stop, 1 = slides forever.
@export var acceleration = 0.25 # How quickly the character reaches full speed.

# This function is called every physics frame.
# 'delta' is the time elapsed since the previous physics frame.
func _physics_process(delta):
	# Get the input direction as a 2D vector.
	# Input.get_vector() checks for the "negative" and "positive" actions
	# for both the X and Y axes and returns a normalized vector.
	# This is a convenient way to handle WASD or arrow key input.
	var input_direction = Input.get_vector("left", "right", "up", "down")

	# Determine the target velocity based on input and speed.
	var target_velocity = input_direction * speed

	# Apply acceleration and friction using linear interpolation (lerp).
	# This creates a smoother start and stop to the movement.
	# 'velocity' is a built-in property of CharacterBody2D.
	# We smoothly change the current velocity towards the target velocity.
	velocity = lerp(velocity, target_velocity, acceleration)

	# If there is no input, apply friction to slow down the character.
	if input_direction == Vector2.ZERO:
		velocity = lerp(velocity, Vector2.ZERO, friction)

	# move_and_slide() is the core function for moving CharacterBody2D.
	# It moves the body based on its 'velocity' property.
	# It handles collisions and sliding along obstacles automatically.
	# It also automatically applies 'delta' to the movement, so you don't
	# need to multiply your speed or velocity by delta.
	move_and_slide()
