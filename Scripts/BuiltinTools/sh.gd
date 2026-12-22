extends Tool

func run(params : Array):
	var output : Array
	OS.execute("echo",PackedStringArray(["hello", "world"]),output,true)
	print_debug(output)
	
