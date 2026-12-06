extends Control

@export var songs: Array[AudioStream] = []
@onready var samplePlayer = $sampleMusicPlayer


var currentMenuSong=""



func _on_divide_et_impera_mouse_entered():
	if !samplePlayer.playing or currentMenuSong != "divideEtImpera":
		currentMenuSong="divideEtImpera"
		samplePlayer.volume_db = -40.0
		samplePlayer.stream = load("res://songs/Divide et impera!.ogg")
		samplePlayer.play(90)
		var tween = get_tree().create_tween()
		tween.tween_property(samplePlayer, "volume_db", 0,2)
	var tween = get_tree().create_tween()
	tween.tween_property($divideEtImpera, "scale", Vector2(1,1), 0.2).set_trans(Tween.TRANS_CUBIC)


func _on_divide_et_impera_mouse_exited():
	var tween = get_tree().create_tween()
	tween.tween_property($divideEtImpera, "scale", Vector2(0.8,0.8), 0.2).set_trans(Tween.TRANS_CUBIC)


func _on_shortest_mashcore_mouse_entered():
	if !samplePlayer.playing or currentMenuSong != "shortestMashcore" :
		currentMenuSong="shortestMashcore"
		samplePlayer.volume_db = -40.0
		samplePlayer.stream = load("res://songs/The Shortest Mashcore Ever.mp3")
		samplePlayer.play()
		var tween = get_tree().create_tween()
		tween.tween_property(samplePlayer, "volume_db", 0,2)
	var tween = get_tree().create_tween()
	tween.tween_property($shortestMashcore, "scale", Vector2(1,1), 0.2).set_trans(Tween.TRANS_CUBIC)


func _on_shortest_mashcore_mouse_exited():
	var tween = get_tree().create_tween()
	tween.tween_property($shortestMashcore, "scale", Vector2(0.8,0.8), 0.2).set_trans(Tween.TRANS_CUBIC)


func _on_divide_et_impera_pressed():
	get_tree().change_scene_to_file("res://scenes/main.tscn")
