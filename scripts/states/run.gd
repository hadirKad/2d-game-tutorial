extends State

func enter():
	player.animated_sprite.play("run")

func update(delta):
	var direction = Input.get_axis("move_left", "move_right")

	if not player.is_on_floor():
		player.change_state(player.jump_state)
	elif direction == 0:
		player.change_state(player.idle_state)
