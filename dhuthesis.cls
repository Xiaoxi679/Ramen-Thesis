%% ---------------------------------------------------------------------------
%% dhuthesis.cls —— 东华大学本科毕业论文（设计）LaTeX 模板
%%
%% 依据《毕业论文（设计）通用模板（2025版）》（refer/ 目录下官方 docx 实测参数）
%% 实现。编译引擎：XeLaTeX。
%% ---------------------------------------------------------------------------
\NeedsTeXFormat{LaTeX2e}
\ProvidesClass{dhuthesis}%
  [2025/11/20 v1.0.0 Donghua University undergraduate thesis (DHU 2025 template)]

%% 未知选项全部透传给 ctexbook（如 fontset=fandol / fontset=mac）
\DeclareOption*{\PassOptionsToClass{\CurrentOption}{ctexbook}}
\ProcessOptions\relax
\LoadClass[a4paper, oneside, openany, zihao=-4]{ctexbook}

%% ============ 页面：A4，上下 2.54cm，左右 3.17cm ============
%% 页眉校徽 77.3pt × 24.5pt，fancyhdr 要求的最低高度为 29.2pt
\RequirePackage{geometry}
\geometry{
  top=2.54cm, bottom=2.54cm, left=3.17cm, right=3.17cm,
  headheight=29.2pt, headsep=5pt, footskip=25pt,
}

%% ============ 行距：正文 1.5 倍 ============
\RequirePackage{setspace}
\setstretch{1.5}

%% ============ 常用宏包 ============
\RequirePackage{amsmath, amsthm, amssymb, bm}
\RequirePackage{graphicx}
\RequirePackage{array}
\RequirePackage{booktabs}   % 三线表：\toprule \midrule \bottomrule
\RequirePackage{multirow}
\RequirePackage{tabularx}
\RequirePackage{longtable}
\RequirePackage{fancyhdr}
\RequirePackage{caption}
\RequirePackage{subfig}
\RequirePackage{enumitem}
\RequirePackage[titles,subfigure]{tocloft}
\RequirePackage{gbt7714}    % GB/T 7714-2015 参考文献与上标引注
\RequirePackage{keyval}
\RequirePackage[hidelinks, bookmarksnumbered=true]{hyperref}

%% 默认图片搜索路径（校徽在 static/ 与 static/logo/，用户图片可放 pic/ 或 figures/）
\graphicspath{{static/}{static/logo/}{pic/}{figures/}}

%% 紧凑列表间距（1.5 倍行距下避免 enumerate/itemize 垂直空白过大）
\setlist{nosep, topsep=2pt, partopsep=0pt}

%% □（U+25A1）、√（U+221A）等符号交给中文字体（宋体）
\xeCJKDeclareCharClass{CJK}{"25A1, "221A}
%% 正文中西文间保留对称微距；图表标签“表2-1”保持紧排
\xeCJKsetup{CJKecglue={\hspace{0.2em plus 0.06em minus 0.04em}}}

%% 加粗效果与 Word 一致：宋体加粗为伪粗体（ctex 默认映射为黑体，此处覆盖），
%% 黑体本身无粗体，启用伪粗体供封面与声明标题使用。字体不存在时（非 Windows）跳过。
\IfFontExistsTF{SimSun}{%
  \setCJKmainfont{SimSun}[AutoFakeBold=2.5, ItalicFont=KaiTi]%
  \setCJKfamilyfont{zhsong}{SimSun}[AutoFakeBold=2.5]%
  \setCJKfamilyfont{zhhei}{SimHei}[AutoFakeBold=2.5]%
}{}

%% 西文一律 Times New Roman（规范要求），标题加粗取 TNR Bold
\IfFontExistsTF{Times New Roman}{%
  \setmainfont{Times New Roman}%
  \setsansfont{Arial}%
}{}

\IfFontExistsTF{CodeNewRoman Nerd Font Mono}{%
  \setmonofont{CodeNewRoman Nerd Font Mono}%
}{%
  \IfFontExistsTF{Courier New}{\setmonofont{Courier New}}{}%
}

%% ============ 论文信息接口 ============
\gdef\@titlecn{}
\gdef\@titleen{}
\gdef\@school{}
\gdef\@major{}
\gdef\@name{}
\gdef\@sid{}
\gdef\@advisor{}
\gdef\@submitdate{}
\gdef\@dhaulogo{static/dhulogo-red.png}
\gdef\@studentsign{}
\gdef\@advisorsign{}
\gdef\@confidential{}
\gdef\@secretyear{}
\gdef\@signyear{}
\gdef\@signmonth{}
\gdef\@signday{}
\define@key{dhu}{titlecn}     {\gdef\@titlecn{#1}}
\define@key{dhu}{titleen}     {\gdef\@titleen{#1}}
\define@key{dhu}{school}      {\gdef\@school{#1}}
\define@key{dhu}{major}       {\gdef\@major{#1}}
\define@key{dhu}{name}        {\gdef\@name{#1}}
\define@key{dhu}{sid}         {\gdef\@sid{#1}}
\define@key{dhu}{advisor}     {\gdef\@advisor{#1}}
\define@key{dhu}{submitdate}  {\gdef\@submitdate{#1}}
\define@key{dhu}{logo}        {\gdef\@dhaulogo{#1}}
\define@key{dhu}{studentsign} {\gdef\@studentsign{#1}}
\define@key{dhu}{advisorsign} {\gdef\@advisorsign{#1}}
\define@key{dhu}{confidential}{\gdef\@confidential{#1}}
\define@key{dhu}{secretyear}  {\gdef\@secretyear{#1}}
\define@key{dhu}{signyear}    {\gdef\@signyear{#1}}
\define@key{dhu}{signmonth}   {\gdef\@signmonth{#1}}
\define@key{dhu}{signday}     {\gdef\@signday{#1}}
\newcommand{\dhuset}[1]{\setkeys{dhu}{#1}}

\AtBeginDocument{%
  \hypersetup{pdftitle={\@titlecn}, pdfauthor={\@name}}%
  \@ifpackageloaded{listings}{%
    \captionsetup[lstlisting]{labelformat=dhutight, labelsep=dhuspace, font={stretch=1}}%
    \AddToHook{env/lstlisting/begin}{\renewcommand{\thelstlisting}{\arabic{chapter}-\arabic{lstlisting}}}%
  }{}%
}

%% ============ 页眉页脚 ============
%% 页眉：左侧校徽（77.3pt 宽）、右侧论文题目（黑体小五），下方横线；页脚：居中页码（Times 小五）。
%% 封面、声明、授权书无页眉页脚；外文原文及译文有页眉无页码。
\newcommand{\dhu@head}{%
  \fancyhf{}%
  \fancyhead[L]{\includegraphics[width=77.3pt]{\@dhaulogo}}%
  \fancyhead[R]{\zihao{-5}\heiti\@titlecn}%
  \renewcommand{\headrulewidth}{0.5pt}%
}
\fancypagestyle{dhufancy}{%
  \dhu@head
  \fancyfoot[C]{\zihao{-5}\rmfamily\thepage}%
}
\fancypagestyle{dhunofpn}{%
  \dhu@head
  \fancyfoot{}%
}
%% 章首页等 \thispagestyle{plain} 与普通页一致
\fancypagestyle{plain}{%
  \dhu@head
  \fancyfoot[C]{\zihao{-5}\rmfamily\thepage}%
}
\pagestyle{empty}

%% ============ 章节标题格式 ============
%% 一级：黑体三号居中，编号后两个空格（≈1 字宽），段前段后各 1 行（15.6pt 网格行），
%% 正文各章接排；二级顶格；三、四级首行缩进 2 字符。
%% fixskip=true：页首扣除 \topskip，使标题墨顶恰落在“版心顶 + 段前间距”处
%% （探针实测：beforeskip=15pt → 标题墨顶 3.07cm，与官方模板一致）。
\ctexset{
  chapter = {
    name        = {},
    number      = {\arabic{chapter}},
    format      = {\centering\zihao{3}\heiti},
    aftername   = {\hspace{1\ccwd}},
    break       = {},   % 正文章不强制另起一页（与官方模板一致，接排）
    fixskip     = true,
    beforeskip  = {15pt},
    afterskip   = {30pt},
  },
  section = {
    format      = {\zihao{4}\heiti},
    aftername   = {\hspace{0.5\ccwd}},
    beforeskip  = {0.5\baselineskip},
    afterskip   = {0.3\baselineskip},
  },
  subsection = {
    format      = {\zihao{4}\heiti},
    indent      = {2\ccwd},
    aftername   = {\hspace{0.5\ccwd}},
    beforeskip  = {0.5\baselineskip},
    afterskip   = {0.3\baselineskip},
  },
  subsubsection = {
    format      = {\zihao{4}\heiti},
    indent      = {2\ccwd},
    aftername   = {\hspace{0.5\ccwd}},
    beforeskip  = {0.5\baselineskip},
    afterskip   = {0.3\baselineskip},
  },
}
\setcounter{secnumdepth}{3}
\setcounter{tocdepth}{3}

%% 目录（宋体小四，点线前导，逐级缩进 21pt；编号与题文间约一个半角空格）
\renewcommand{\contentsname}{目\hspace{0.5\ccwd}录}
\renewcommand{\cftdotsep}{1.2}
%% 目录条目行距按官方渲染实测（条目间距约 8.6mm）收紧
\setlength{\cftbeforechapskip}{2.5pt}
\setlength{\cftbeforesecskip}{2.5pt}
\setlength{\cftbeforesubsecskip}{2.5pt}
\setlength{\cftbeforesubsubsecskip}{2.5pt}
\setlength{\cftchapindent}{0pt}
\setlength{\cftsecindent}{21pt}
\setlength{\cftsubsecindent}{42pt}
\setlength{\cftsubsubsecindent}{63pt}
\renewcommand{\cftchapfont}{\normalfont}
\renewcommand{\cftchappagefont}{\normalfont}
\renewcommand{\cftchapleader}{\cftdotfill{\cftdotsep}}
\renewcommand{\cftchapaftersnum}{\hspace{0.5\ccwd}}
%% 各级编号盒宽按实际编号宽 + 半字空隙设置（避免默认宽度留下过宽空档）
\AtBeginDocument{%
  \settowidth\@tempdima{\normalfont\zihao{-4}1.1}%
  \setlength{\cftsecnumwidth}{\@tempdima}\addtolength{\cftsecnumwidth}{0.5\ccwd}%
  \settowidth\@tempdima{\normalfont\zihao{-4}1.2.1}%
  \setlength{\cftsubsecnumwidth}{\@tempdima}\addtolength{\cftsubsecnumwidth}{0.5\ccwd}%
  \settowidth\@tempdima{\normalfont\zihao{-4}1.2.1.1}%
  \setlength{\cftsubsubsecnumwidth}{\@tempdima}\addtolength{\cftsubsubsecnumwidth}{0.5\ccwd}%
}

%% ============ 图表：编号“图2-1 / 表2-1”，表题在上、图题在下 ============
%% 编号紧排（表2-1，不空格），编号与题文间约一个半角空格（官方模板实测）
\renewcommand{\thetable}{\arabic{chapter}-\arabic{table}}
\renewcommand{\thefigure}{\arabic{chapter}-\arabic{figure}}
\renewcommand{\theequation}{\arabic{chapter}-\arabic{equation}}
\DeclareCaptionLabelFormat{dhutight}{{\xeCJKsetup{CJKecglue={}}#1#2}}
\DeclareCaptionLabelSeparator{dhuspace}{\hspace{0.3\ccwd}}
\captionsetup{labelformat=dhutight, labelsep=dhuspace}
\captionsetup[table]{position=above, skip=4pt, font={stretch=1.25}}
\captionsetup[figure]{position=below, skip=4pt, font={stretch=1}}
\captionsetup[subfigure]{labelformat=simple}
\captionsetup[subtable]{labelformat=simple}
\renewcommand{\thesubfigure}{(\alph{subfigure})}
\renewcommand{\thesubtable}{(\alph{subtable})}

%% ============ 定理环境（按章编号） ============
\theoremstyle{plain}
\newtheorem{theorem}{定理}[chapter]
\newtheorem{lemma}[theorem]{引理}
\newtheorem{proposition}[theorem]{命题}
\newtheorem{corollary}[theorem]{推论}
\theoremstyle{definition}
\newtheorem{definition}{定义}[chapter]
\newtheorem{example}{例}[chapter]
\theoremstyle{remark}
\newtheorem{remark}{注}[chapter]
\renewcommand{\proofname}{\bfseries 证明}

%% ============ 页码切换：前置部分大写罗马，正文阿拉伯 ============
\renewcommand{\frontmatter}{\clearpage\@mainmatterfalse\pagenumbering{Roman}\pagestyle{dhufancy}}
\renewcommand{\mainmatter}{\clearpage\@mainmattertrue\pagenumbering{arabic}\pagestyle{dhufancy}}

%% ============ 封面 ============
%% 校徽（宽 245.05pt）→ 中文题目（二号黑体）→ 英文题目（二号 Times）→ 信息表。
%% 信息表 6 行 2 列：标签列 147.4pt 左对齐（留半字内缩），值列 243.8pt；
%% 标签四字/两字均逐字分散撑满同一盒宽（对应官方模板“学＋7 个半角空格＋院”）。
\newcommand{\makecover}{%
  \thispagestyle{empty}%
  \begingroup
  \centering
  \vspace*{12pt}%
  \includegraphics[width=245.05pt]{\@dhaulogo}\par
  \vspace{35pt}%
  {\zihao{2}\heiti\bfseries\baselineskip=25pt\relax\@titlecn\par}%
  \vspace{14pt}%
  {\zihao{2}\rmfamily\bfseries\baselineskip=25pt\relax\@titleen\par}%
  \vspace{55pt}%
  {\zihao{3}\heiti\bfseries\setstretch{1.2}%
    \renewcommand{\arraystretch}{1.1}%
    % 两端各缩进一个列间距，使横线与值列等宽。
    \setlength{\cmidrulewidth}{0.8pt}%
    \setlength{\cmidrulekern}{\tabcolsep}%
    \setlength{\aboverulesep}{0pt}%
    \setlength{\belowrulesep}{0pt}%
    \begin{tabular}{l >{\centering\arraybackslash}p{243.8pt}}
      \makebox[76bp][s]{学\hfill 院}： & \@school \\ \cmidrule(lr){2-2}
      \makebox[76bp][s]{专\hfill 业}： & \@major \\ \cmidrule(lr){2-2}
      \makebox[76bp][s]{姓\hfill 名}： & \@name \\ \cmidrule(lr){2-2}
      \makebox[76bp][s]{学\hfill 号}： & \@sid \\ \cmidrule(lr){2-2}
      \makebox[76bp][s]{指\hfill 导\hfill 教\hfill 师}： & \@advisor \\ \cmidrule(lr){2-2}
      \makebox[76bp][s]{提\hfill 交\hfill 日\hfill 期}： & \@submitdate \\ \cmidrule(lr){2-2}
    \end{tabular}\par}
  \par\endgroup
}

%% 签名图片、日期与勾选框辅助宏
\newcommand{\dhu@signbox}[2]{%
  \edef\dhu@signtmp{#1}%
  \ifx\dhu@signtmp\@empty
    \hspace*{#2}%
  \else
    \makebox[#2][l]{\raisebox{-4pt}{\includegraphics[height=20pt,width=#2,keepaspectratio]{#1}}}%
  \fi
}
\newcommand{\dhu@datefield}[2]{%
  \edef\dhu@datetmp{#1}%
  \ifx\dhu@datetmp\@empty
    \hspace{#2}%
  \else
    \hspace{0.25em}#1\hspace{0.25em}%
  \fi
}
\newcommand{\dhu@checkbox}[1]{%
  \ifnum#1=1\relax
    \ooalign{□\cr\hidewidth\raisebox{0.5pt}{\normalsize\bfseries √}\hidewidth\cr}%
  \else
    □%
  \fi
}
\newcommand{\dhu@str@true}{true}
\newcommand{\dhu@str@false}{false}

%% ============ 学术诚信声明 ============
\newcommand{\makestatement}{%
  \clearpage\thispagestyle{empty}%
  \begin{center}
    {\zihao{-2}\heiti\bfseries
    东华大学\par
    毕业论文（设计）学术诚信声明\par}
  \end{center}
  \vspace{10pt}%
  % center 环境会抑制其后首段的缩进（trivlist 机制），清除 \everypar 恢复正常首行缩进
  {\everypar{}\indent 本人郑重声明：所呈交的毕业论文（设计），是本人在导师的指导下，独立进行研究工作所取得的成果。除文中已经注明引用的内容外，本论文（设计）不包含任何其他个人或集体已经发表或撰写过的作品及成果的内容。本论文（设计）为本人亲自撰写，对所写的内容负责。本人完全意识到本声明的法律结果由本人承担。\par}
  \vspace{82pt}%
  \begingroup
    \zihao{4}\setstretch{2}%
    \noindent\hfill 作者签名：\dhu@signbox{\@studentsign}{46pt}\par
    \edef\dhu@signdatetmp{\@signyear}%
    \noindent\hfill 日期：\dhu@datefield{\@signyear}{3em}年\dhu@datefield{\@signmonth}{2em}月\dhu@datefield{\@signday}{2em}日\ifx\dhu@signdatetmp\@empty\hspace*{46pt}\fi\par
  \endgroup
}

%% ============ 版权使用授权书 ============
\newcommand{\makeauthorization}{%
  \clearpage\thispagestyle{empty}%
  \begin{center}
    {\zihao{-2}\heiti\bfseries
    东华大学\par
    毕业论文（设计）版权使用授权书\par}
  \end{center}
  \vspace{10pt}%
  % 同上：清除 center 环境对首段缩进的抑制（整个正文块置于同一分组内）
  {\everypar{}\indent 本毕业论文（设计）作者完全了解学校有关保留、使用学位论文的规定，同意学校保留并向国家有关部门或机构送交论文的复印件和电子版，允许论文被查阅和借阅。本人授权东华大学可以将本毕业论文（设计）的全部或部分内容编入有关数据库进行检索，可以采用影印、缩印或扫描等复制手段保存和汇编本毕业论文（设计）。\par
  \setstretch{2}\selectfont 本论文属于\par
  \edef\dhu@conftmp{\@confidential}%
  保密\ifx\dhu@conftmp\dhu@str@true\dhu@checkbox{1}\else\dhu@checkbox{0}\fi，在\dhu@datefield{\@secretyear}{2em}年解密后适用本授权书。\par
  不保密\ifx\dhu@conftmp\dhu@str@false\dhu@checkbox{1}\else\dhu@checkbox{0}\fi。\par
  （请在以上方框内打“√”）\par}
  \vspace{49pt}%
  \begingroup
    \zihao{4}\setlength{\parindent}{0pt}%
    % 签名块位置与列距按官方模板实测（左列距版心左缘约 5.2cm，
    % “作者签名”列与左列“指导教师签名：”后约 2.1cm 对齐；
    % 日期行留空较窄以不越出版心）
    \noindent\hspace*{4.2cm}\makebox[5.5cm][l]{指导教师签名：\dhu@signbox{\@advisorsign}{2.1cm}}作者签名：\dhu@signbox{\@studentsign}{46pt}\par
    \vspace{5pt}%
    \noindent\hspace*{4.2cm}\makebox[5.5cm][l]{日期：\dhu@datefield{\@signyear}{0.7em}年\dhu@datefield{\@signmonth}{0.7em}月\dhu@datefield{\@signday}{0.7em}日}日期：\dhu@datefield{\@signyear}{0.7em}年\dhu@datefield{\@signmonth}{0.7em}月\dhu@datefield{\@signday}{0.7em}日\par
  \endgroup
}

%% ============ 中文摘要 ============
%% 题目与标题走 \chapter* 机制（fixskip 使页首位置与官方模板一致，见章节标题节）
\newenvironment{abstractcn}{%
  \clearpage
  \begingroup
  \ctexset{chapter={format={\centering\zihao{3}\heiti\bfseries}, afterskip={29pt}}}%
  \chapter*{\@titlecn}%
  \endgroup
  {\centering\zihao{4}\heiti 摘\hspace{2\ccwd}要\par}%
  \vspace{18pt}%
}{%
  \par
}
%% 关键词行：与正文段落一致（首行缩进 2 字符，换行后靠左顶格），上方留半行呼吸间距，“关键词：”黑体小四
\newcommand{\cnkeywords}[1]{%
  \par\vspace{0.5\baselineskip}\begingroup
  \setlength{\parindent}{2\ccwd}%
  {\heiti 关键词：}#1\par
  \endgroup
}

%% ============ 英文摘要 ============
\newenvironment{abstracten}{%
  \clearpage
  \begingroup
  \ctexset{chapter={format={\centering\zihao{3}\rmfamily\bfseries}, afterskip={33pt}}}%
  \chapter*{\MakeUppercase{\@titleen}}%
  \endgroup
  {\centering\zihao{4}\rmfamily\bfseries ABSTRACT\par}%
  \vspace{20pt}%
}{%
  \par
}
%% KEY WORDS 行：与英文摘要正文段落一致（首行缩进 2 字符，换行后靠左顶格），上方留半行呼吸间距
\newcommand{\enkeywords}[1]{%
  \par\vspace{0.5\baselineskip}\begingroup
  \setlength{\parindent}{2\ccwd}%
  {\rmfamily\bfseries KEY WORDS: }#1\par
  \endgroup
}

%% ============ 无编号章（附录、致谢等）：另起一页，进目录，不带编号 ============
%% 官方模板该类标题带“段前分页”，页首不保留段前间距（beforeskip=0）
\newcommand{\chapterunnum}[1]{%
  \clearpage
  \phantomsection
  \begingroup
  \ctexset{chapter={beforeskip={0pt}, afterskip={28pt}}}%
  \chapter*{#1}%
  \endgroup
  \addcontentsline{toc}{chapter}{#1}%
  \markboth{#1}{}%
}

%% ============ 参考文献：另起一页，章标题 + 进目录，条目与续行均顶格 ============
%% 覆盖 natbib 数值模式的悬挂缩进（\bibhang 仅对著者-出版年制生效）：
%% leftmargin=0 且 itemindent=标签宽，使标签从页边距起排、续行顶格；
%% 条目行距 1.5 倍、条目间无附加空隙（\bibsep=0，与官方模板一致）。
\makeatletter
\renewcommand\NAT@bibsetnum[1]{\settowidth\labelwidth{\@biblabel{#1}}%
  \setlength{\leftmargin}{0pt}%
  \setlength{\itemindent}{\labelwidth}\addtolength{\itemindent}{\labelsep}%
  \setlength{\itemsep}{\bibsep}\setlength{\parsep}{\z@}%
  \setlength{\topsep}{\z@}}
\makeatother
\setlength{\bibsep}{0pt}
\renewcommand{\bibsection}{%
  \clearpage
  \phantomsection
  \begingroup
  \ctexset{chapter={beforeskip={0pt}, afterskip={28pt}}}%
  \chapter*{\bibname}%
  \endgroup
  \addcontentsline{toc}{chapter}{\bibname}%
  \markboth{\bibname}{}%
}

%% 目录另起一页（\chapter 已不强制分页，见 chapter/break），
%% 标题段后间距计入目录首条段前距（实测对齐官方模板首条位置）
\makeatletter
\let\dhu@tableofcontents\tableofcontents
\renewcommand{\tableofcontents}{%
  \clearpage
  \begingroup
  \ctexset{chapter={afterskip={25pt}}}%
  \dhu@tableofcontents
  \endgroup}
\makeatother

%% ============ 外文原文及译文：有页眉无页码，不进目录 ============
\newenvironment{foreignoriginal}{%
  \clearpage\pagestyle{dhunofpn}%
  \begingroup
  \ctexset{chapter={pagestyle=dhunofpn, afterskip={27pt}}}%
  \chapter*{外文原文及译文}%
  \endgroup
}{%
  \par\clearpage\pagestyle{dhufancy}%
}

\endinput
