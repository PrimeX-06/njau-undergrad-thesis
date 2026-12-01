% 南京农业大学本科论文模板。填写论文信息、选择版式和编写正文的示例见 main.tex。
% 调整版式时，可在本文件中搜索“封面”“页眉页脚”“目录”“图表”或“参考文献”定位定义。
% 名称中带 njau@ 的命令供类内部调用。正文使用 \njausetup、\makecover、\bicaption 等公开命令。
%
% ── 类选项与编译引擎 ──
% 默认采用打印版式和顺序编码引用。written 切换版式，authoryear 切换著者–出版年引用。
% 两项可合用，写作 \documentclass[written,authoryear]{njau-thesis}。
\NeedsTeXFormat{LaTeX2e}[2021-11-15]
\ProvidesClass{njau-thesis}[2026/12/01 NJAU undergraduate thesis in natural sciences]
\newif\ifnjau@written
\newif\ifnjau@authoryear
\DeclareOption{written}{\njau@writtentrue}
\DeclareOption{authoryear}{\njau@authoryeartrue}
\DeclareOption*{\ClassError{njau-thesis}{Unknown option `\CurrentOption'}{Use written or authoryear.}}
\ProcessOptions\relax
\RequirePackage{iftex}
\RequireXeTeX
% ctexrep 提供中文章、节及计数器。fontset=none 让下方的字体设置统一接管中文字体。
\LoadClass[UTF8,scheme=plain,fontset=none,zihao=-4,linespread=1,oneside,openany]{ctexrep}
% ── 版心、字体与正文行距 ──
% DOCX 的逻辑页面为 11906 × 16838 twip，装订线为 284 twip。外层纸张保留 Word 导出 PDF 的尺寸。
\RequirePackage[a4paper,papersize={595.32bp,841.92bp},layoutsize={595.30bp,841.90bp},left=56.70bp,right=56.70bp,top=56.70bp,bottom=56.70bp,bindingoffset=14.20bp]{geometry}
\RequirePackage{graphicx,eso-pic,amsmath,fixcmex,booktabs,caption}
\RequirePackage{gbt7714}
\RequirePackage[unicode,hidelinks,bookmarksnumbered]{hyperref}
\setmainfont{Times New Roman}[Ligatures=TeX]
\setCJKmainfont{SimSun}[AutoFakeBold=2.0,ItalicFont=KaiTi]
% 黑体供标题与表头调用。封面大标题优先用华文中宋，缺字库时回退到正文宋体。
\newCJKfontfamily\njauhei{SimHei}
\IfFontExistsTF{STZhongsong}{\newCJKfontfamily\njau@coverfont{STZhongsong}}{\newcommand\njau@coverfont{\CJKfamily{\CJKrmdefault}}}
\newfontfamily\njau@formlatin{SimHei}
\newfontfamily\njau@datescript{SimSun}
% \njau@size{字号} 同时设定字号与 20bp 基线距。正文取 12bp，段首缩进 24bp（两个汉字宽）。
\newcommand\njau@size[1]{\fontsize{#1bp}{20bp}\selectfont}
\let\njau@originalnormal\normalsize
\renewcommand\normalsize{\njau@originalnormal\njau@size{12}}
\normalsize
\setlength\parindent{24bp}
\setlength\parskip{0pt}
% \topskip 控制版心顶端到首行基线的距离。打印版另收短正文区，以匹配原稿分页。
\ifnjau@written\setlength\topskip{16bp}\else
  \setlength\topskip{27.30bp}\addtolength\textheight{-17.75bp}%
\fi
\raggedbottom
\pagestyle{empty}
% ── 页眉页脚与页面坐标 ──
% \njau@running 取 0 时封面和声明留白，取 1 时目录和摘要只印页码，取 2 时正文及文后另加页眉横线。
% 坐标从纸张左上角量起，x 向右，y 向下。\njau@put 在给定点放置内容，\njau@center 以该点水平居中。
\newcount\njau@running
\newcommand\njau@put[3]{\put(#1,-#2){#3}}
\newcommand\njau@center[3]{\njau@put{#1}{#2}{\makebox[0pt][c]{#3}}}
% 下面三项分别定位页眉文字基线、横线和页码基线。written 有独立的一组纵坐标。
\def\njau@headbase{51.60bp}
\def\njau@rulebase{55.86bp}
\def\njau@footbase{780.06bp}
\ifnjau@written
  \def\njau@headbase{23.28bp}
  \def\njau@rulebase{27.54bp}
  \def\njau@footbase{815.52bp}
\fi
\AddToShipoutPictureFG{\AtPageUpperLeft{%
    \ifnum\njau@running>0\relax
      \njau@center{304.80bp}{\njau@footbase}{{\normalfont\njau@size{9}\thepage}}%
    \fi
    \ifnum\njau@running>1\relax
      \njau@center{304.80bp}{\njau@headbase}{{\normalfont\njau@size{9}南京农业大学本科毕业论文（设计）}}%
      \njau@put{69.42bp}{\njau@rulebase}{\rule{470.76bp}{.72bp}}%
    \fi}}

% ── 论文信息与关键词 ──
% \njausetup{键=值,...} 将题目、作者等保存到同名的全局变量，供封面、摘要和 PDF 文件属性取用。
\ExplSyntaxOn
\clist_map_inline:nn {title,title-en,cover-title,author,student-id,college,major,supervisor,rank}
  {
    \tl_new:c {g_njau_#1_tl}
    \keys_define:nn {njau}
      {
        #1 .tl_gset:c = {g_njau_#1_tl}
      }
  }
\tl_new:N \g_njau_year_tl
\tl_new:N \g_njau_month_tl
\tl_new:N \g_njau_day_tl
% 日期接受 20YY-MM-DD，分别检查月为 01–12、日为 01–31。封面补回年份前缀 20，月日按整数显示。
\keys_define:nn {njau}
  {
    date .code:n = {
  \regex_extract_once:nnNTF {\A20(\d\d)-(0[1-9]|1[012])-(0[1-9]|[12]\d|3[01])\Z}{#1}\l_tmpa_seq
    {\tl_gset:Nx \g_njau_year_tl {\seq_item:Nn \l_tmpa_seq {2}}
     \tl_gset:Nx \g_njau_month_tl {\int_eval:n {\seq_item:Nn \l_tmpa_seq {3}}}
     \tl_gset:Nx \g_njau_day_tl {\int_eval:n {\seq_item:Nn \l_tmpa_seq {4}}}}
    {\ClassError{njau-thesis}{Invalid~date:~#1}{Use~20YY-MM-DD.}}}
  }
\NewDocumentCommand\njausetup{m}{\keys_set:nn{njau}{#1}}
\cs_new:Npn \njau@value #1
  {
    \tl_use:c {g_njau_#1_tl}
  }
% 可选键 cover-title 只覆盖封面题目，留空时沿用 title。摘要和 PDF 标题始终读取 title。
\cs_new:Npn \njau@covertitle
  {
    \tl_if_empty:cTF {g_njau_cover-title_tl}
      {
        \njau@value{title}
      }
      {
        \njau@value{cover-title}
      }
  }
\cs_new:Npn \njau@year
  {
    \g_njau_year_tl
  }
\cs_new:Npn \njau@month
  {
    \g_njau_month_tl
  }
\cs_new:Npn \njau@day
  {
    \g_njau_day_tl
  }
% 关键词用半角逗号拆分。第一个参数决定重新连接时使用的中、英文分隔符。
\cs_new_protected:Npn \njau@keywords #1#2
  {
    \seq_set_split:Nnn \l_tmpa_seq {,} {#2}
    \seq_use:Nn \l_tmpa_seq {#1}
  }
\ExplSyntaxOff
\AtBeginDocument{\hypersetup{pdftitle={\njau@value{title}},pdfauthor={\njau@value{author}}}}
% ── 封面与声明 ──
% \njau@formpage 将一页固定图文放在当前页前景。带星号的钩子仅对这一页生效。
\newcommand\njau@formpage[1]{%
  \clearpage\njau@running=0\relax\thispagestyle{empty}%
  \AddToShipoutPictureFG*{\AtPageUpperLeft{#1}}\null\clearpage}
\newsavebox\njau@titlebox
% 这三个封面辅助命令的坐标和宽度均填 bp 数值。横线取左端 x、纵坐标 y 和长度。
% 栏名取 y 和文字。填写栏取中心 x、基线 y、允许宽度和内容，超宽时给出类错误。
\newcommand\njau@coverrule[3]{\njau@put{#1bp}{#2bp}{\rule{#3bp}{.78bp}}}
\newcommand\njau@coverlabel[2]{\njau@put{140.36bp}{#1bp}{\makebox[64bp][s]{#2}:}}
\newcommand\njau@field[4]{\njau@center{#1bp}{#2bp}{%
    \sbox\@tempboxa{#4}%
    \ifdim\wd\@tempboxa>#3bp\relax\ClassError{njau-thesis}{Cover field too wide}{Shorten the field to fit the printed line.}\fi
    \usebox\@tempboxa}}
% 封面题目先在 284bp 宽的盒子里排成至多两行，再放到题目栏。填写长题目可用 cover-title 手动折行。
\newcommand\makecover{%
  \hypersetup{pageanchor=false}%
  \setbox\njau@titlebox=\vtop{\hsize=284bp\parindent=0pt\centering
    \normalfont\fontsize{16bp}{35bp}\selectfont\njauhei\njau@formlatin\njau@covertitle\par}%
  \ifdim\dp\njau@titlebox>45bp\relax\ClassError{njau-thesis}{Cover title exceeds two lines}{Use cover-title for a shorter title or a manual line break.}\fi
  \njau@formpage{{\normalfont\njau@size{16}\njauhei\njau@formlatin
    \njau@put{76.3bp}{132.45bp}{\includegraphics[width=75.75bp]{njau-emblem.jpeg}}%
    \njau@put{197.9bp}{182.33bp}{\includegraphics[width=200.25bp,height=42.75bp]{njau-wordmark.png}}%
    \njau@center{298bp}{233.1bp}{{\normalfont\njau@coverfont\fontsize{36bp}{40bp}\selectfont 本科生毕业论文（设计）}}%
    % 调整某个填写栏时，要一起查看本组的栏名、横线，以及下方对应 \njau@field 的文字中心。
    \njau@coverlabel{379.22}{题\hfill 目}\njau@coverrule{212.36}{382.10}{287.92}%
    \njau@coverrule{210.98}{417.10}{287.92}%
    \njau@coverlabel{449.20}{姓\hfill 名}\njau@coverrule{212.36}{452.08}{287.92}%
    \njau@coverlabel{484.24}{学\hfill 号}\njau@coverrule{212.36}{487.12}{287.92}%
    \njau@coverlabel{519.22}{学\hfill 院}\njau@coverrule{212.36}{522.10}{287.92}%
    \njau@coverlabel{554.20}{专\hfill 业}\njau@coverrule{212.36}{557.08}{287.92}%
    \njau@coverlabel{589.24}{指导教师}\njau@coverrule{212.36}{592.12}{135.98}%
    \njau@put{348.36bp}{589.24bp}{职称}\njau@coverrule{380.38}{592.12}{119.96}%
    \njau@put{214.3bp}{379.22bp}{\copy\njau@titlebox}%
    \njau@field{356.32}{449.20}{285}{\njau@value{author}}%
    \njau@field{356.32}{484.24}{285}{\njau@value{student-id}}%
    \njau@field{356.32}{519.22}{285}{\njau@value{college}}%
    \njau@field{356.32}{554.20}{285}{\njau@value{major}}%
    \njau@field{280.35}{589.24}{133}{\njau@value{supervisor}}%
    \njau@field{440.36}{589.24}{117}{\njau@value{rank}}%
    {\normalfont\njau@datescript
      \njau@put{230.06bp}{716.10bp}{20\njau@year}\njau@put{270.10bp}{716.10bp}{年}%
      \njau@center{298.12bp}{716.10bp}{\njau@month}\njau@put{310.12bp}{716.10bp}{月}%
      \njau@center{338.08bp}{716.10bp}{\njau@day}\njau@put{350.08bp}{716.10bp}{日}}}}}
% 两项声明共用一页。\njau@statement 取首行基线 y 和声明正文，正文在版心宽度内自动换行。
% 日期栏的最后两个参数为“年”前留白和“月”“日”前留白；声明上、下两行的填写位置不同。
\newcommand\njau@statement[2]{\njau@put{70.92bp}{#1bp}{\vtop{%
      \hsize=\textwidth\parindent=27bp\relax\njau@size{12}#2\par}}}
\newcommand\njau@signdate[4]{\njau@put{#1bp}{#2bp}{日期：\hspace{#3bp}年\hspace{#4bp}月\hspace{#4bp}日}}
\newcommand\makedeclaration{\hypersetup{pageanchor=false}\njau@formpage{{\normalfont\njau@size{12}%
    \njau@center{304.8bp}{104bp}{{\njauhei\njau@size{18}南京农业大学本科生毕业论文（设计）原创性声明}}%
    \njau@statement{153.8}{本人郑重声明：所呈交的毕业论文（设计），是本人在导师的指导下，独立进行研究工作所取得的成果。除文中已经注明引用的内容外，本论文不包含任何其他个人或集体已经发表或撰写过的作品成果。对本文的研究做出重要贡献的个人和集体，均已在文中以明确方式标明。本人完全意识到本声明的法律结果由本人承担。}%
    \njau@put{97.94bp}{273.8bp}{论文作者签名：}\njau@signdate{295.96}{273.8}{42}{30}%
    \njau@center{304.8bp}{435.9bp}{{\njauhei\njau@size{18}南京农业大学本科生毕业论文（设计）使用授权声明}}%
    \njau@statement{482.4}{本学位论文作者完全了解学校有关保留、使用毕业论文（设计）的规定，同意学校保留并向国家有关部门或机构送交论文的复印件和电子版，允许论文被查阅和借阅。本人授权南京农业大学教务处可以将本毕业论文（设计）的全部或部分内容编入有关数据库进行检索，可以采用影印、缩印或扫描等复制手段保存和汇编毕业论文（设计）。}%
    \njau@put{97.94bp}{582.46bp}{论文作者签名：}\njau@put{319.96bp}{582.46bp}{导师签名：}%
    \njau@signdate{97.94}{602.44}{42}{36}\njau@signdate{319.96}{602.44}{30}{36}}}}

% ── 章、节与目录 ──
% \njau@start 抵消页首默认的 \topskip，再应用指定偏移。首章与致谢用 shortoffset，其余章默认用 regularoffset。
\newcommand\njau@start[1]{\par\hrule height0pt\kern-\topskip\kern#1\relax\prevdepth=0pt}
\newcommand\njau@line[2]{\begingroup\centering\parindent=0pt\xeCJKsetup{PunctStyle=plain}\normalfont#1#2\par\endgroup}
\def\njau@regularoffset{31.30bp}
\def\njau@shortoffset{13.30bp}
\ifnjau@written\def\njau@regularoffset{20.02bp}\def\njau@shortoffset{2.02bp}\fi
\let\njau@staroffset\njau@regularoffset
\newcommand\njau@chapterline[2]{\njau@start{#1}\njau@line{\njau@size{16}\njauhei}{#2}\nobreak\vskip18bp}
% ctexset 管理章名和节标题样式。每章的节号显示为 1、2……，下一级显示为 1.1、1.2……。
\ctexset{chapter={name={第,章},number=\chinese{chapter},afterindent=true,pagestyle=empty},
  section={format=\normalfont\raggedright\njau@size{14}\njauhei,aftername=\hspace{.5em},beforeskip=1sp,afterskip=1sp,afterindent=true,fixskip=false},
  subsection={format=\normalfont\raggedright\njau@size{12},aftername=\hspace{.5em},beforeskip=1sp,afterskip=1sp,afterindent=true,fixskip=false}}
\renewcommand\thesection{\arabic{section}}
\renewcommand\thesubsection{\thesection.\arabic{subsection}}
\renewcommand\@makechapterhead[1]{\njau@chapterline{\ifnum\value{chapter}=1 \njau@shortoffset\else\njau@regularoffset\fi}{\CTEXthechapter\hspace{.5em}#1}}
\renewcommand\@makeschapterhead[1]{\njau@chapterline{\njau@staroffset}{#1}}
% 两个深度分别控制目录收录层级与正文编号层级，2 表示到 \subsection。目录页码从小写 i 起排。
\setcounter{tocdepth}{2}
\setcounter{secnumdepth}{2}
\renewcommand\tableofcontents{%
  \clearpage\pagenumbering{roman}\hypersetup{pageanchor=true}\njau@running=1\relax
  \pdfbookmark[0]{目录}{njau.contents}\njau@start{14.15bp}%
  \njau@line{\njau@size{16}\njauhei}{目\hspace{1em}录}\nobreak\vskip50.64bp
  \begingroup\njau@size{14}\rightskip=14.7bp\relax
  \advance\linewidth by -14.7bp\hsize=\linewidth
    \def\numberline##1{##1\hspace{\njau@tocgap}}\def\@dotsep{-.013}%
  \@starttoc{toc}\endgroup\clearpage}
% 目录的章、节、小节依次缩进 0、10.5、21bp。引导点密度由上方的 \@dotsep 控制。
\newcommand\njau@tocline[5]{\begingroup\def\njau@tocgap{#3}%
  \settowidth\@tempdimb{\normalfont#5}\edef\@pnumwidth{\the\@tempdimb}%
  \@dottedtocline{#1}{#2}{0bp}{#4}{#5}\endgroup}
\renewcommand\l@chapter{\njau@tocline{0}{0bp}{7bp}}
\renewcommand\l@section{\njau@tocline{1}{10.5bp}{3.5bp}}
\renewcommand\l@subsection{\njau@tocline{2}{21bp}{3.5bp}}
% ── 中英文摘要与正文起页 ──
% \texorpdfstring 分别提供印刷标题和 PDF 书签文字，字间留白仅用于印刷。
\def\njau@spacedabstract{摘\texorpdfstring{\hspace{1em}}{}要}
% 公共摘要排版的五个参数依次为页首偏移、论文题名字体、论文题名、摘要标签字体和两行标题之间的距离。
\newcommand\njau@abstract[5]{%
  \njau@start{#1}\njau@line{#2}{#3}\nobreak\vskip#5\relax
  \njau@line{\njau@size{16}#4}{\njau@abstitle}\nobreak\vskip18bp
  \parindent=27bp\relax}
% 中文摘要从大写 I 起排，英文摘要沿用该编号。各环境内的 \keywords 负责本语言的标签、间距和分隔符。
\newenvironment{cnabstract}{\clearpage\hypersetup{pageanchor=true}\pagenumbering{Roman}\njau@running=1\relax
  \phantomsection\addcontentsline{toc}{chapter}{\njau@spacedabstract}%
  \def\njau@abstitle{\njau@spacedabstract}%
  \njau@abstract{22.12bp}{\njau@size{18}\njauhei}{\njau@value{title}}{\njauhei}{25.26bp}%
  \def\keywords##1{\par\nobreak\vskip20bp\noindent{\njau@size{14}\njauhei 关键词：}\njau@keywords{；}{##1}\par}\ignorespaces}{\par\clearpage}
% 英文论文题名自动转大写。ABSTRACT 默认 16bp，written 模式下为 14bp。
\newenvironment{enabstract}{\clearpage\njau@running=1\relax
  \phantomsection\addcontentsline{toc}{chapter}{ABSTRACT}\def\njau@abstitle{ABSTRACT}%
  \njau@abstract{19.97bp}{\njau@size{16}\bfseries}{\MakeUppercase{\njau@value{title-en}}}{\ifnjau@written\njau@size{14}\fi\bfseries}{24.07bp}%
  \def\keywords##1{\par\nobreak\vskip40bp\noindent{\njau@size{14}\bfseries KEY WORDS: }\njau@keywords{; }{##1}\par}\ignorespaces}{\par\clearpage}
% 在首章前调用 \mainmatter，将页码重置为阿拉伯数字 1，并启用正文页眉。
\newcommand\mainmatter{\clearpage\pagenumbering{arabic}\njau@running=2\relax}
% Word 正文示例混用 480 与 540 twip 首行缩进。结论和文后说明段使用后者；written 版仍用两个汉字宽。
\newcommand\templateproseindent{\ifnjau@written\setlength\parindent{24bp}\else\setlength\parindent{27bp}\fi}
% ── 图表、公式与双语题注 ──
% 图、表、公式均用“章号-序号”，各自独立计数。\ref 读取这里定义的编号格式。
\renewcommand\thefigure{\arabic{chapter}-\arabic{figure}}
\renewcommand\thetable{\arabic{chapter}-\arabic{table}}
\renewcommand\theequation{\arabic{chapter}-\arabic{equation}}
\renewcommand\figurename{图}
\renewcommand\tablename{表}
\DeclareCaptionFont{njaucap}{\normalfont\njau@size{10.5}\njauhei}
\DeclareCaptionLabelFormat{njau}{#1\nobreakspace#2}
\captionsetup{font=njaucap,labelformat=njau,labelsep=quad,justification=centering,singlelinecheck=false,skip=4bp}
% \bicaption{中文题名}{英文题名} 只调用一次 \caption。英文行复用当前编号，图表目录取中文题名。
% 在 main.tex 中将题注放在表格上方或图片下方，紧接 \label{...} 即可交叉引用。
\newcommand\bicaption[2]{\caption[#1]{#1\par
  \ifx\@captype\njau@table Table\else Figure\fi\nobreakspace\csname the\@captype\endcsname\quad #2}}
\def\njau@table{table}
% 图表内容默认 10.5bp。在 table 环境内、tabular 前加 \smalltabletext 可将本表改为 9bp。
\def\njau@floatsize{10.5}
\g@addto@macro\@floatboxreset{\njau@size{\njau@floatsize}}
\AtBeginEnvironment{tabular}{\njau@size{\njau@floatsize}}
\newcommand\smalltabletext{\def\njau@floatsize{9}\njau@size{9}}
\newcommand\tablehead[1]{{\njauhei #1}}
% ── 参考文献与文后环境 ──
% \njau@backhead 生成无编号章标题并加入目录，供参考文献、附录、成果目录和致谢共用。
\newcommand\njau@backhead[1]{\chapter*{#1}\addcontentsline{toc}{chapter}{#1}}
\renewcommand\bibname{参考文献}
\renewcommand\bibsection{\njau@backhead{\bibname}}
% 条目用 10.5bp 和 24bp 首行缩进。顺序编码模式还为编号及其右侧间距预留宽度。
\renewcommand\bibfont{\normalfont\njau@size{10.5}%
  \let\njau@bibsetup\@bibsetup
  \def\@bibsetup##1{\njau@bibsetup{##1}\leftmargin=0pt\itemindent=24bp
    \ifNAT@numbers\labelsep=2.625bp\advance\itemindent by\labelwidth\advance\itemindent by\labelsep\fi}}
\setlength\bibsep{0pt}
% 新旧 gbt7714 的 .bst 文件命名不同。根据 \gbtsetup 是否存在选择文件名，再按 authoryear 选择引用制式。
\ifdefined\gbtsetup
  \gbtsetup{bibpunct=half}
  \ifnjau@authoryear\def\njau@bst{gbt7714-2005-authoryear}\else\def\njau@bst{gbt7714-2005-numeric}\fi
\else
  \ifnjau@authoryear\def\njau@bst{gbt7714-2005-author-year}\else\def\njau@bst{gbt7714-2005-numerical}\fi
\fi
\AtBeginDocument{\bibliographystyle{\njau@bst}}
% 可选附录写作 \begin{appendix}{标题} ... \end{appendix}。钩子只在该环境内将 \appendix 绑定为带标题的入口。
\newcommand\njau@appendixhead[1]{\njau@backhead{附\texorpdfstring{\hspace{1em}}{}录\texorpdfstring{\hspace{\dimexpr.5em-.1bp\relax}}{ }#1}\templateproseindent}
\AddToHook{env/appendix/begin}{\let\appendix\njau@appendixhead}
\def\endappendix{\par}
% 有学术成果时可在 main.tex 加入 achievements 环境。acknowledgements 排印致谢，两者都自带标题。
\newenvironment{achievements}{\njau@backhead{相关的学术成果目录}\templateproseindent}{\par}
\newenvironment{acknowledgements}{\let\njau@staroffset\njau@shortoffset\njau@backhead{致\texorpdfstring{\hspace{1em}}{}谢}\templateproseindent}{\par}
\endinput
