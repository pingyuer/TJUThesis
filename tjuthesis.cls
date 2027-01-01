%% ---------------------------------------------------------------------------
%% tjuthesis.cls
%% 天津大学学位论文 LaTeX 文档类
%% coding-by-ai / 非官方模板，不作为官方文件使用；正式提交请以学校官方规定为准。
%%
%% 依据：
%%   1. 《天津大学关于博士、硕士学位论文统一格式的规定（2021 年修订
%%      2026 年 11 月更新扉页版）》
%%   2. 天津大学本科生毕业设计（论文）撰写规范及 2025 修订版模板
%%
%% 选项：
%%   master      硕士学位论文（默认）
%%   phd         博士学位论文
%%   bachelor    本科毕业论文
%%   academic    学术学位（默认，仅硕博）
%%   professional 专业学位（仅硕博）
%%   print       打印版：奇偶页内侧/外侧页边距对称（默认电子版左右页边距固定，仅硕博）
%%
%% 编译方式：xelatex -> biber -> xelatex -> xelatex
%% （或直接使用 latexmk -xelatex）
%% ---------------------------------------------------------------------------
\NeedsTeXFormat{LaTeX2e}
\ProvidesClass{tjuthesis}[2026/12/25 v2.1 Tianjin University Thesis Class]

% ---------------------------------------------------------------------------
% 选项处理
% ---------------------------------------------------------------------------
\newif\iftju@bachelor
\newif\iftju@phd
\newif\iftju@professional
\newif\iftju@print

\DeclareOption{master}{\tju@bachelorfalse\tju@phdfalse}
\DeclareOption{phd}{\tju@bachelorfalse\tju@phdtrue}
\DeclareOption{bachelor}{\tju@bachelortrue\tju@phdfalse}
\DeclareOption{academic}{\tju@professionalfalse}
\DeclareOption{professional}{\tju@professionaltrue}
\DeclareOption{print}{\tju@printtrue}
\DeclareOption*{%
  \ClassError{tjuthesis}{Unknown option `\CurrentOption'}{%
    Supported options: master, phd, bachelor, academic, professional, print.}%
}
\ProcessOptions\relax

\iftju@bachelor
  \iftju@professional
    \ClassWarningNoLine{tjuthesis}{Option 'professional' is ignored for bachelor}%
    \tju@professionalfalse
  \fi
  \iftju@print
    \ClassWarningNoLine{tjuthesis}{Option 'print' is ignored for bachelor}%
    \tju@printfalse
  \fi
\fi

% 对外公开的学位类型判断：可在正文中使用 \iftjubachelor、\iftjuphd
\newif\iftjubachelor
\iftju@bachelor \tjubachelortrue \fi
\newif\iftjuphd
\iftju@phd \tjuphdtrue \fi

% ---------------------------------------------------------------------------
% 基类与版面
% ---------------------------------------------------------------------------
\PassOptionsToClass{UTF8,a4paper,zihao=-4,fontset=none}{ctexbook}
\iftju@bachelor
  \PassOptionsToClass{oneside,openany}{ctexbook}
\else
  \PassOptionsToClass{twoside,openright}{ctexbook}
\fi
\LoadClass{ctexbook}

\RequirePackage{geometry}
\iftju@bachelor
  % 本科论文：单面排版，页边距与 Word 模板一致
  \geometry{
    a4paper,
    top=27.5mm, bottom=25.4mm,
    left=35.7mm, right=27.7mm,
    headheight=5mm, headsep=7.5mm, footskip=7.9mm
  }
\else
  % 硕博论文：保留 twoside 模式（保证奇偶页页眉与 openright 生效）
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
\fi

% 正文行距不使用 ctex 的 1.3 倍伸展，严格按固定 20bp 排版
\renewcommand{\baselinestretch}{1}

% ---------------------------------------------------------------------------
% 字体设置
% 仓库自带 AdobeSong/AdobeKai/TimesNewRoman；黑体优先使用系统黑体，
% 否则回退到 TeX Live 自带的 Fandol 字体，保证各个平台均可编译。
% 注意：回退链按 TrueType 轮廓优先排序。xdvipdfmx 只为 TrueType 轮廓
% 字体生成 ToUnicode CMap；CFF 轮廓的 Adobe/Fandol 中文字体生成的 PDF
% 无 ToUnicode，中文不可复制/检索（图书馆存档全文检索受影响）。
% 故宋体优先 SimSun / 文鼎 gbsn00lp.ttf，楷体优先 KaiTi / gkai00mp.ttf，
% 黑体优先 SimHei / NotoSansCJK ttc，CFF 字体只作最后回退。
% ---------------------------------------------------------------------------
\newcommand{\tju@declaresong}[1]{%
  \setCJKmainfont[AutoFakeBold=2]{#1}%
  \setCJKmonofont[AutoFakeBold=2]{#1}%
  \setCJKfamilyfont{zhsong}[AutoFakeBold=2]{#1}%
}
\IfFontExistsTF{SimSun}
  {\tju@declaresong{SimSun}}
  {\IfFontExistsTF{gbsn00lp.ttf}
    {\tju@declaresong{gbsn00lp.ttf}}
    {\IfFontExistsTF{AdobeSong.otf}
      {\tju@declaresong{AdobeSong.otf}}
      {\tju@declaresong{FandolSong-Regular.otf}}}}

\newcommand{\tju@declarehei}[1]{%
  \setCJKsansfont[AutoFakeBold=2]{#1}%
  \setCJKfamilyfont{zhhei}[AutoFakeBold=2]{#1}%
}
\IfFontExistsTF{SimHei}
  {\tju@declarehei{SimHei}}
  {\IfFontExistsTF{NotoSansCJK-Regular.ttc}
    {\tju@declarehei{NotoSansCJK-Regular.ttc}}
    {\IfFontExistsTF{AdobeHeiti.otf}
      {\tju@declarehei{AdobeHeiti.otf}}
      {\tju@declarehei{FandolHei-Regular.otf}}}}

\newcommand{\tju@declarekai}[1]{%
  \setCJKfamilyfont{zhkai}[AutoFakeBold=2]{#1}%
}
\IfFontExistsTF{KaiTi}
  {\tju@declarekai{KaiTi}}
  {\IfFontExistsTF{gkai00mp.ttf}
    {\tju@declarekai{gkai00mp.ttf}}
    {\IfFontExistsTF{AdobeKai.otf}
      {\tju@declarekai{AdobeKai.otf}}
      {\tju@declarekai{FandolKai-Regular.otf}}}}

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
\RequirePackage{algorithm}
\RequirePackage{algpseudocode}
\RequirePackage{titletoc}
\RequirePackage{enumitem}
\RequirePackage{fancyhdr}
\RequirePackage{indentfirst}

% 参考文献：硕士/博士依据《规定》使用 GB/T 7714-2005；
% 本科依据本科撰写规范使用 GB/T 7714-2015。
\iftju@bachelor
  \RequirePackage[
    backend=biber,
    natbib=true,
    style=gb7714-2015,
    gbnamefmt=quanpin
  ]{biblatex}
\else
  \RequirePackage[
    backend=biber,
    natbib=true,
    style=gb7714-2005,
    gbnamefmt=quanpin,
    gbmedium=false,
    doi=false
  ]{biblatex}
\fi
\iftju@bachelor
  % 本科参考文献样式与正文相同：小四号，固定行距 20bp
  \renewcommand*{\bibfont}{\normalfont\zihao{-4}\setlength{\baselineskip}{20bp}}
  \setlength{\bibitemsep}{0pt}
\else
  % 硕博参考文献：固定行距 17bp，段前 3bp
  \renewcommand*{\bibfont}{\normalfont\zihao{-4}\setlength{\baselineskip}{17bp}}
  \setlength{\bibitemsep}{3bp}
\fi
\iftju@bachelor\else
  % 硕士/博士使用的 GB/T 7714-2005 样例中会议文献为“[C]. 论文集”
  \renewbibmacro*{in:}{\printtext{\addperiod\addspace}}
\fi

\RequirePackage[
  hidelinks,
  bookmarksnumbered=true,
  unicode,
  pdfcreator={TJUThesis (coding-by-ai, unofficial)},
  pdfsubject={Unofficial Tianjin University thesis template; not for official use}
]{hyperref}

% ---------------------------------------------------------------------------
% 标题、图表、脚注、目录格式
% ---------------------------------------------------------------------------
\iftju@bachelor
  \newcommand{\tju@tocsep}{\quad}
  \ctexset{
    contentsname = {目\quad 录},
    chapter = {
      format = {\centering\heiti\zihao{-3}\CJKsetecglue{}},
      name = {第,章},
      number = \chinese{chapter},
      aftername = \quad,
      beforeskip = 30pt,
      afterskip = 30pt,
      fixskip = true,
      pagestyle = plain
    },
    section = {
      format = {\raggedright\heiti\zihao{4}},
      aftername = \quad,
      beforeskip = 18pt,
      afterskip = 18pt
    },
    subsection = {
      format = {\raggedright\heiti\zihao{4}},
      aftername = \quad,
      beforeskip = 12pt,
      afterskip = 12pt
    },
    subsubsection = {
      format = {\raggedright\heiti\zihao{-4}},
      aftername = \quad,
      beforeskip = 10pt,
      afterskip = 10pt
    }
  }
\else
  \newcommand{\tju@tocsep}{~}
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
\fi
\setcounter{secnumdepth}{3}
\setcounter{tocdepth}{2}

% 图表公式按章编号：图 1-1、表 1-1、式 (1-1)
\renewcommand{\thefigure}{\arabic{chapter}-\arabic{figure}}
\renewcommand{\thetable}{\arabic{chapter}-\arabic{table}}
\renewcommand{\theequation}{\arabic{chapter}-\arabic{equation}}
\renewcommand{\thesection}{\arabic{chapter}.\arabic{section}}
\renewcommand{\thesubsection}{\thesection.\arabic{subsection}}
\renewcommand{\thesubsubsection}{\thesubsection.\arabic{subsubsection}}

% 图表题注：五号字，居中对齐，编号与题名之间空一个全角空格；
% 标签“图1-1”“表1-1”内不插入中西文间距
\DeclareCaptionLabelFormat{tjulabel}{{\CJKsetecglue{}#1#2}}
\DeclareCaptionFont{tjuwu}{\zihao{5}}
\captionsetup{
  font=tjuwu,
  labelformat=tjulabel,
  labelsep=quad,
  justification=centering,
  singlelinecheck=false
}
\captionsetup[figure]{position=below}
\captionsetup[table]{position=above}

% 伪代码：algorithm + algpseudocode，按章编号，题注样式与图表一致
\floatname{algorithm}{算法}
\counterwithin*{algorithm}{chapter}
\renewcommand{\thealgorithm}{\arabic{chapter}-\arabic{algorithm}}
\captionsetup[algorithm]{
  font=tjuwu,
  labelformat=tjulabel,
  labelsep=quad,
  justification=centering,
  singlelinecheck=false,
  position=above
}
% 伪代码输入/输出关键字默认使用中文；其余关键字可按需用 \algrenewcommand 修改
\algrenewcommand\algorithmicrequire{\textbf{输入：}}
\algrenewcommand\algorithmicensure{\textbf{输出：}}

% 硕士/博士脚注分章连续编号；本科脚注连续编号
\iftju@bachelor\else
  \counterwithin*{footnote}{chapter}
\fi

% 目录：正文样式，固定行距 20bp，逐级缩进 2 字符，点线前导
\titlecontents{chapter}[0em]
  {\zihao{-4}\setlength{\baselineskip}{20bp}}
  {\CJKsetecglue{}\thecontentslabel\tju@tocsep}{}
  {\hspace{0.5em}\titlerule*[5bp]{.}\contentspage}
\titlecontents{section}[2em]
  {\zihao{-4}\setlength{\baselineskip}{20bp}}
  {\CJKsetecglue{}\thecontentslabel\tju@tocsep}{}
  {\hspace{0.5em}\titlerule*[5bp]{.}\contentspage}
\titlecontents{subsection}[4em]
  {\zihao{-4}\setlength{\baselineskip}{20bp}}
  {\CJKsetecglue{}\thecontentslabel\tju@tocsep}{}
  {\hspace{0.5em}\titlerule*[5bp]{.}\contentspage}

% ---------------------------------------------------------------------------
% 页眉页脚
% ---------------------------------------------------------------------------
\newcommand{\tju@year}{XX}
\newcommand{\tjuyear}[1]{\gdef\tju@year{#1}}

\iftju@bachelor
  \newcommand{\tju@mainpagestyle}{%
    \fancyhf{}%
    \fancyhead[C]{\songti\zihao{5}天津大学\tju@year 届本科生毕业论文}%
    \fancyfoot[C]{\songti\zihao{-5}\thepage}%
    \renewcommand{\headrulewidth}{0.75bp}%
    \renewcommand{\footrulewidth}{0pt}%
  }
\else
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
\fi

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
  \iftju@bachelor
    \clearpage
    \@openrightfalse
  \else
    \cleardoublepage
    % 前置部分（摘要、目录）按顺序另页排版，不强制左右页
    \@openrightfalse
  \fi
  \@mainmatterfalse
  \pagenumbering{Roman}%
  \pagestyle{tjufront}%
  \ctexset{chapter={pagestyle=tjufront}}%
}
\renewcommand{\mainmatter}{%
  \iftju@bachelor
    \clearpage
    \@openrightfalse
  \else
    \cleardoublepage
    % 正文每一章从奇数页（右页）开始
    \@openrighttrue
  \fi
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
\newcommand{\tju@studentid}{}
\newcommand{\tju@grade}{}
\newcommand{\tju@major}{}

\newcommand{\ctitle}[1]{\gdef\tju@ctitle{#1}}
\newcommand{\etitle}[1]{\gdef\tju@etitle{#1}}
\renewcommand{\author}[1]{\gdef\tju@author{#1}}
\newcommand{\tutor}[1]{\gdef\tju@tutor{#1}}
\newcommand{\subject}[1]{\gdef\tju@subject{#1}}
% \professional 为旧命令名，\researchdirection 为推荐写法：设置“研究方向（领域）”
\newcommand{\researchdirection}[1]{\gdef\tju@researchfield{#1}}
\newcommand{\professional}[1]{\gdef\tju@researchfield{#1}}
\newcommand{\college}[1]{\gdef\tju@college{#1}}
\renewcommand{\date}[1]{\gdef\tju@date{#1}}
\newcommand{\clc}[1]{\gdef\tju@clc{#1}}
\newcommand{\udc}[1]{\gdef\tju@udc{#1}}
\newcommand{\schoolcode}[1]{\gdef\tju@schoolcode{#1}}
\newcommand{\secretlevel}[1]{\gdef\tju@secret{#1}}
\newcommand{\studentid}[1]{\gdef\tju@studentid{#1}}
\newcommand{\grade}[1]{\gdef\tju@grade{#1}}
\newcommand{\major}[1]{\gdef\tju@major{#1}}

% 答辩委员会名单
\newcommand{\tju@defensedate}{\quad 年\quad 月\quad 日}
\newcommand{\tju@committeerows}{}
\newcommand{\defensedate}[1]{\gdef\tju@defensedate{#1}}
\newcommand{\committeemember}[4]{%
  \g@addto@macro\tju@committeerows{\textbf{#1} & #2 & #3 & #4 \\ \hline}%
}

\newcommand{\tjudeclare}{\underline{\textbf{\kaishu\zihao{4} 天津大学}}}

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

\newcommand{\tju@maketitle}{%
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

% 本科毕业论文封面
\newcommand{\tju@makecover}{%
  \begin{titlepage}
    \thispagestyle{empty}%
    \centering
    \setlength{\parindent}{0pt}%
    \IfFileExists{images/tjuname.eps}
      {\includegraphics[width=7.12cm]{images/tjuname.eps}}
      {\IfFileExists{images/tjuname.pdf}
        {\includegraphics[width=7.12cm]{images/tjuname.pdf}}
        {\vbox{\hbox{\kaishu\bfseries\zihao{1} 天津大学}\vspace{0.2cm}}}}
    \par\vspace{24pt}
    {\heiti\bfseries\zihao{2} 本科生毕业论文\par}
    \vfill
    \includegraphics[width=5.4cm]{images/logo.jpg}\par
    \vspace{18pt}
    {\heiti\bfseries\zihao{3} 题目：\tju@ctitle\par}
    \vspace{0.8cm}
    {\songti\bfseries\zihao{3}%
      \renewcommand{\arraystretch}{1.6}%
      \begin{tabular}{@{}r@{\quad}l@{}}
        学\qquad 院 & \underline{\makebox[8cm][c]{\tju@college}} \\
        专\qquad 业 & \underline{\makebox[8cm][c]{\tju@major}} \\
        年\qquad 级 & \underline{\makebox[8cm][c]{\tju@grade}} \\
        姓\qquad 名 & \underline{\makebox[8cm][c]{\tju@author}} \\
        学\qquad 号 & \underline{\makebox[8cm][c]{\tju@studentid}} \\
        指导教师 & \underline{\makebox[8cm][c]{\tju@tutor}} \\
      \end{tabular}\par}
    \vspace{0.6cm}
  \end{titlepage}
}

\renewcommand{\maketitle}{\iftju@bachelor \tju@makecover \else \tju@maketitle \fi}

% ---------------------------------------------------------------------------
% 独创性声明与授权书
% ---------------------------------------------------------------------------
\newcommand{\tju@makedeclaration}{%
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
    \noindent 学位论文作者签名：\makebox[3cm][s]{}\qquad
    签字日期：\makebox[1.5cm][s]{}年\makebox[1cm][s]{}月\makebox[1cm][s]{}日

    \vspace{2.5cm}
    \begin{center}
      {\songti\bfseries\zihao{-2} 学位论文版权使用授权书}
    \end{center}
    \vspace{0.8cm}
    本学位论文作者完全了解\tjudeclare 有关保留、使用学位论文的规定，特授权\tjudeclare 可以将学位论文的全部或部分内容编入有关数据库进行检索，并采用影印、缩印或扫描等复制手段保存、汇编以供查阅和借阅。同意学校向国家有关部门或机构送交论文的复印件和电子版。

    \hspace{2em}（保密的学位论文在解密后适用本授权说明）

    \vspace{2cm}
    \noindent 学位论文作者签名：\makebox[3cm][s]{}\qquad
    导师签名：\makebox[3cm][s]{}

    \vspace{0.8cm}
    \noindent 签字日期：\makebox[1.5cm][s]{}年\makebox[1cm][s]{}月\makebox[1cm][s]{}日\qquad
    签字日期：\makebox[1.5cm][s]{}年\makebox[1cm][s]{}月\makebox[1cm][s]{}日
    \par
  \endgroup
  \clearpage
}

% 本科毕业论文独创性声明
\newcommand{\tju@bachelordeclaration}{%
  \clearpage
  \thispagestyle{empty}%
  \begingroup
    \zihao{3}%
    \setlength{\baselineskip}{28bp}%
    \setlength{\parindent}{2em}%
    \vspace*{0.6cm}
    \begin{center}
      {\songti\bfseries\zihao{2} 独创性声明}
    \end{center}
    \vspace{0.6cm}
    本人声明：所呈交的毕业设计（论文），是本人在指导教师指导下，进行研究工作所取得的成果。除文中已经注明引用的内容外，本毕业设计（论文）中不包含任何他人已经发表或撰写过的研究成果。对本毕业设计（论文）所涉及的研究工作做出贡献的其他个人和集体，均已在论文中作了明确的说明。本毕业设计（论文）原创性声明的法律责任由本人承担。

    \vspace{1.5cm}
    \begin{center}
      论文作者签名：\makebox[4cm][s]{}\\[0.4cm]
      年\qquad 月\qquad 日
    \end{center}
    \vspace{1.5cm}
    本人声明：本毕业设计（论文）是本人指导学生完成的研究成果，已经审阅过论文的全部内容。

    \vspace{1.5cm}
    \begin{center}
      论文指导教师签名：\makebox[4cm][s]{}\\[0.4cm]
      年\qquad 月\qquad 日
    \end{center}
    \par
  \endgroup
  \clearpage
}

\newcommand{\makedeclaration}{%
  \iftju@bachelor \tju@bachelordeclaration \else \tju@makedeclaration \fi
}

% ---------------------------------------------------------------------------
% 中英文摘要
% ---------------------------------------------------------------------------
\newenvironment{cnabstract}[1]{%
  \gdef\tju@cnkeywords{#1}%
  \begingroup
    \ctexset{chapter={beforeskip=0pt, afterskip=18pt}}%
    \chapter*{\songti\zihao{2}\bfseries 摘\quad 要}%
  \endgroup
  \markboth{摘\quad 要}{摘\quad 要}%
}{%
  \par\vspace{\baselineskip}%
  \noindent{\songti\zihao{4}\bfseries 关键词：}\tju@cnkeywords\par
}

\newenvironment{enabstract}[1]{%
  \gdef\tju@enkeywords{#1}%
  \begingroup
    \ctexset{chapter={beforeskip=0pt, afterskip=18pt}}%
    \chapter*{\normalfont\zihao{2}\bfseries ABSTRACT}%
  \endgroup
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
% 附录：按 A、B、C……编号，附录内的图/表/式/算法单独编号
% 用法：
%   \tjuappendix{附录标题}
% 图编号形如 图A01，表编号形如 表A-1，公式编号形如 (A-1)
% ---------------------------------------------------------------------------
\newcounter{tjuappendix}
\renewcommand{\thetjuappendix}{\Alph{tjuappendix}}
\newcommand{\tju@appendixletter}{}
\newcommand{\tjuappendix}[1]{%
  \stepcounter{tjuappendix}%
  \xdef\tju@appendixletter{\thetjuappendix}%
  \setcounter{section}{0}%
  \setcounter{subsection}{0}%
  \setcounter{figure}{0}%
  \setcounter{table}{0}%
  \setcounter{equation}{0}%
  \setcounter{algorithm}{0}%
  \iftju@bachelor\else\setcounter{footnote}{0}\fi
  \renewcommand{\thesection}{\tju@appendixletter.\arabic{section}}%
  \renewcommand{\thesubsection}{\thesection.\arabic{subsection}}%
  \renewcommand{\thesubsubsection}{\thesubsection.\arabic{subsubsection}}%
  \renewcommand{\thefigure}{\tju@appendixletter\ifnum\value{figure}<10 0\fi\arabic{figure}}%
  \renewcommand{\thetable}{\tju@appendixletter-\arabic{table}}%
  \renewcommand{\theequation}{\tju@appendixletter-\arabic{equation}}%
  \renewcommand{\thealgorithm}{\tju@appendixletter-\arabic{algorithm}}%
  % hyperref 锚点也要按附录重新编号，否则目录/书签会跳回正文最后一章
  \renewcommand{\theHsection}{\tju@appendixletter.\arabic{section}}%
  \renewcommand{\theHsubsection}{\theHsection.\arabic{subsection}}%
  \renewcommand{\theHsubsubsection}{\theHsubsection.\arabic{subsubsection}}%
  \renewcommand{\theHfigure}{\tju@appendixletter.\arabic{figure}}%
  \renewcommand{\theHtable}{\tju@appendixletter.\arabic{table}}%
  \renewcommand{\theHequation}{\tju@appendixletter.\arabic{equation}}%
  \renewcommand{\theHalgorithm}{\tju@appendixletter.\arabic{algorithm}}%
  \tjuunnumberedchapter{\texorpdfstring{附\quad 录\tju@appendixletter\quad #1}{附录\tju@appendixletter\ #1}}%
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
