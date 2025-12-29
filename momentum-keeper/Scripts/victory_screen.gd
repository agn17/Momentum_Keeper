extends CanvasLayer

@onready var retry_button = $Panel/VBoxContainer/Retry

var next_level_path: String = ""
var current_level_path: String = ""
var completion_time: float = 0.0

func _ready():
	# Pause the game
	get_tree().paused = true
	
	# Connect button signals
	retry_button.pressed.connect(_on_retry_pressed)
	
	# Display stats
	
	# Play entrance animation
	


func _on_retry_pressed():
	get_tree().change_scene_to_file("res://Scenes/level.tscn")

# Call this to show the victory screen
static func show_victory(time: float, next_level: String = "", current_level: String = ""):
	var victory_scene = load("res://scenes/VictoryScreen.tscn").instantiate()
	victory_scene.completion_time = time
	victory_scene.next_level_path = next_level
	victory_scene.current_level_path = current_level
	
	# Add to current scene tree
	var root = Engine.get_main_loop().root
	root.add_child(victory_scene)
