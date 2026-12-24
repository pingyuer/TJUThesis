# TJUThesis

天津大学学位论文 LaTeX 模板，支持硕士、博士和本科毕业论文。

模板依据以下文件编写：

- 《天津大学关于博士、硕士学位论文统一格式的规定（2021 年修订，2026 年 11 月更新扉页版）》
- 天津大学本科生毕业设计（论文）撰写规范及最新版本科生毕业论文 Word 模板

使用 `ctexbook` 文档类，采用 `xelatex + biber` 编译。

## 快速开始

统一入口文件为 `tjumain.tex`。学位类型由参数 `\thesisdegree` 控制，可选 `master`（默认）、`phd`、`bachelor`。

### 方式一：直接修改 `tjumain.tex`（Overleaf 推荐）

打开 `tjumain.tex`，修改：

```latex
\providecommand{\thesisdegree}{master}
```

为 `bachelor`（本科）或 `phd`（博士），然后在本地或 Overleaf 中编译 `tjumain.tex`（编译器选 XeLaTeX，参考文献工具选 Biber）。

### 方式二：命令行传参数 / 使用脚本

```bash
# 硕士（默认）
bash build.sh master
# 博士
bash build.sh phd
# 本科
bash build.sh bachelor
```

生成文件分别为 `tjumain-master.pdf`、`tjumain-phd.pdf`、`tjumain-bachelor.pdf`。

也可以直接用 `xelatex` 传入参数（例如本科）：

```bash
xelatex -jobname=tjubachelor "\def\thesisdegree{bachelor}\input{tjumain}"
biber tjubachelor
xelatex -jobname=tjubachelor "\def\thesisdegree{bachelor}\input{tjumain}"
xelatex -jobname=tjubachelor "\def\thesisdegree{bachelor}\input{tjumain}"
```

本地手动编译默认硕士论文：

```bash
xelatex tjumain.tex
biber tjumain
xelatex tjumain.tex
xelatex tjumain.tex
```

## 填写论文信息

`tjumain.tex` 已同时列出各学位类型的字段，不需要的字段保持注释或留空即可，不会影响输出。

### 公共字段

```latex
\ctitle{论文题目}
\author{作者姓名}
\college{学院全称}
\tutor{导师姓名\quad 职称}
```

### 硕士 / 博士字段

```latex
\etitle{英文题目}
\subject{一级学科}              % 专业学位填写专业类别
\researchdirection{研究方向（领域）}
% \enterprisetutor{企业导师姓名\quad 职称} % 专业学位填写
\date{二〇二六年五月}
\clc{TN911}
\udc{004.9}
\schoolcode{10056}
\secretlevel{公开}
\defensedate{2026 年 5 月 20 日}
\committeemember{主席}{张三}{教授}{天津大学}
\committeemember{委员}{李四}{副教授}{天津大学}
```

> 说明：`\professional{}` 是旧命令名，仍可使用；推荐使用语义更明确的 `\researchdirection{}`。

### 本科字段

```latex
\major{专业名称}
\grade{2026级}
\studentid{3020XXXXXX}
\tjuyear{2026}                 % 页眉中的“天津大学XXXX届本科生毕业论文”
```

## 文档结构

统一入口文件 `tjumain.tex` 已包含完整结构：

```latex
\begin{document}

\maketitle         % 硕博：电子版题名页；本科：毕业论文封面
\makedeclaration   % 独创性声明（硕博含版权使用授权书）

\frontmatter
\begin{cnabstract}{关键词1，关键词2，关键词3}
  中文摘要正文……
\end{cnabstract}

\begin{enabstract}{Keyword 1, Keyword 2, Keyword 3}
  English abstract text...
\end{enabstract}

\tableofcontents

\mainmatter
\chapter{绪论}
……

\tjuunnumberedchapter{参考文献}
\printbibliography[heading=none]

\tjuunnumberedchapter{附\quad 录}
……

% 本科不包含“发表论文和参加科研情况说明”
\iftjubachelor\else
  \tjuunnumberedchapter{发表论文和参加科研情况说明}
\fi

\iftjubachelor
  \tjuunnumberedchapter{致\quad 谢}
\else
  \tjuunnumberedchapter{致谢}
\fi

\end{document}
```

`\iftjubachelor` 是对外公开的条件判断，可在文档中用于区分本科与其他学位类型。

### 命令说明

| 命令/环境 | 说明 |
| --- | --- |
| `\ctitle{}` / `\etitle{}` | 中文/英文题目（本科仅使用中文题目） |
| `\author{}` | 作者姓名 |
| `\tutor{}` | 导师姓名、职称 |
| `\subject{}` | 一级学科（专业学位为专业类别，硕博） |
| `\researchdirection{}` | 研究方向（领域），硕博；旧别名 `\professional{}` |
| `\enterprisetutor{}` | 企业导师姓名、职称（专业学位） |
| `\college{}` / `\date{}` | 学院 / 日期 |
| `\major{}` / `\grade{}` / `\studentid{}` | 专业 / 年级 / 学号（本科） |
| `\tjuyear{}` | 本科页眉中的毕业届别年份，如 `2026` |
| `\clc{}` / `\udc{}` / `\schoolcode{}` / `\secretlevel{}` | 扉页分类号等信息（硕博） |
| `\defensedate{}` / `\committeemember{}{}{}{}` | 答辩日期 / 答辩委员会成员（硕博） |
| `\maketitle` | 生成封面或题名页（按学位类型自动选择） |
| `\makedeclaration` | 生成独创性声明页（硕博含版权使用授权书；本科为独创性声明及导师声明） |
| `\frontmatter` | 前置部分：大写罗马数字页码、无页眉 |
| `cnabstract` / `enabstract` | 中英文摘要环境，参数为关键词列表 |
| `\mainmatter` | 正文：阿拉伯数字页码、页眉 |
| `\tjuunnumberedchapter{}` | 不编号章（自动加入目录并更新页眉） |

## 模板内容与格式

- 支持硕士学位论文（`master`）、博士学位论文（`phd`）和本科毕业论文（`bachelor`）。
- 硕士/博士的学校统一印制封面不在电子版中生成，`\maketitle` 生成的是 2026 年 11 月更新版电子题名页（扉页）；本科 `\maketitle` 生成毕业论文封面。
- 页面：A4，上 27.5mm、下 25.4mm、左 35.7mm、右 27.7mm，页眉 15mm、页脚 17.5mm。
- 正文：宋体、英文 Times New Roman，小四号字，固定行距 20 磅，首行缩进 2 字符。
- 硕博：第 1 章标题、2026 年 11 月更新版电子题名页、独创性声明与版权使用授权书、奇偶页页眉（奇数页章标题，偶数页“天津大学硕士学位论文/博士学位论文”）、正文每章从奇数页开始、GB/T 7714-2005 参考文献（17bp 行距 + 3bp 条目间距）。
- 本科：封面、独创性声明、页眉“天津大学XXXX届本科生毕业论文”、小五号居中页脚、单面排版、章标题“第一章”、连续脚注编号、GB/T 7714-2015 参考文献（20bp 行距）。
- 公共：中英文摘要与关键词、目录（三级标题、每级缩进 2 字符、点线前导）、图表公式按章编号（图 1-1、表 1-1、式 (1-1)）、五号字居中题注、不编号章（参考文献、附录、致谢、发表论文等）。
- 已包含附录、发表论文和参加科研情况说明（硕博）、致谢等完整组成；任务书、开题报告、评阅书、答辩记录等单独提交的材料不属于论文正文模板范围。
- 参考文献样式需要 TeX Live 中的 `biblatex-gb7714-2015` 宏包（同时提供 gb7714-2005 与 gb7714-2015 样式）。

## 字体与图片

模板优先使用仓库自带的 `AdobeSong.otf`、`AdobeKai.otf`、`TimesNewRoman.otf`；黑体依次查找 `AdobeHeiti.otf`、系统 `SimHei`，否则回退到 TeX Live 自带的 `FandolHei`。默认会自动检测并回退，无需手动配置字体；如需强制使用其他字体，可修改 `tjuthesis.cls` 中的字体设置。

本科封面使用 `images/tjuname.eps`（校名）和 `images/logo.jpg`（校徽）。如只有其他格式的校名图片，可在 `tjuthesis.cls` 的 `\tju@makecover` 中替换。

表格内容请使用五号字（示例中通过 `\zihao{5}` 设置）；图、表与正文之间按学校规定留出一行间距。

## 说明

- 官方 Word 模板、测试 PDF 和编译中间产物仅用于本地对照与测试，已通过 `.gitignore` 排除，不提交到仓库。
- 建议使用 `xelatex` 编译。请勿删除 `AdobeSong.otf`、`AdobeKai.otf`、`TimesNewRoman.otf`，以便在未安装相应字体的环境中保持排版一致。
