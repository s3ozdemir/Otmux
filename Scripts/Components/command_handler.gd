#Command running scheme
#InputText > CommandHandler > OutputTex > InputText
extends Node
class_name CommandHandler

var default_path = OS.get_system_dir(OS.SYSTEM_DIR_DOCUMENTS)
var builtin_tools_path := "res://Scripts/BuiltinTools/"
var res_path_init := "res://"

func _ready() -> void:
	set_defaults()
	Global.command_entered.connect(_on_command_entered)

func _on_command_entered(input : String):
	#Run a command
	var commands := input.split("|")
	commands.reverse()
	
	for command in commands:
		if command == commands[0]:
			await run_shell_command(command)
			continue
		await run_shell_command(command + Global.current_output)

#Sub functions
func run_shell_command(input : String):
	var output : String
	input = input.strip_edges()
	if input == null:
		return output
	
	var space_index = input.find(" ")  # index of first space
	var command = input.substr(0,space_index)
	var params = input.substr(space_index + 1, input.length())
	params = params.split(" ")
	
	if space_index == -1 :
		command = input
		params = []
	
	var builtin_tools = get_tools()
	var path := find_script(command)
	
	if path == "":
		Global.output_ready.emit("no command")
		return
		
	if path.begins_with(res_path_init):
		await run_script(path,params)

func set_defaults():
	Global.current_direrctory = default_path

##returns builtin tool paths with dictionary type
func get_tools() -> Dictionary:
	var builtin_tools : Dictionary
	var dir = DirAccess.open(builtin_tools_path)
	var raw_files = dir.get_files()
	
	for file in raw_files:
		if file.get_extension() == "gd" or file.get_extension() == "gdc":
			builtin_tools[file.get_basename()] = builtin_tools_path.path_join(file)
	
#	getting gd or gdc files in BuiltinTool folder
#	Beacuse builtin tool is in apk.
#	(after compiled to apk, gd files convert from .gd to .gdc files)
	return builtin_tools

func run_script(path: String, params: Array):
	var code := get_code(path)
	#has_name_in_ClassDB(code)
	
	var script = GDScript.new()
	script.source_code = code
	var err = script.reload()
	
	if !code.contains("func run(params : Array):"):
		Global.output_ready.emit("file doesn't contain: \" func run(params : Array):\" ")
		return
	
	if err != OK:
		Global.output_ready.emit("parse error: Script couldn\'t load")
		return
	
	var script_instance = script.new()
	script_instance.run(params)
	# (run function is not optional, it is similar to main function in C )
	# eacht tool script needs a run function (gd script tools)

func find_script(command :String) -> String:
	var builtin_tools = get_tools()
	var path :String = ""
	for tool in builtin_tools.keys():
		if tool == command:
			path = builtin_tools[tool]
			return path
	
	if path == "":
		var cfg := ConfigFile.new()
		if cfg.load(Global.config_path) != OK:
			return ""
		
		var section_name = "custom_scripts"
		var keys = cfg.get_section_keys(section_name)
		
		for script in keys:
			if script == command:
				path = cfg.get_value(section_name, script)
				return path
			
	return ""

static func get_code(path : String) -> String:
	
	print_debug(path)
	var file := FileAccess.open(path,FileAccess.READ)
	if file == null:
		
		return ""
	
	var text = file.get_as_text()
	file.close()
	return text

func has_name_in_ClassDB(code :String):
	var forbidden := ClassDB.get_class_list()
	for line in code.split("\n"):
		line = line.strip_edges()
		if line.begins_with("class_name "):
			var name = line.substr(11).strip_edges()
			return forbidden.has(name)
		return false
	
	var aline := code.begins_with("class_name")
	
	
		
