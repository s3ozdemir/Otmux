extends Tool

func run(params : Array):
	var output = []
	var exit_code = OS.execute("ls", ["-l", "/"], output)
	echo("not ready")
	echo(str(exit_code))
