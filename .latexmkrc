# minted を使うため -shell-escape が必須。
# これで `latexmk` とだけ打てばビルドできる。

# 引数なしの latexmk が 1a.tex 等の \input 断片まで
# 単体ビルドしようとするのを防ぐ。マスターのみを対象にする。
@default_files = ('Integration_linear.tex');

$pdf_mode = 4;                       # lualatex
$lualatex = 'lualatex -shell-escape -synctex=1 -interaction=nonstopmode %O %S';
$clean_ext = 'synctex.gz nav snm run.xml bcf';
