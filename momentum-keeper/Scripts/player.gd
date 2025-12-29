extends CharacterBody2D

const SPEED = 200.0
const ACCELERATION = 1500.0
const FRICTION = 1200.0
const JUMP_VELOCITY = -350.0
const MIN_SPEED_TO_JUMP = 100.0
@onready var sprite_2d: AnimatedSprite2D = $Sprite2D

var can_jump = false
var gravity = ProjectSettings.get_setting("physics/2d/default_gravity")

# References to child nodes
@onready var sprite = $Sprite2D
@onready var jump_indicator = $JumpIndicator
@onready var run_particles: GPUParticles2D = $RunParticles

func _ready():
	# Hide indicator initially
	if jump_indicator:
		jump_indicator.visible = false

func _physics_process(delta):
	
	# Apply gravity
	if not is_on_floor():
		velocity.y += gravity * delta
	else:
		# Reset to allow jumping when landing
		can_jump = true
	
	# Check momentum for jumping
	var has_momentum = abs(velocity.x) >= MIN_SPEED_TO_JUMP
	can_jump = has_momentum and is_on_floor()
	
	# Visual feedback
	if jump_indicator:
		jump_indicator.visible = can_jump
	
	# Handle jump
	if Input.is_action_just_pressed("jump") and is_on_floor():
		if can_jump:
			velocity.y = JUMP_VELOCITY
		else:
			# Optional: add "can't jump" feedback
			pass
	
	# Get input direction
	var direction = Input.get_axis("move_left", "move_right")
	
	# Flip sprite based on direction
	if direction != 0:
		sprite.flip_h = direction < 0
	
	# play animation
	if is_on_floor():
		if direction==0:
			sprite_2d.play("idle")
		else:
			sprite_2d.play("run")
	else:
		sprite_2d.play("Jump")
	
	
	# Apply movement
	if direction != 0:
		velocity.x = move_toward(velocity.x, direction * SPEED, ACCELERATION * delta)
	else:
		velocity.x = move_toward(velocity.x, 0, FRICTION * delta)
	
	#Run Particles
	if run_particles:
		if is_on_floor() and abs(velocity.x) > 50:
			run_particles.emitting = true
		else:
			run_particles.emitting = false
	
	
	move_and_slide()
