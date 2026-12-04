extends CharacterBody2D

@onready var jump_state: Node = $States/Jump
@onready var run_state: Node = $States/Run
@onready var idle_state : Node = $States/Idle

var current_state: State

const SPEED = 130.0
const JUMP_VELOCITY = -300.0
@onready var animated_sprite: AnimatedSprite2D = $AnimatedSprite2D


func _ready():
	# Give states access to player
	idle_state.player = self
	run_state.player = self
	jump_state.player = self

	change_state(idle_state)
func _physics_process(delta):
	# Gravity
	if not is_on_floor():
		velocity += get_gravity() * delta

	# Jump input
	if Input.is_action_just_pressed("jump") and is_on_floor():
		velocity.y = JUMP_VELOCITY
		
	# Horizontal movement (ALWAYS)
	var direction = Input.get_axis("move_left", "move_right")
	velocity.x = direction * SPEED		

	# Flip sprite
	if direction > 0:
		animated_sprite.flip_h = false
	elif direction < 0:
		animated_sprite.flip_h = true

	# Update current state
	current_state.update(delta)

	move_and_slide()

func change_state(new_state: State):
	if current_state:
		current_state.exit()

	current_state = new_state
	current_state.enter()
