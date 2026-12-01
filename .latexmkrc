# latexmk configuration — lets you build with just:  latexmk main.tex
#
# LuaLaTeX is required (fontspec, polyglossia).
# -shell-escape is required by minted (code listings).
# biber resolves the biblatex/APA references.

$pdf_mode = 4;   # 4 = LuaLaTeX

$lualatex = 'lualatex -shell-escape -interaction=nonstopmode -file-line-error -synctex=1 %O %S';

$bibtex_use = 2; # run biber whenever needed, delete .bbl on clean

# Extra files removed by `latexmk -c`
$clean_ext = 'bbl run.xml synctex.gz aux.bak loa lol nav snm pyg pygtex pygstyle';
