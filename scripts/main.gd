extends Node2D
@onready var score_label: Label = $HUD/ScorePanel/ScoreLabel
@onready var level_root: Node2D = $LevelRoot

var score: int = 0
var flag_shown := false

# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	_setup_level()
	level_root.flag_reached.connect(_on_flag_reached)


# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(_delta: float) -> void:
	pass

func _setup_level() -> void:
	var apples = $LevelRoot.get_node_or_null("Apples")
	if apples:
		for apple in apples.get_children():
			apple.collected.connect(increase_score) 
	
	var enemies = $LevelRoot.get_node_or_null("Enemies")
	if enemies:
		for enemy in enemies.get_children():
			enemy.player_died.connect(_on_player_died)



func _on_player_died(body):
	body.die()
	await get_tree().create_timer(1.0).timeout
	get_tree().reload_current_scene()


func increase_score() -> void:
	score += 1
	score_label.text = "SCORE : %s" % score
	if score >= 5 and not flag_shown:
		flag_shown = true
		level_root.show_flag()
		
func _on_flag_reached() -> void:
	end_game()
	
func end_game() -> void:
	get_tree().quit()
	
