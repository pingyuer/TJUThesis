%% ---------------------------------------------------------------------------
%% tjuthesis.cls
%% 天津大学学位论文 LaTeX 文档类
%%
%% 依据：
%%   1. 《天津大学关于博士、硕士学位论文统一格式的规定（2021 年修订
%%      2026 年 11 月更新扉页版）》
%%   2. 天津大学本科生毕业设计（论文）撰写规范及 2025 修订版模板
%%
%% 选项：
%%   master      硕士学位论文（默认）
%%   phd         博士学位论文
%%   academic    学术学位（默认）
%%   professional 专业学位
%%   print       打印版：奇偶页内侧/外侧页边距对称（默认电子版左右页边距固定）
%%
%% 编译方式：xelatex -> biber -> xelatex -> xelatex
%% （或直接使用 latexmk -xelatex）
%% ---------------------------------------------------------------------------
\NeedsTeXFormat{LaTeX2e}
\ProvidesClass{tjuthesis}[2026/12/25 v2.0 Tianjin University Thesis Class]

% ---------------------------------------------------------------------------
% 选项处理
% ---------------------------------------------------------------------------
\newif\iftju@phd
\newif\iftju@professional
\newif\iftju@print

\DeclareOption{master}{\tju@phdfalse}
\DeclareOption{phd}{\tju@phdtrue}
\DeclareOption{academic}{\tju@professionalfalse}
\DeclareOption{professional}{\tju@professionaltrue}
\DeclareOption{print}{\tju@printtrue}
\DeclareOption*{\PassOptionsToClass{\CurrentOption}{ctexbook}}
\ProcessOptions\relax

% ---------------------------------------------------------------------------
% 基类与版面
% ---------------------------------------------------------------------------
\PassOptionsToClass{UTF8,a4paper,zihao=-4,fontset=none}{ctexbook}
\PassOptionsToClass{twoside,openright}{ctexbook}
\LoadClass{ctexbook}

\RequirePackage{geometry}
% 始终保留 twoside 模式（保证奇偶页页眉与 openright 生效）
\geometry{
  a4paper,
  top=27.5mm, bottom=25.4mm,
  left=35.7mm, right=27.7mm,
  twoside,
  headheight=5mm, headsep=7.5mm, footskip=7.9mm
}
\iftju@print\else
  % 电子版：左右页边距固定，与 Word 模板一致
  \AtBeginDocument{\setlength{\evensidemargin}{\oddsidemargin}}
\fi

% 正文行距不使用 ctex 的 1.3 倍伸展，严格按固定 20bp 排版
\renewcommand{\baselinestretch}{1}

% ---------------------------------------------------------------------------
% 字体设置
% 仓库自带 AdobeSong/AdobeKai/TimesNewRoman；黑体优先使用系统黑体，
% 否则回退到 TeX Live 自带的 Fandol 字体，保证各个平台均可编译。
% ---------------------------------------------------------------------------
\newcommand{\tju@declaresong}[1]{%
  \setCJKmainfont[AutoFakeBold=2]{#1}%
  \setCJKmonofont[AutoFakeBold=2]{#1}%
  \setCJKfamilyfont{zhsong}[AutoFakeBold=2]{#1}%
}
\IfFontExistsTF{AdobeSong.otf}
  {\tju@declaresong{AdobeSong.otf}}
  {\IfFontExistsTF{SimSun}
    {\tju@declaresong{SimSun}}
    {\tju@declaresong{FandolSong-Regular.otf}}}

\newcommand{\tju@declarehei}[1]{%
  \setCJKsansfont[AutoFakeBold=2]{#1}%
  \setCJKfamilyfont{zhhei}[AutoFakeBold=2]{#1}%
}
\IfFontExistsTF{AdobeHeiti.otf}
  {\tju@declarehei{AdobeHeiti.otf}}
  {\IfFontExistsTF{SimHei}
    {\tju@declarehei{SimHei}}
    {\tju@declarehei{FandolHei-Regular.otf}}}

\newcommand{\tju@declarekai}[1]{%
  \setCJKfamilyfont{zhkai}[AutoFakeBold=2]{#1}%
}
\IfFontExistsTF{AdobeKai.otf}
  {\tju@declarekai{AdobeKai.otf}}
  {\IfFontExistsTF{KaiTi}
    {\tju@declarekai{KaiTi}}
    {\tju@declarekai{FandolKai-Regular.otf}}}

\IfFontExistsTF{TimesNewRoman.otf}
  {\setmainfont{TimesNewRoman.otf}[AutoFakeBold=2]}
  {\IfFontExistsTF{Times New Roman}
    {\setmainfont{Times New Roman}[AutoFakeBold=2]}
    {\setmainfont{TeX Gyre Termes}}}

\providecommand{\songti}{}
\renewcommand{\songti}{\CJKfamily{zhsong}}
\providecommand{\heiti}{}
\renewcommand{\heiti}{\CJKfamily{zhhei}}
\providecommand{\kaishu}{}
\renewcommand{\kaishu}{\CJKfamily{zhkai}}

% 正文：小四号（12bp），固定行距 20bp
\renewcommand{\normalsize}{\@setfontsize\normalsize{12bp}{20bp}}
% 脚注：五号（10.5bp），行距与正文一致
\renewcommand{\footnotesize}{\@setfontsize\footnotesize{10.5bp}{20bp}}

% ---------------------------------------------------------------------------
% 通用宏包
% ---------------------------------------------------------------------------
\RequirePackage{etoolbox}
\RequirePackage{graphicx}
\RequirePackage{booktabs}
\RequirePackage{tabularx}
\RequirePackage{multirow}
\RequirePackage{amsmath}
\RequirePackage{amssymb}
\RequirePackage{bm}
\RequirePackage{subcaption}
\RequirePackage{caption}
\RequirePackage{titletoc}
\RequirePackage{enumitem}
\RequirePackage{fancyhdr}
\RequirePackage{indentfirst}

% 参考文献：硕士/博士依据《规定》使用 GB/T 7714-2005
\RequirePackage[
  backend=biber,
  natbib=true,
  style=gb7714-2005,
  gbnamefmt=quanpin,
  gbmedium=false,
  doi=false
]{biblatex}
\renewcommand*{\bibfont}{\normalfont\zihao{-4}\setlength{\baselineskip}{17bp}}
\setlength{\bibitemsep}{3bp}
% 硕士/博士使用的 GB/T 7714-2005 样例中会议文献为“[C]. 论文集”
\renewbibmacro*{in:}{\printtext{\addperiod\addspace}}

\RequirePackage[hidelinks,bookmarksnumbered=true,unicode]{hyperref}

% ---------------------------------------------------------------------------
% 标题、图表、脚注、目录格式
% ---------------------------------------------------------------------------
\ctexset{
  contentsname = {目\quad 录},
  chapter = {
    format = {\centering\heiti\zihao{-3}\CJKsetecglue{}},
    name = {第,章},
    number = \arabic{chapter},
    aftername = ~,
    beforeskip = 30pt,
    afterskip = 30pt,
    fixskip = true,
    pagestyle = plain
  },
  section = {
    format = {\raggedright\heiti\zihao{4}},
    aftername = ~,
    beforeskip = 20pt,
    afterskip = 20pt
  },
  subsection = {
    format = {\raggedright\heiti\zihao{4}},
    aftername = ~,
    beforeskip = 12pt,
    afterskip = 12pt
  },
  subsubsection = {
    format = {\raggedright\heiti\zihao{-4}},
    aftername = ~,
    beforeskip = 10pt,
    afterskip = 10pt
  }
}
\setcounter{secnumdepth}{3}
\setcounter{tocdepth}{2}

% 图表公式按章编号：图 1-1、表 1-1、式 (1-1)
\renewcommand{\thefigure}{\arabic{chapter}-\arabic{figure}}
\renewcommand{\thetable}{\arabic{chapter}-\arabic{table}}
\renewcommand{\theequation}{\arabic{chapter}-\arabic{equation}}

% 图表题注：五号字，居中对齐，编号与题名之间空一个全角空格
\DeclareCaptionFont{tjuwu}{\zihao{5}}
\captionsetup{
  font=tjuwu,
  labelsep=quad,
  justification=centering,
  singlelinecheck=false
}
\captionsetup[figure]{position=below}
\captionsetup[table]{position=above}

% 脚注分章连续编号
\counterwithin*{footnote}{chapter}

% 目录：正文样式，逐级缩进 2 字符，点线前导
\titlecontents{chapter}[0em]
  {\zihao{-4}}
  {\CJKsetecglue{}\thecontentslabel~}{}
  {\hspace{0.5em}\titlerule*[5bp]{.}\contentspage}
\titlecontents{section}[2em]
  {\zihao{-4}}
  {\CJKsetecglue{}\thecontentslabel~}{}
  {\hspace{0.5em}\titlerule*[5bp]{.}\contentspage}
\titlecontents{subsection}[4em]
  {\zihao{-4}}
  {\CJKsetecglue{}\thecontentslabel~}{}
  {\hspace{0.5em}\titlerule*[5bp]{.}\contentspage}

% ---------------------------------------------------------------------------
% 页眉页脚
% ---------------------------------------------------------------------------
\newcommand{\tju@evenheader}{%
  \iftju@phd 天津大学博士学位论文\else 天津大学硕士学位论文\fi
}

\newcommand{\tju@mainpagestyle}{%
  \fancyhf{}%
  \fancyhead[CO]{\songti\zihao{5}\CJKsetecglue{}\nouppercase{\leftmark}}%
  \fancyhead[CE]{\songti\zihao{5}\tju@evenheader}%
  \fancyfoot[C]{\songti\zihao{-5}\thepage}%
  \renewcommand{\headrulewidth}{0.5bp}%
  \renewcommand{\footrulewidth}{0pt}%
}

\fancypagestyle{tjumain}{\tju@mainpagestyle}
\fancypagestyle{plain}{\tju@mainpagestyle}

\fancypagestyle{tjufront}{%
  \fancyhf{}%
  \fancyfoot[C]{\songti\zihao{-5}\thepage}%
  \renewcommand{\headrulewidth}{0pt}%
  \renewcommand{\footrulewidth}{0pt}%
}

% 双面模式下空白页不显示页眉、页脚与页码
\renewcommand{\cleardoublepage}{%
  \clearpage
  \if@twoside
    \ifodd\c@page\else
      \hbox{}\thispagestyle{empty}\newpage
      \if@twocolumn\hbox{}\newpage\fi
    \fi
  \fi
}

% 前置部分：大写罗马数字页码；正文：阿拉伯数字页码
\renewcommand{\frontmatter}{%
  \cleardoublepage
  % 前置部分（摘要、目录）按顺序另页排版，不强制左右页
  \@openrightfalse
  \@mainmatterfalse
  \pagenumbering{Roman}%
  \pagestyle{tjufront}%
  \ctexset{chapter={pagestyle=tjufront}}%
}
\renewcommand{\mainmatter}{%
  \cleardoublepage
  % 正文每一章从奇数页（右页）开始
  \@openrighttrue
  \@mainmattertrue
  \pagenumbering{arabic}%
  \pagestyle{tjumain}%
  \ctexset{chapter={pagestyle=plain}}%
}

% ---------------------------------------------------------------------------
% 论文元数据
% ---------------------------------------------------------------------------
\newcommand{\tju@ctitle}{}
\newcommand{\tju@etitle}{}
\newcommand{\tju@author}{}
\newcommand{\tju@tutor}{}
\newcommand{\tju@subject}{}
\newcommand{\tju@researchfield}{}
\newcommand{\tju@college}{}
\newcommand{\tju@date}{}
\newcommand{\tju@clc}{}
\newcommand{\tju@udc}{}
\newcommand{\tju@schoolcode}{}
\newcommand{\tju@secret}{}
\newcommand{\tju@cnkeywords}{}
\newcommand{\tju@enkeywords}{}
\newcommand{\tju@professionaltutor}{}

\newcommand{\ctitle}[1]{\gdef\tju@ctitle{#1}}
\newcommand{\etitle}[1]{\gdef\tju@etitle{#1}}
\renewcommand{\author}[1]{\gdef\tju@author{#1}}
\newcommand{\tutor}[1]{\gdef\tju@tutor{#1}}
\newcommand{\subject}[1]{\gdef\tju@subject{#1}}
\newcommand{\professional}[1]{\gdef\tju@researchfield{#1}}
\newcommand{\college}[1]{\gdef\tju@college{#1}}
\renewcommand{\date}[1]{\gdef\tju@date{#1}}
\newcommand{\clc}[1]{\gdef\tju@clc{#1}}
\newcommand{\udc}[1]{\gdef\tju@udc{#1}}
\newcommand{\schoolcode}[1]{\gdef\tju@schoolcode{#1}}
\newcommand{\secretlevel}[1]{\gdef\tju@secret{#1}}

% 答辩委员会名单
\newcommand{\tju@defensedate}{\quad 年\quad 月\quad 日}
\newcommand{\tju@committeerows}{}
\newcommand{\defensedate}[1]{\gdef\tju@defensedate{#1}}
\newcommand{\committeemember}[4]{%
  \g@addto@macro\tju@committeerows{#1 & #2 & #3 & #4 \\ \hline}%
}

\newcommand{\tjudeclare}{\underline{\textbf{\kaishu 天津大学}}}

% ---------------------------------------------------------------------------
% 封面/扉页
% ---------------------------------------------------------------------------
\newlength{\tju@labelwidth}
\newcommand{\tju@field}[2]{%
  \settowidth{\tju@labelwidth}{#1}%
  #1\underline{\makebox[\dimexpr 12.5cm-\tju@labelwidth\relax][c]{#2}}%
}

\iftju@professional
  \newcommand{\tju@fieldone}{专业类别：}
  \newcommand{\tju@degreetype}{专业学位}
\else
  \newcommand{\tju@fieldone}{一级学科：}
  \newcommand{\tju@degreetype}{学术学位}
\fi
\iftju@phd
  \newcommand{\tju@degreename}{博士}
\else
  \newcommand{\tju@degreename}{硕士}
\fi

\newcommand{\tju@titlefont}{\songti\bfseries}

\renewcommand{\maketitle}{%
  \begin{titlepage}
    \thispagestyle{empty}%
    \centering
    \setlength{\parindent}{0pt}%
    {\zihao{4}%
      \renewcommand{\arraystretch}{1.15}%
      \begin{tabular}{@{}p{0.55\textwidth}@{}p{0.45\textwidth}@{}}
        中图分类号\underline{\makebox[5em][c]{\tju@clc}} &
        学校代码\underline{\makebox[5em][c]{\tju@schoolcode}} \\[2pt]
        UDC 分类号\underline{\makebox[5em][c]{\tju@udc}} &
        密\quad 级\underline{\makebox[5em][c]{\tju@secret}}
      \end{tabular}\par}
    \vspace{0.4cm}
    {\tju@titlefont\zihao{-1} 天津大学\tju@degreename 学位论文\par}
    \vspace{0.25cm}
    {\songti\zihao{-2} （\tju@degreetype）\par}
    \vspace{0.8cm}
    {\songti\bfseries\zihao{2}%
      \parbox{0.9\textwidth}{\centering \tju@ctitle}\par}
    \ifdefempty{\tju@etitle}{}{%
      \vspace{0.5cm}
      {\bfseries\zihao{2}%
        \parbox{0.9\textwidth}{\centering \tju@etitle}\par}%
    }
    \vfill
    {\bfseries\zihao{-4}%
      \renewcommand{\arraystretch}{1.7}%
      \setlength{\parindent}{0pt}%
      \makebox[\textwidth][l]{%
        \hspace*{5em}%
        \begin{tabular}{@{}l@{}}
          \tju@field{\tju@fieldone}{\tju@subject} \\
          \tju@field{研究方向（领域）：}{\tju@researchfield} \\
          \tju@field{作者姓名：}{\tju@author} \\
          \tju@field{导师姓名、职称：}{\tju@tutor} \\
          \iftju@professional
            \tju@field{企业导师姓名、职称：}{\tju@professionaltutor} \\
          \fi
        \end{tabular}}\par}
    \vspace{0.4cm}
    {\zihao{-4}%
      \renewcommand{\arraystretch}{1.25}%
      \begin{tabularx}{\textwidth}{|*{4}{>{\centering\arraybackslash}X}|}
        \hline
        \textbf{答辩日期} & \multicolumn{3}{c|}{\tju@defensedate} \\ \hline
        \textbf{答辩委员会} & \textbf{姓名} & \textbf{职称} & \textbf{工作单位} \\ \hline
        \tju@committeerows
      \end{tabularx}\par}
    \vfill
    {\zihao{-4}\tju@college\par}
    {\zihao{-4}\tju@date\par}
  \end{titlepage}
}

% 专业学位企业导师字段
\newcommand{\enterprisetutor}[1]{\gdef\tju@professionaltutor{#1}}

% ---------------------------------------------------------------------------
% 独创性声明与授权书
% ---------------------------------------------------------------------------
\newcommand{\makedeclaration}{%
  \cleardoublepage
  \thispagestyle{empty}%
  \begingroup
    \setlength{\parindent}{2em}%
    \vspace*{1cm}
    \begin{center}
      {\songti\bfseries\zihao{-2} 独创性声明}
    \end{center}
    \vspace{0.5cm}
    本人声明所呈交的学位论文是本人在导师指导下进行的研究工作和取得的研究成果，除了文中特别加以标注和致谢之处外，论文中不包含其他人已经发表或撰写过的研究成果，也不包含为获得\tjudeclare 或其他教育机构的学位或证书而使用过的材料。与我一同工作的同志对本研究所做的任何贡献均已在文中作了明确的说明并表示了谢意。

    \vspace{1.5cm}
    \noindent 学位论文作者签名：\makebox[4cm][s]{}\qquad
    签字日期：\makebox[1.5cm][s]{}年\makebox[1cm][s]{}月\makebox[1cm][s]{}日

    \vspace{2.5cm}
    \begin{center}
      {\songti\bfseries\zihao{-2} 学位论文版权使用授权书}
    \end{center}
    \vspace{0.8cm}
    本学位论文作者完全了解\tjudeclare 有关保留、使用学位论文的规定，特授权\tjudeclare 可以将学位论文的全部或部分内容编入有关数据库进行检索，并采用影印、缩印或扫描等复制手段保存、汇编以供查阅和借阅。同意学校向国家有关部门或机构送交论文的复印件和电子版。

    \hspace{2em}（保密的学位论文在解密后适用本授权说明）

    \vspace{2cm}
    \noindent 学位论文作者签名：\makebox[4cm][s]{}\qquad
    导师签名：\makebox[4cm][s]{}

    \vspace{0.8cm}
    \noindent 签字日期：\makebox[1.5cm][s]{}年\makebox[1cm][s]{}月\makebox[1cm][s]{}日\qquad
    签字日期：\makebox[1.5cm][s]{}年\makebox[1cm][s]{}月\makebox[1cm][s]{}日
    \par
  \endgroup
  \clearpage
}

% ---------------------------------------------------------------------------
% 中英文摘要
% ---------------------------------------------------------------------------
\newenvironment{cnabstract}[1]{%
  \gdef\tju@cnkeywords{#1}%
  \chapter*{\songti\zihao{2}\bfseries 摘\quad 要}%
  \phantomsection\addcontentsline{toc}{chapter}{摘\quad 要}%
  \markboth{摘\quad 要}{摘\quad 要}%
}{%
  \par\vspace{\baselineskip}%
  \noindent{\songti\zihao{4}\bfseries 关键词：}\tju@cnkeywords\par
}

\newenvironment{enabstract}[1]{%
  \gdef\tju@enkeywords{#1}%
  \chapter*{\normalfont\zihao{2}\bfseries ABSTRACT}%
  \phantomsection\addcontentsline{toc}{chapter}{ABSTRACT}%
  \markboth{ABSTRACT}{ABSTRACT}%
}{%
  \par\vspace{\baselineskip}%
  \noindent{\zihao{4}\bfseries KEY WORDS: }\tju@enkeywords\par
}

% ---------------------------------------------------------------------------
% 不编号章（参考文献、致谢等）：同时加入目录并更新页眉
% ---------------------------------------------------------------------------
\newcommand{\tjuunnumberedchapter}[1]{%
  \chapter*{#1}%
  \phantomsection\addcontentsline{toc}{chapter}{#1}%
  \markboth{#1}{#1}%
}

% ---------------------------------------------------------------------------
% 文档开始时的段落设置
% ---------------------------------------------------------------------------
\AtBeginDocument{%
  \linespread{1}\selectfont
  \normalsize
  \setlength{\parindent}{2em}%
  \setlength{\parskip}{0pt}%
  \setlength{\emergencystretch}{2em}%
  \setlength{\abovedisplayskip}{6pt plus 2pt minus 2pt}%
  \setlength{\belowdisplayskip}{6pt plus 2pt minus 2pt}%
  \setlength{\abovedisplayshortskip}{3pt plus 1pt}%
  \setlength{\belowdisplayshortskip}{3pt plus 1pt}%
}

\endinput
