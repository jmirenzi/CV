# Build with LuaLaTeX; let documents find classes in templates/*/
$pdf_mode = 4;
$out_dir = 'build';
ensure_path('TEXINPUTS', './templates//');
