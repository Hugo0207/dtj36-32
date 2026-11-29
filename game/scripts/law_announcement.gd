extends Control

@onready var law_names: Label = $Background/HBox/LawNames
@onready var law_texts: Label = $Background/HBox/LawTexts
@onready var law_sound: AudioStreamPlayer = $LawSound
@onready var vbox_law: VBoxContainer = $Background/HBox/VBoxLaw
@onready var vbox_desc: VBoxContainer = $Background/HBox/VBoxDescription
@onready var anim_player: AnimationPlayer = $AnimationPlayer

func _ready() -> void:
	process_mode = Node.PROCESS_MODE_ALWAYS
	visible = false
	Globals.level_started.connect(_on_level_started)
	
func _on_level_started(level_data: LevelData) -> void:
	var lines_names: Array[String] = []
	var lines_texts: Array[String] = []
	for law in level_data.laws:
		lines_names.append(Globals.LAW_NAMES[law] + ":")
		lines_texts.append(" " + Globals.LAW_TEXTS[law])
	law_names.text = "\n".join(lines_names).to_upper()
	law_texts.text = "\n".join(lines_texts)
		
	visible = true
	anim_player.play("new_laws")
	law_sound.play()
	get_tree().paused = true

func _unhandled_input(event: InputEvent) -> void:
	if visible and event is InputEventKey and event.pressed and event.physical_keycode == KEY_E and not event.is_echo():
		visible = false
		get_tree().paused = false
		get_viewport().set_input_as_handled() 
