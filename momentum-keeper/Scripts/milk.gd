extends Area2D

func _on_body_entered(body):
	print("Milk Collected")
	queue_free()
