extends Tool
#class_name History

func run(params : Array):
	var file := FileAccess.open("user://history.txt", FileAccess.READ)
	if file == null:
		echo("null")
		return
	
	var text = file.get_as_text()
	echo(text)
