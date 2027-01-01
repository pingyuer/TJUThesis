# TJUThesis

> **非官方声明**：本模板不是天津大学官方模板，格式依据研究生院发布的官方规定实现，详见 [NOTICE.md](NOTICE.md)。

天津大学学位论文 LaTeX 模板，支持硕士、博士和本科毕业论文。

内容主要参照两份文件：《天津大学关于博士、硕士学位论文统一格式的规定（2021 年修订，2026 年 11 月更新扉页版）》和天津大学本科毕业论文的最新 Word 模板 / 撰写规范。底层使用 `ctexbook`，编译方式是 `xelatex + biber`。

不想先装环境的话，可以直接看 `preview/` 里编译好的三份 PDF：

- 硕士范文：[preview/tjumain-master.pdf](preview/tjumain-master.pdf)
- 博士范文：[preview/tjumain-phd.pdf](preview/tjumain-phd.pdf)
- 本科范文：[preview/tjumain-bachelor.pdf](preview/tjumain-bachelor.pdf)

## 怎么开头

主文件是 `tjumain.tex`，开头两行决定用哪个模板：

```latex
\providecommand{\thesisdegree}{master}    % master / phd / bachelor
\providecommand{\thesisoptions}{academic} % academic / professional / print
```

- 硕士用 `master`，博士用 `phd`，本科用 `bachelor`。
- 专业学位把 `academic` 改成 `professional`；双面打印版再带上 `print`，例如 `professional,print`。
- 本科模式下第二行保持 `academic` 即可，其他选项会被忽略。

不想改文件的话，也可以在命令行传参数：

```bash
bash build.sh                 # 硕士（学术学位）
bash build.sh master professional
bash build.sh phd
bash build.sh bachelor
```

输出分别是 `tjumain-master.pdf`、`tjumain-phd.pdf`、`tjumain-bachelor.pdf`；带额外选项时文件名会带上选项，比如 `tjumain-master-professional.pdf`、`tjumain-master-professional-print.pdf`。脚本做的事其实就是跑三遍 `xelatex` 和一遍 `biber`：

```bash
# 以本科为例
xelatex -jobname=tjumain-bachelor "\def\thesisdegree{bachelor}\input{tjumain}"
biber tjumain-bachelor
xelatex -jobname=tjumain-bachelor "\def\thesisdegree{bachelor}\input{tjumain}"
xelatex -jobname=tjumain-bachelor "\def\thesisdegree{bachelor}\input{tjumain}"
```

仓库里也放了三个范文入口：

- `tjumain.tex`：硕士范文（默认），也可以改参数当博士或本科用
- `tjuphd.tex`：博士范文，内部把 `\thesisdegree` 设为 `phd` 后引入 `tjumain.tex`
- `tjubachelor.tex`：本科范文，内部把 `\thesisdegree` 设为 `bachelor` 后引入 `tjumain.tex`

这两个范文入口只改学位类型，`\thesisoptions` 仍然从 `tjumain.tex` 读取（所以改 `tjumain.tex` 里的 professional / print 选项后，用范文入口编译也会生效）。

在 Overleaf 上把 `tjumain.tex`（或对应范文入口）设为主文档、编译器选 XeLaTeX 即可；Overleaf / latexmk 会根据 `biblatex` 的设置自动调用 Biber。

## 填论文信息

信息都写在 `tjumain.tex` 里。没用到学位的字段留着或者注释掉都行。

```latex
% 公共
\ctitle{论文题目}
\author{作者姓名}
\college{学院全称}
\tutor{导师姓名\quad 职称}

% 硕士 / 博士
\etitle{英文题目}
\subject{一级学科}              % 专业学位填专业类别
\researchdirection{研究方向（领域）}
\enterprisetutor{企业导师\quad 职称}  % 仅专业学位显示，不填则留空
\date{二〇二六年五月}
\clc{TN911}
\udc{004.9}
\schoolcode{10056}
\secretlevel{公开}
\defensedate{2026 年 5 月 20 日}
\committeemember{主席}{张三}{教授}{天津大学}

% 本科
\major{专业名称}
\grade{2026级}
\studentid{3020XXXXXX}
\tjuyear{2026}                 % 页眉：天津大学XXXX届本科生毕业论文
```

旧的 `\professional{}` 还能用，不过它设置的是“研究方向（领域）”，推荐换成更好理解的 `\researchdirection{}`，别和类选项 `professional`（专业学位）弄混了。

## 文件都在哪

- 中英文摘要正文：`chapters/abstract.tex`、`chapters/abstract-en.tex`
- 各章正文：`chapters/chapter01.tex` 到 `chapter05.tex`、`conclusion.tex`，示例里有标题层级、公式、插图、子图、三线表、脚注、引用和伪代码
- 附录：`chapters/appendix.tex`
- 发表论文和参加科研情况说明（硕博）：`chapters/publish.tex`
- 致谢：`chapters/Thanks.tex`
- 参考文献：`ref.bib`，正文里用 `\cite{...}` 引用
- 图片：放在 `images/` 下，已经设置了 `\graphicspath{{images/}}`
- 版式、字体、页眉页脚等：`tjuthesis.cls`

## 伪代码

模板已经加载了 `algorithm` 和 `algpseudocode`，和插图、表格一样直接写就行：

```latex
\begin{algorithm}[htbp]
  \caption{快速排序}
  \label{alg:quicksort}
  \begin{algorithmic}[1]
    \Require 数组 $A$，起止下标 $l$、$r$
    \Ensure 排序后的数组 $A$
    \If{$l < r$}
      \State $p \gets \Call{Partition}{A, l, r}$
      \State \Call{QuickSort}{A, l, p-1}
      \State \Call{QuickSort}{A, p+1, r}
    \EndIf
  \end{algorithmic}
\end{algorithm}
```

算法按章编号（算法1-1），题注和图表一样是五号字居中，上下带横线；放到附录里会自动变成 算法A-1 这种格式。`\Require` 和 `\Ensure` 默认显示为“输入：”“输出：”，想改别的关键字用 `\algrenewcommand` 就行。

## 附录、参考文献和一些细节

- 附录用 `\tjuappendix{标题}`，会自动排成“附录A”“附录B”……（标题样式保留“附 录”之间的空格），目录和页眉也会更新；附录里的图、表、公式、算法和节号会按附录单独编号，比如图A01、表A-1、(A-1)、算法A-1、A.1。
- 硕士、博士用 GB/T 7714-2005，本科用 GB/T 7714-2015，需要 TeX Live 里的 `biblatex-gb7714-2015` 宏包（它同时带 2005 和 2015 样式）。硕士参考文献的会议论文 `[C].` 格式、行距和段间距已按学校样例调过。
- 正文中可以用 `\iftjubachelor` 和 `\iftjuphd` 判断当前是不是本科/博士，比如本科不排“发表论文和参加科研情况说明”就是在 `tjumain.tex` 里这样处理的。
- 硕士、博士的学校统一封面不在电子版里生成，`\maketitle` 生成的是 2026 年 11 月更新版电子题名页（扉页），包含答辩委员会名单表；本科 `\maketitle` 生成的是毕业论文封面。
- 表格里的内容请用五号字（示例里是 `\zihao{5}`）。
- 字体优先用 TrueType 中文字体（SimSun/SimHei/KaiTi 或文鼎/Noto CJK），保证生成的 PDF 带 ToUnicode 映射、中文可复制可检索；都没有才退到 Fandol，一般不用手动配。

还没做的部分也说一下：专业学位的“实践成果总结报告”格式暂未支持，只做了学位论文；附录里的参考文献编号（如 `[A5]`）也还没单独处理。

官方 Word 模板、测试 PDF 和编译中间文件都不会提交到 git，`.gitignore` 里已经排除了。

## 格式检查

本模板由 AI 编写和维护，格式合规靠自动检查保证，不靠肉眼：

1. **规范入仓**：研究生院《天津大学关于博士、硕士学位论文统一格式的规定（2021 年修订，2026 年 11 月更新扉页版）》原文放在 `docs/spec/`，所有格式参数以它为准。
2. **真编译**：每次改动都用 XeLaTeX 真实编译硕士/博士/本科三份范文，编译不过不合并。
3. **自动检查**：感谢 [blood-lang.org](https://blood-lang.org) 提供了检查工具——我们用 Blood 写了格式检查器，对编译出的 PDF 逐项核对官方规范：A4 页面、字体嵌入与 ToUnicode 映射（中文可复制可检索）、结构顺序（封面→扉页→声明→中英摘要→目录→正文→参考文献→附录→发表论文说明→致谢）、扉页字段、页眉页码、学位名一致、关键词个数、参考文献序号与作者名全拼（GB/T 7714-2005）。
4. **对照验证**：检查器同时跑其他公开模板的 PDF 做对照，抓到过学位名不一致（硕士入口配博士扉页）这类真实问题。

检查通过的范文 PDF 在 `preview/` 里，可以直接看效果。
