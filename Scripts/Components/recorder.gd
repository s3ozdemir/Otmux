extends Node
class_name Recorder

var user_path_init := "user://"
var file_name := "history.txt"

func _ready() -> void:
	Global.command_entered.connect(_on_command_enter)

# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta: float) -> void:
	pass

func _on_command_enter(command: String):
	var path := user_path_init.path_join(file_name)
	var file: FileAccess
	
	if FileAccess.file_exists(path):
		file = FileAccess.open(path, FileAccess.READ_WRITE)
		file.seek_end()
	else:
		file = FileAccess.open(path, FileAccess.WRITE)
	
	file.store_line(command)
	file.close()
	
