extends Tool
#class_name Req

var output_datas : Array
var datas : Array
var done := false

func run(params : Array):
	if params.is_empty() or params == null:
		echo(Messages.parameter_message)
		return
	
	var url = params[0]
	if url is not String:
		echo("url is not string")
		return
	
	var http_req : HttpManager = Global.get_http_manager()
	http_req.request(url)
