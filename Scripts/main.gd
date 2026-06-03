extends Node

@onready var score_label = $UI/Score
@onready var player = $Player
@onready var high_score_label = $UI/HighScore
var save_path = "user://highscore.txt"
var current_score : int = 0
var high_score : int = 0
var time_passed : float = 0.0
var can_score : bool = true

# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	load_high_score()
	score_label.text = "Score: " + str(current_score)
	high_score_label.text = "High Score: " + str(high_score)


# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta: float) -> void:
	if not can_score:
		return
		
	if player.global_position.y < -20.0:
		can_score = false
		print("sugar we're going down down")
		
		if current_score>high_score:
			high_score = current_score
			high_score_label.text = "High Score: " + str(high_score)
			save_high_score()
		
		return
	
	time_passed += delta
	if time_passed >= 1.0:
		current_score+=1
		time_passed -=1
		
		score_label.text = "Score: " + str(current_score)


func load_high_score():
	if FileAccess.file_exists(save_path):
		var  file = FileAccess.open(save_path, FileAccess.READ)
		if file:
			var saved_text = file.get_as_text()
			high_score = saved_text.to_int()
	
func save_high_score():
	var file = FileAccess.open(save_path, FileAccess.WRITE)
	if file:
		file.store_string(str(high_score))
