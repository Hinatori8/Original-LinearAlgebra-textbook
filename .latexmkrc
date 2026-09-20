# minted を使うとき（preamble.tex の \useminted を有効にしたとき）は
# -shell-escape が必須. 常時付けてあるので `latexmk` とだけ打てばビルドできる. 

# 引数なしの latexmk が 1a.tex 等の \input 断片まで
# 単体ビルドしようとするのを防ぐ. マスターのみを対象にする. 
@default_files = ('Integration_linear.tex');

$pdf_mode = 4;                       # lualatex
$lualatex = 'lualatex -shell-escape -synctex=1 -interaction=nonstopmode %O %S';

# 執筆中は `latexmk -pvc` を使う. 保存のたびに差分ビルド（通常 1 パス）が走るので, 
# 毎回 2〜3 パスかかる `latexmk` の打ち直しより速い. 
# 相互参照・目次が揺れているときだけ latexmk が自動で追加パスを回す. 

# %R-figure*.* は TikZ の外部化（tikzexternalize）を試したときの残骸. 
# 現在は外部化していないが, 混入したときに latexmk -c で片付けられるようにしておく. 
$clean_ext = 'synctex.gz nav snm run.xml bcf auxlock %R-figure*.md5 %R-figure*.pdf %R-figure*.dpth %R-figure*.log';
