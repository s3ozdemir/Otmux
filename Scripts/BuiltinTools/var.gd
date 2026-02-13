extends Tool
#class_name Var

var config_path := "user://save_data.cfg"

func run(params : Array):
	if params.is_empty():
		get_all_variables()
	
	for param :String in params:
		if param.contains("="):
			var key = param.get_slice("=", 0)
			var value = param.get_slice("=", 1)
			save_variable(key,value)
			continue
		
		elif param.begins_with("-"):
			delete_value(param.replace("-",""))
			continue
		
		get_variable(param)
		

func save_variable(key : String, value : String):
	var cfg := ConfigFile.new()
	cfg.load(config_path)
	cfg.set_value("Env", key, value)
	
	cfg.save(config_path)

func get_variable(key : String):
	var cfg := ConfigFile.new()
	var err := cfg.load(config_path)
	if err == OK:
		cfg.get_value("Env",key)

func get_all_variables():
	var cfg := ConfigFile.new()
	var err = cfg.load(config_path)
	
	if !err == OK:
		var file = FileAccess.open(config_path,FileAccess.WRITE)
		fix_section(cfg)
		cfg.load(config_path)
	
	if !cfg.has_section("Env"):
		fix_section(cfg)
		cfg.load(config_path)
	
	cfg.save(config_path)
	var cfg_file := FileAccess.open(config_path,FileAccess.READ)
	
	echo(cfg_file.get_as_text())

func fix_section(cfg : ConfigFile):
	cfg.set_value("Env","a","")
	cfg.erase_section_key("Env","a")
	cfg.load(config_path)
	cfg.save(config_path)

func delete_value(key : String):
	var cfg := ConfigFile.new()
	cfg.load(config_path)
	cfg.erase_section_key("Env", key)
	cfg.save(config_path)
