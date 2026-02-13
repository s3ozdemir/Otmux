extends Tool
#class_name Gd

func run(params : Array):
	echo("%s" %str(params))
	var text := str(params)
	var code:String = text.erase(0).erase(text.length()-2)
	echo(code)
	Global.command_entered.emit(code)
	
