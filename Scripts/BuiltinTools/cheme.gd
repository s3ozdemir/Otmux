extends Tool
#class_name Cheme

func run(params : Array):
	if params.is_empty():
		echo(Messages.parameter_message)
	
	var font :String = params[0]
	if font.is_valid_int():
		var font_size = int(font)
		var otmux : Otmux= Global.get_otmux()
		otmux.theme.default_font_size = font_size
