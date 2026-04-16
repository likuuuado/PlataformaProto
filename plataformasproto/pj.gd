extends CharacterBody2D

var speed = 100
var maxSpeed = 200
var acceleration = 1000
var gravity = 600.0
var jumpForce = -350.0
var dashForce = 7000.0

@export var hasEnergy = true
var isGrabbed = false

var direction = 0

func RechargeEnergy():
	hasEnergy = true

func _physics_process(delta):

	direction = Input.get_axis("left", "right")

	speed += acceleration * direction * delta
	speed = clampf(speed, -maxSpeed, maxSpeed)

	
	if direction == 0:
		speed = move_toward(speed, 0, acceleration * delta)

	velocity.x = speed


	if not is_on_floor():
		velocity.y += gravity * delta

#	if is_on_floor():
#		hasEnergy = true

	
	if Input.is_action_just_pressed("jump"):
	
		if is_on_floor(): 
			velocity.y = jumpForce
	
		elif hasEnergy:
			velocity.y = jumpForce
			hasEnergy = false
	
	if Input.is_action_just_pressed("dash") and hasEnergy:
		
		if direction != 0:
			velocity.x = direction * dashForce
			velocity.y = 0  
			hasEnergy = false

	move_and_slide()

func Die():
	visible = false
