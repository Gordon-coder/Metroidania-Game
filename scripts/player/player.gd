extends CharacterBody2D


@export var maxSpeed = 1000.0
@export var acceleration = 300
@export var jumpSpeed = -1300.0
@export var friction = -0.2

var gravity = ProjectSettings.get_setting("physics/2d/default_gravity")

func _physics_process(delta):
	
	velocity.y += delta * gravity
	
	# Handle Jump.
	if Input.is_action_just_pressed("jump") and is_on_floor():
		velocity.y = jumpSpeed

	# Get the input direction.
	var direction = Input.get_axis("left", "right")
	velocity.x += acceleration * direction + velocity.x * friction
	velocity.x = clamp(velocity.x, -maxSpeed, maxSpeed)
	
	move_and_slide()
