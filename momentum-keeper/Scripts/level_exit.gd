extends Area2D

# Set this in the Inspector for each level
@export_file("*.tscn") var next_level: String = ""

func _ready():
	# Connect the signal when a body enters this area
	body_entered.connect(_on_body_entered)

func _on_body_entered(body: Node2D):
	# Check if it's the player
	if body.name == "Player":
		if next_level != "":
			# Change to next level
			get_tree().change_scene_to_file(next_level)
		else:
			print("No next level set!")
