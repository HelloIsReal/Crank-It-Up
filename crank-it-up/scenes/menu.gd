extends Node2D


# Called when the node enters the scene tree for the first time.
func _ready(): # probably not efficient but it works :sob:
	var tween = get_tree().create_tween()
	tween.tween_property($volume, "position", Vector2(600,50), 1).set_trans(Tween.TRANS_ELASTIC)
	await tween.finished
	tween = get_tree().create_tween()
	tween.tween_property($volume, "value", 100.0, 1).set_trans(Tween.TRANS_CUBIC)
	$crankItUp.play()
	await tween.finished
	tween = get_tree().create_tween()
	tween.tween_property($volume, "position", Vector2(65,50), 0.75).set_trans(Tween.TRANS_CUBIC)
	await tween.finished
	tween = get_tree().create_tween()
	tween.tween_property($volumeText, "modulate:a", 1, 2)
	await tween.finished
