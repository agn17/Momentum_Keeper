extends Area2D

func _on_body_entered(body):
	print("Key Collected")
	queue_free()
