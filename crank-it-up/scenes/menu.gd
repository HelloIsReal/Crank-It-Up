extends Node2D



func _ready(): # probably not efficient but it works :sob:
	
	
	var tween = get_tree().create_tween()
	tween.tween_property($volume, "position", Vector2(600,50), 1).set_trans(Tween.TRANS_ELASTIC)
	await tween.finished
	tween = get_tree().create_tween()
	tween.tween_property($volume, "value", 100.0, 2).set_trans(Tween.TRANS_EXPO)
	await tween.finished
	
	tween = get_tree().create_tween().set_parallel()
	tween.tween_property($volume, "position", Vector2(65,50), 0.75).set_trans(Tween.TRANS_CUBIC)
	tween.tween_property($volumeText, "modulate:a", 1, 2)
	await tween.finished
#	tween = get_tree().create_tween()
	
	#await tween.finished
	tween = get_tree().create_tween().set_parallel(true)
	tween.tween_property($gameText, "position", Vector2(450,40), 1.5).set_trans(Tween.TRANS_CUBIC)
	tween.tween_property($playButton, "position", Vector2(540,480), 1.5).set_trans(Tween.TRANS_CUBIC)
	await get_tree().create_timer(1).timeout
	$crankItUp.play()
	await tween.finished


#func _on_volume_value_changed(value):
	#var busIndex = AudioServer.get_bus_index("Master")
	#AudioServer.set_bus_volume_db(busIndex, linear_to_db(value))
