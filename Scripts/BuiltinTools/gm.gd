extends Tool


func run(params : Array):
	if params.is_empty():
		return 
	
	var path = params[0]
	var code := CommandHandler.get_code(path)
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
