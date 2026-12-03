# Compilazione con LuaLaTeX: basta eseguire `latexmk` nella cartella del progetto.
# Il PDF prodotto è bit2alert.pdf.
$pdf_mode = 4;
$lualatex = 'lualatex -interaction=nonstopmode -file-line-error -halt-on-error %O %S';
@default_files = ('main.tex');
$jobname = 'bit2alert';
