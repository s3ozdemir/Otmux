extends CodeEdit
class_name InputText

@export var output_text: OutputText 
@export var output_container: ScrollContainer
@export var input_split : VSplitContainer
@export var v_keyboard_height := 0.0

func _ready() -> void:
	#mouse_entered.connect(_on_mouse_entered)
	#mouse_exited.connect(_on_mouse_exited)
	Global.waited.connect(on_waited)
	

func _process(_delta: float) -> void:
	if DisplayServer.has_feature(DisplayServer.FEATURE_VIRTUAL_KEYBOARD):
		v_keyboard_height = DisplayServer.virtual_keyboard_get_height()
	if v_keyboard_height > 0:
		input_split.split_offset = -v_keyboard_height
	else:
		input_split.split_offset = 0

func _gui_input(event: InputEvent) -> void:
	if has_focus():
		if event is InputEventKey and event.pressed:
			if event.keycode == KEY_ENTER:
				accept_event()
				Global.command_entered.emit(text)
				clear_outputs(text)
				text = ""

func lock_input_text(time : float = 3):
	editable = false
	await get_tree().create_timer(time).timeout
	editable = true

func clear_outputs(input : String):
	if input == "clear":
		output_text.text = ""

func on_waited(delay : float):
	lock_input_text(delay)
