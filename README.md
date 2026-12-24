# TJUThesis

天津大学学位论文 LaTeX 模板。

模板依据《天津大学关于博士、硕士学位论文统一格式的规定（2021 年修订，2026 年 11 月更新扉页版）》编写，使用 `ctexbook` 文档类，采用 `xelatex + biber` 编译。

## 主要特性

- 页面尺寸与页边距与 Word 模板一致：A4，上 27.5mm、下 25.4mm、左 35.7mm、右 27.7mm，页眉 15mm、页脚 17.5mm。
- 正文宋体、英文 Times New Roman，小四号字，固定行距 20 磅，首行缩进 2 字符。
- 章、节、小节、四级标题的字号、字体与前后间距符合规定。
- 页眉页脚：正文奇数页为章标题，偶数页为“天津大学硕士学位论文/博士学位论文”，页脚以小五号字居中显示页码。
- 支持中文/英文摘要、关键词、目录、参考文献、不编号章节（参考文献、发表论文、致谢等）。
- 图表公式按章编号：图 1-1、表 1-1、式 (1-1)；题注五号字居中。
- 参考文献：硕士/博士使用 GB/T 7714-2005 格式，支持 `biblatex` + `biber`。
- 支持学术学位/专业学位、硕士/博士及双面打印选项。

## 使用方法

```latex
\documentclass[master]{tjuthesis} % 硕士学位论文（默认）
% \documentclass[master, professional]{tjuthesis} % 专业学位硕士
% \documentclass[phd]{tjuthesis} % 博士学位论文
% \documentclass[master, print]{tjuthesis} % 双面打印版（奇偶页镜像页边距）

\graphicspath{{images/}}
\addbibresource{ref.bib}

\ctitle{天津大学硕士学位论文模板}
\etitle{Tianjin University Master's Thesis Template}
\author{XX}
\tutor{XX\quad 教授}
\subject{电子信息}
\professional{软件工程}
\college{天津大学智能与计算学部}
\date{二〇二六年五月}

% 2026 年 11 月更新版扉页信息
\clc{TN911}
\udc{004.9}
\schoolcode{10056}
\secretlevel{公开}
\defensedate{2026 年 5 月 20 日}
\committeemember{主席}{张三}{教授}{天津大学}

\begin{document}

\maketitle
\makedeclaration

\frontmatter
\begin{cnabstract}{模板，天津大学，硕士学位论文}
  中文摘要正文……
\end{cnabstract}

\begin{enabstract}{Template, Tianjin University, Master's thesis}
  English abstract text...
\end{enabstract}

\tableofcontents

\mainmatter
\chapter{绪论}
……

\tjuunnumberedchapter{参考文献}
\printbibliography[heading=none]

\tjuunnumberedchapter{致谢}
……

\end{document}
```

### 命令说明

| 命令/环境 | 说明 |
| --- | --- |
| `\ctitle{}` / `\etitle{}` | 中文/英文题目 |
| `\author{}` | 作者姓名 |
| `\tutor{}` | 导师姓名、职称 |
| `\subject{}` | 一级学科（专业学位为专业类别） |
| `\professional{}` | 研究方向（领域） |
| `\enterprisetutor{}` | 企业导师姓名、职称（专业学位） |
| `\college{}` / `\date{}` | 学院 / 日期 |
| `\clc{}` / `\udc{}` / `\schoolcode{}` / `\secretlevel{}` | 扉页分类号等信息 |
| `\defensedate{}` / `\committeemember{}{}{}{}` | 答辩日期 / 答辩委员会成员 |
| `\maketitle` | 生成电子版学位论文题名页（扉页） |
| `\makedeclaration` | 生成独创性声明与版权使用授权书 |
| `\frontmatter` | 前置部分：大写罗马数字页码、无页眉 |
| `cnabstract` / `enabstract` | 中英文摘要环境，参数为关键词列表 |
| `\mainmatter` | 正文：阿拉伯数字页码、页眉 |
| `\tjuunnumberedchapter{}` | 不编号章（自动加入目录并更新页眉） |

## 编译

本地安装 TeX Live 后可使用：

```bash
xelatex tjumain.tex
biber tjumain
xelatex tjumain.tex
xelatex tjumain.tex
```

或：

```bash
latexmk -xelatex tjumain.tex
```

也可以使用 `texd` 等远程编译服务。注意 `texd` 当前不接受文件名中的下划线。

## 字体

模板优先使用仓库自带的 `AdobeSong.otf`、`AdobeKai.otf`、`TimesNewRoman.otf`；黑体依次查找 `AdobeHeiti.otf`、系统 `SimHei`，否则回退到 TeX Live 自带的 `FandolHei`。默认会自动检测并回退，无需手动配置字体；如需强制使用其他字体，可修改 `tjuthesis.cls` 中的字体设置。

表格内容请使用五号字（示例中通过 `\zihao{5}` 设置）；图、表与正文之间按学校规定留出一行间距。

## 说明

- 官方 Word 模板、测试 PDF 和编译中间产物仅用于本地对照与测试，已通过 `.gitignore` 排除，不提交到仓库。
