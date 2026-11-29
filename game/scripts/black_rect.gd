extends Sprite2D


# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	Globals.player_caught.connect(_on_player_caught)


func _on_player_caught(law: Globals.Law) -> void:
	self.visible = true
