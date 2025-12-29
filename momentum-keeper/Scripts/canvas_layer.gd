extends CanvasLayer

@onready var speed_label = $SpeedLabel

func _process(delta):
	var player = get_tree().get_first_node_in_group("player")
	if player:
		var speed = abs(player.velocity.x)
		speed_label.text = "Speed: %.0f" % speed
