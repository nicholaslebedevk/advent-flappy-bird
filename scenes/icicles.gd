extends Node2D

signal scored

func _ready() -> void:
	$ScoreZone.body_entered.connect(_on_score_zone_body_entered)

func _on_score_zone_body_entered(body: Node2D) -> void:
	if body is CharacterBody2D:
		scored.emit()
