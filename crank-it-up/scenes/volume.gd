extends VSlider

@export_enum("Master","SFX") var busName: String = "Master"
var busIndex: int


func _ready():
	await get_tree().create_timer(3).timeout
	busIndex = AudioServer.get_bus_index(busName)
	value_changed.connect(_on_value_changed)
	AudioServer.set_bus_volume_db(busIndex,linear_to_db(value))

func _on_value_changed(value: float) -> void:
	AudioServer.set_bus_volume_db(busIndex,linear_to_db(value))
