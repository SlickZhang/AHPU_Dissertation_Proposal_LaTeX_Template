# latexmk 配置文件 —— 参考 SJTUThesis 风格
#
#   需要 latexmk >= 4.59

# 设置时区
$ENV{'TZ'} = 'Asia/Shanghai';

# 确保源文件搜索路径
ensure_path('TEXINPUTS', './');
ensure_path('BIBINPUTS', './');
ensure_path('BSTINPUTS', './');

# PDF 生成引擎:
#   1 = pdfLaTeX
#   3 = LaTeX + DVIPDFMx
#   4 = LuaLaTeX
#   5 = XeLaTeX  (中文推荐)
$pdf_mode = 5;

# 所有输出（PDF + 中间文件）放入 build 目录
$out_dir = 'build';

# 启用 synctex（正向/反向搜索）
# 移除 set_tex_cmds —— $out_dir 已自动处理 -output-directory 注入
# set_tex_cmds('-synctex=1 %O %S');
$extra_options = '-synctex=1 %O %S';

# 自动处理 bibtex
$bibtex_use = 2;

# 只编译主文件，避免把 setup.tex 等被引用的文件当作独立文档编译
@default_files = ('main.tex');

# 额外清理的扩展名
$clean_ext .= ' loa';

# 保留 .gls .glo（如使用 glossaries 宏包）
$clean_ext .= ' glo gls';
