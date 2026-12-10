# RF-758 (D-240): el preset «Web» exporta para itch.io sin hilos, con index.html y los mismos filtros que la PC.
# RF-758 también saca «Salir» del menú en la web, donde el navegador no deja cerrar la pestaña.
extends GutTest

var _presets: ConfigFile


func before_each() -> void:
	_presets = ConfigFile.new()
	assert_eq(_presets.load("res://export_presets.cfg"), OK)


func _section(preset_name: String) -> String:
	var i: int = 0
	while _presets.has_section("preset.%d" % i):
		if _presets.get_value("preset.%d" % i, "name") == preset_name:
			return "preset.%d" % i
		i += 1
	return ""


func test_web_preset_exports_index_html_without_threads() -> void:
	var web: String = _section("Web")
	assert_ne(web, "", "existe el preset Web")
	assert_eq(_presets.get_value(web, "platform"), "Web")
	assert_eq(str(_presets.get_value(web, "export_path")).get_file(), "index.html", "itch.io busca index.html")
	assert_false(_presets.get_value(web + ".options", "variant/thread_support"), "sin hilos: no pide SharedArrayBuffer")
	assert_true(_presets.get_value(web + ".options", "vram_texture_compression/for_desktop"))


func test_web_leaves_out_the_same_files_as_windows() -> void:
	assert_eq(_presets.get_value(_section("Web"), "exclude_filter"), _presets.get_value(_section("Windows Desktop"), "exclude_filter"))


func test_quit_is_hidden_only_on_the_web() -> void:
	assert_true(MainMenu.quit_available(false), "en PC y Android, «Salir» está")
	assert_false(MainMenu.quit_available(true), "en la web, no")


func test_novedades_1_0_is_approved_for_the_installed_version() -> void:
	var data: NewsData = NewsData.load_file(NewsData.DEFAULT_PATH)
	assert_true(data.is_valid())
	assert_eq(data.warnings_for(GameVersion.raw()), PackedStringArray(), "la 1.0.0 tiene entrada aprobada")
