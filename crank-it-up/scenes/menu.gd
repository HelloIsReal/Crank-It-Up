extends Node2D


var musicBus="Master"

# Called when the node enters the scene tree for the first time.
func _ready(): # probably not efficient but it works :sob:
	#var musicBus = AudioServer.get_bus_index("Master")
	#var value = db_to_linear(AudioServer.get_bus_volume_db(musicBus))
	#value_changed.connect(_on_volume_value_changed())
	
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
	tween = get_tree().create_tween().set_parallel(true)
	tween.tween_property($gameText, "position", Vector2(500,40), 1.5).set_trans(Tween.TRANS_CUBIC)
	tween.tween_property($playButton, "position", Vector2(590,480), 1.5).set_trans(Tween.TRANS_CUBIC)
	await tween.finished


func _on_volume_value_changed(value):
	var busIndex = AudioServer.get_bus_index("Master")
	AudioServer.set_bus_volume_db(busIndex, linear_to_db(value))
