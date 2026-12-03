# Compilazione con LuaLaTeX: basta eseguire `latexmk` nella cartella del progetto.
$pdf_mode = 4;
$lualatex = 'lualatex -interaction=nonstopmode -file-line-error -halt-on-error %O %S';
@default_files = ('main.tex');
