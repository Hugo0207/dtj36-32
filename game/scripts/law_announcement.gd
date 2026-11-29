extends Control

@onready var law_list: Label = $Background/LawList
@onready var law_sound: AudioStreamPlayer = $LawSound

# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	process_mode = Node.PROCESS_MODE_ALWAYS
	visible = false
	Globals.level_started.connect(_on_level_started)
	
# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta: float) -> void:
	pass

func _on_level_started(level_data: LevelData) -> void:
	var lines: Array[String] = []
	for law in level_data.laws:
		lines.append("• " + Globals.LAW_TEXTS[law])
	law_list.text = "\n".join(lines)
	visible = true
	law_sound.play()
	get_tree().paused = true
	
func _unhandled_input(event: InputEvent) -> void:
	if visible and event is InputEventKey and event.pressed and event.physical_keycode == KEY_E and not event.is_echo():
		visible = false
		get_tree().paused = false
		get_viewport().set_input_as_handled() 
