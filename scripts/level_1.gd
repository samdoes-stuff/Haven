extends Node2D

signal flag_reached

@onready var flag: Area2D = $Flag
@onready var animated_sprite_2d: AnimatedSprite2D = $Flag/AnimatedSprite2D

func _ready() -> void:
	flag.visible = false
	flag.set_deferred("monitoring", false)
	flag.body_entered.connect(_on_flag_body_entered)

func show_flag() -> void:
	flag.visible = true
	flag.set_deferred("monitoring", true)
	animated_sprite_2d.play("pop")

func _on_flag_body_entered(body: Node2D) -> void:
	if body.is_in_group("player"):
		flag_reached.emit()
