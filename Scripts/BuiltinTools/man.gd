extends Tool
#class_name Man

func run(params : Array):
	if params.is_empty():
		return
	var tool_name = params[0]
	var command_handler := Global.get_command_handler()
	var path = command_handler.find_script(tool_name)
	if path.is_empty():
		return
	
	var file := FileAccess.open(path,FileAccess.READ)
	
	echo(file.get_as_text())
	file.close()
