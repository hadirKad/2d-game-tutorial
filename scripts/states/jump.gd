extends State

func enter():
	player.animated_sprite.play("jump")

func update(delta):
	if player.is_on_floor():
		player.change_state(player.idle_state)
