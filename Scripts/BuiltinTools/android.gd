extends Tool
#class_name Android

# Called when the node enters the scene tree for the first time.
func run(params: Array):
	var path: String = params[0]
	var arguments := PackedStringArray()
	if params[1] is String:
		arguments = params[1].split(" ", false)
	else:
		arguments = PackedStringArray(params[1])

	var output := []
	var exit_code := OS.execute(path, arguments, output, true)
	Global.output_ready.emit.call_deferred(exit_code, output)
