extends Node
const save = "user://netandyahoo.cfg"
var beeh: bool = false
func _ready() -> void:
	var cfg = ConfigFile.new()
	if cfg.load(save) == OK:
		beeh = cfg.get_value("secrets", "beeh", false)

func unlocksmth() -> void:
	beeh = true
	var cfg = ConfigFile.new()
	cfg.set_value("secrets", "beeh", true)
	cfg.save(save)
func set_beeh(value: bool) -> void:
	beeh = value
	var cfg = ConfigFile.new()
	cfg.set_value("secrets", "beeh", value)
	cfg.save(save)
