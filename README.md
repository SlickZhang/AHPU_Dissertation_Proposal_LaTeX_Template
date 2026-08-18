# AHPU 硕士学位研究生毕业论文（设计）开题报告论证记录表 —— LaTeX 模板

基于 [安徽工程大学（AHPU）](https://www.ahpu.edu.cn/) 开题报告 Word 版式制作的 LaTeX 模板。
页面布局、字体字号、表格结构、页眉页脚均与 Word 原版一致，可直接编译出可打印/提交的 PDF。

---

## 目录

1. [模板简介](#1-模板简介)
2. [目录结构](#2-目录结构)
3. [环境要求](#3-环境要求)
4. [LaTeX 环境安装（Windows）](#4-latex-环境安装windows)
5. [编辑器安装（VS Code）](#5-编辑器安装vs-code)
6. [编译方法](#6-编译方法)
7. [填写步骤](#7-填写步骤)
8. [常见问题](#8-常见问题)

---

## 1. 模板简介

本模板完整复现 AHPU 硕士学位研究生开题报告论证记录表的版式，包含：

| 部分 | 内容 |
| ---- | ---- |
| 封面 | 校徽、标题、论文题目、学号/姓名/学院/专业/研究方向/导师/攻读学位 |
| 正文 | 一、立题依据（含参考文献目录）；二、研究内容和目标；三、研究方案设计及可行性分析；四、特色之处；五、研究基础与工作条件 |
| 附表 | 学位论文工作计划表、导师意见、专家名单 + 开题报告专家意见、专家论证意见 |

所有需要填写的位置均以 **【】** 标注，全文搜索 `【` 即可快速定位待填项。

## 2. 目录结构

```
AHPU_Dissertation_Proposal_LaTeX_Template/
├── main.tex                 # 主文件：封面 + 正文表格骨架（在此填写个人信息）
├── setup.tex                # 宏包与格式配置（页面、字体、页眉页脚、参考文献样式等）
├── refs.bib                 # 参考文献数据库（BibLaTeX + gb7714-2015 国标格式）
├── README.md                # 本文档
├── .latexmkrc               # latexmk 编译配置（XeLaTeX + biber，输出到 build/）
├── .gitignore
├── .vscode/settings.json    # VS Code + LaTeX Workshop 推荐配置
├── contents/                # 正文各章节（按节拆分，便于编辑）
│   ├── 01_basis.tex         # 一、立题依据
│   ├── 02_content.tex       # 二、研究内容和目标
│   ├── 03_plan.tex          # 三、研究方案设计及可行性分析
│   ├── 04_features.tex      # 四、本研究课题的特色之处
│   ├── 05_foundation.tex    # 五、研究基础与工作条件
│   ├── 06_schedule.tex      # 学位论文工作计划表
│   ├── 07a_advisor.tex      # 导师意见
│   ├── 07bc_combined.tex    # 专家名单 + 开题报告专家意见
│   └── 07d_argument.tex     # 专家论证意见
└── figures/                 # 图片目录
    └── fig1.png             # 校徽（封面与页眉使用，请替换为贵校校徽）
```

## 3. 环境要求

| 项目 | 要求 |
| ---- | ---- |
| 操作系统 | Windows / macOS / Linux 均可（本文以 Windows 为例） |
| TeX 发行版 | **MiKTeX**（本模板以 MiKTeX 为例，TeX Live 亦可） |
| Perl | **latexmk 运行依赖**（MiKTeX 下需单独安装，推荐 Strawberry Perl，见 [4.2](#42-安装-perllatexmk-运行依赖)） |
| 编译引擎 | **XeLaTeX**（中文排版必需，不能用 pdfLaTeX） |
| 文献编译 | **biber** + `biblatex-gb7714-2015` 样式（国标 GB/T 7714） |
| 中文字体 | 宋体 SimSun、黑体 SimHei（Windows 自带；macOS/Linux 需另行配置） |
| 编辑器（可选） | VS Code + LaTeX Workshop 插件 |

> 本机（Windows + MiKTeX + Strawberry Perl）已验证：所需宏包（ctex、biblatex、fontspec、mdframed、longtable 等）
> 与字体均齐备，模板可直接编译。

## 4. LaTeX 环境安装（Windows）

### 4.1 安装 MiKTeX（推荐，约 200 MB）

1. 打开官网 <https://miktex.org/download>，下载 Windows 安装包（`Setup MikTeX`）；
2. 双击安装，安装类型选 **"Anyone who uses this computer"**，其余保持默认；
3. 安装完成后打开 **MiKTeX Console**，首次使用会提示初始化，等待完成；
4. 在 MiKTeX Console 的 **Settings → General** 中，将
   **"Install missing packages on-the-fly"** 设为 **Yes**（自动补装缺失宏包）；
5. 验证安装：打开命令提示符（Win+R 输入 `cmd`），执行：

```bat
xelatex --version
biber --version
```

若均能输出版本号，说明 MiKTeX 安装成功（`latexmk` 需待 [4.2](#42-安装-perllatexmk-运行依赖) 装好 Perl 后再验证）。

> **备选方案：TeX Live**
> 从 <https://tug.org/texlive/> 下载 ISO 或使用 install-tl 安装，
> 安装体积较大（约 4 GB），但宏包最全、跨平台一致。安装后同样提供
> xelatex / biber / latexmk 命令（TeX Live 已内置 latexmk 及所需 Perl，
> 一般无需再装 Perl）。

### 4.2 安装 Perl（latexmk 运行依赖）

> 本模板默认用 **latexmk** 编译（VS Code 的 LaTeX Workshop 配方与命令行均如此）。
> MiKTeX 提供的 latexmk 是 Perl 脚本，**必须**单独安装 Perl 才能运行，
> 否则会报 `latexmk: The script interpreter is not found` 之类的错误。

1. 下载 **Strawberry Perl**（推荐，免费开源）：<https://strawberryperl.com/>，
   选择 Windows 64 位的 MSI 安装包；
2. 双击安装，一路 Next 保持默认即可（安装程序会自动把 perl 加入 PATH）；
3. 重新打开一个命令提示符窗口，执行：

```bat
perl --version
latexmk --version
```

若 `latexmk --version` 能正常输出版本号，说明 Perl 与 latexmk 均已就绪。

> 说明：MiKTeX 自带的 biber 是打包好的独立 exe，无需额外 Perl；
> 仅当使用 latexmk（本模板推荐方式）时才需要 Perl。

### 4.3 安装国标参考文献样式 biblatex-gb7714-2015

本模板参考文献采用 GB/T 7714 国标格式。若编译时提示找不到 `gb7714-2015.bbx`，执行：

```bat
mpm --install=biblatex-gb7714-2015
```

（MiKTeX 下使用 `mpm` 命令；TeX Live 下用 `tlmgr install biblatex-gb7714-2015`）

> 若已开启自动补装宏包，也可直接编译，MiKTeX 会自动询问/安装。

### 4.4 中文字体

- **Windows**：系统自带宋体（simsun.ttc）与黑体（simhei.ttf），无需额外安装；
- **macOS**：`setup.tex` 与 `main.tex` 中字体名为 SimSun/SimHei，需将
  `\setCJKfamilyfont{zhsong}[AutoFakeBold = {2.17}]{SimSun}` 改为
  macOS 自带字体（如 `Songti SC`、`Heiti SC`），或改用 ctex 的
  `fontset=macnew` 选项；
- **Linux**：安装 fonts-noto-cjk 等中文字体，或在文档类中加 `fontset=ubuntu` 等选项。

## 5. 编辑器安装（VS Code）

1. 下载并安装 VS Code：<https://code.visualstudio.com/>；
2. 在扩展市场（Ctrl+Shift+X）搜索安装 **LaTeX Workshop** 扩展；
3. 用 VS Code 打开本模板文件夹（`文件 → 打开文件夹`）；
4. 本模板已内置 `.vscode/settings.json`，自动完成以下配置：
   - 编译配方：`latexmk (XeLaTeX)`（latexmk 会读取根目录 `.latexmkrc`）；
   - 编译引擎：XeLaTeX（`-xelatex`）；
   - 输出目录：`build/`（PDF 与中间文件均输出于此）；
   - 保存 `.tex` 文件时自动编译（autoBuild = onSave）。

## 6. 编译方法

### 6.1 VS Code 方式（推荐）

- 打开 `main.tex`，保存文件即自动编译；
- 编译完成后，**Ctrl+Alt+V**（或点侧栏 TeX 图标 → `View LaTeX PDF`）预览 `build/main.pdf`；
- 正反向搜索：Ctrl+点击 PDF 中文字可跳回源码（依赖 synctex）。

### 6.2 命令行方式

```bat
rem 首次编译（latexmk 会自动执行 xelatex + biber 多趟编译）
latexmk -xelatex -synctex=1 -interaction=nonstopmode main.tex

rem 清理中间文件（保留 build/main.pdf）
latexmk -c

rem 彻底清理（连 PDF 一起删除）
latexmk -C
```

> 要点：必须使用 **XeLaTeX + biber**。若用其他编辑器编译，
> 请勿使用 pdfLaTeX，参考文献必须走 biber（不能只用 bibtex）。

## 7. 填写步骤

按以下顺序逐项替换【】占位内容：

1. **封面**（`main.tex`）：替换
   学号、姓名、学院、专业（领域）、研究方向、导师姓名（职称）、攻读学位、论文题目；
2. **表头**（`main.tex`）：替换论文题目、选题来源、论文类型、开题日期；
3. **正文各章节**（`contents/01_basis.tex` ~ `contents/05_foundation.tex`）：
   将各文件中的【】占位说明替换为你的实际研究内容；
4. **参考文献**（`refs.bib`）：删除示例条目，按相同格式添加你的文献，
   正文中用 `\cite{条目key}` 引用（示例见 `contents/01_basis.tex`）；
5. **工作计划表**（`contents/06_schedule.tex`）：替换各阶段时间、研究内容与预期效果，
   行数可增删（复制整行 `…\\ \hline` 即可）；
6. **专家相关表格**（`contents/07a_advisor.tex`、`07bc_combined.tex`、`07d_argument.tex`）：
   专家名单按实际情况填写；意见与签名部分可打印后手写；
7. **图片**：将论文插图放入 `figures/` 目录；
   `figures/fig1.png` 为校徽（封面高 2.8cm、页眉高 43pt 两处使用），请替换为贵校校徽。

> 小技巧：VS Code 中按 **Ctrl+Shift+F** 搜索 `【` 可列出所有待填项，逐条跳转填写。

## 8. 常见问题

| 问题 | 解决方法 |
| ---- | ---- |
| 编译报错 `Font ... not found` / 字体相关 | 确认系统已安装 SimSun/SimHei；macOS/Linux 见 [4.4 中文字体](#44-中文字体) |
| 报错 `AutoFakeBold` 相关 | 将 `main.tex` 与 `setup.tex` 中的字体名改为本机可用字体 |
| 参考文献不显示 | 必须 XeLaTeX + biber 双趟编译（latexmk 自动处理）；正文需有 `\cite{...}` |
| 找不到 `gb7714-2015.bbx` | 见 [4.3 安装国标参考文献样式](#43-安装国标参考文献样式biblatex-gb7714-2015) |
| 校徽显示"校徽缺失" | `figures/fig1.png` 不存在；放入图片即可（模板已用 `\IfFileExists` 优雅降级） |
| 图片显示"图片缺失" | 按 `contents/02_content.tex`、`03_plan.tex` 中注释示例放入对应图片文件 |
| 编译很慢 | 首次编译需生成字体缓存/宏包索引，属正常现象；之后会快很多 |
| 中文显示为方块（□□） | 字体未加载成功，检查 XeLaTeX 引擎与中文字体配置 |
| 页码/页眉不对 | 首页（封面）默认无页眉页脚；正文页眉由 `setup.tex` 中 fancyhdr 配置控制 |

---

如需反馈问题或改进建议，请在模板工程目录下提交 Issue，或联系模板维护者。
