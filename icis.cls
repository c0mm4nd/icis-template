% icis.cls — ICIS Conference Paper Style (Submission & Camera-Ready)
% Compile with XeLaTeX + Biber
%
% Submission (blind review):   \documentclass{icis}
% Camera-ready (final):        \documentclass[final]{icis}
%
% Common commands:
%   \title{...}
%   \shorttitle{...}          short title for page header (≤8 words)
%   \researchtype{...}        e.g. "Completed Research Paper"
%   \conference{...}          override footer conference name
%
% Final-mode only:
%   \addauthor{Name}{Affiliation, Country}{email}   repeat for each author
%
\NeedsTeXFormat{LaTeX2e}
\ProvidesClass{icis}[2026/04/14 ICIS Conference Paper Style]

%%% Options %%%
\newif\if@finalversion\@finalversionfalse
\DeclareOption{final}{\@finalversiontrue}
\DeclareOption*{\PassOptionsToClass{\CurrentOption}{article}}
\ProcessOptions\relax
\LoadClass[10pt,letterpaper]{article}

%%% Packages %%%
\RequirePackage{fontspec}
\RequirePackage{xcolor}
\RequirePackage{graphicx}
\RequirePackage[labelsep=period,font=bf]{caption}
\RequirePackage[margin=1in, headheight=14pt]{geometry}
\RequirePackage{fancyhdr}
\RequirePackage{stackengine}
\RequirePackage[notcomma,notperiod,notquote,notquery,notexcl,notcolon,notscolon]{hanging}
\RequirePackage{enumitem}
\setlist{noitemsep, topsep=2pt, partopsep=0pt}
\setlist[itemize,1]{label={●}, leftmargin=36pt, labelsep=12pt}
\RequirePackage{xpatch}

%%% Bibliography (APA via biblatex/biber) %%%
\RequirePackage[
    backend=biber,
    style=apa,
    sortcites=true,
    maxcitenames=1,
    maxbibnames=20,
    uniquelist=false,
    date=year,
    doi=true,
    isbn=false,
    url=true,
    eprint=false,
]{biblatex}

\AtEveryBibitem{\clearfield{note}\clearfield{annotation}\hypersetup{urlcolor=black}}
\setlength{\bibhang}{0.25in}
\setlength{\bibitemsep}{0pt}
\setlength{\bibparsep}{0pt}

% Remove extra list top/bottom padding from bibliography
\defbibenvironment{bibliography}
  {\list{}{%
    \setlength{\labelwidth}{0pt}%
    \setlength{\labelsep}{0pt}%
    \setlength{\leftmargin}{\bibhang}%
    \setlength{\itemindent}{-\bibhang}%
    \setlength{\itemsep}{\bibitemsep}%
    \setlength{\parsep}{\bibparsep}%
    \setlength{\topsep}{0pt}%
    \setlength{\partopsep}{0pt}}}
  {\endlist}
  {\item}

% ICIS manual reference list (matching DOCX References style: 0pt space after each entry)
\newenvironment{icisrefs}{%
    \begingroup\setlength{\parskip}{0pt}%
    \begin{hangparas}{0.25in}{1}%
}{%
    \end{hangparas}\endgroup%
}

% APA/MISQ biblatex adjustments
\renewbibmacro*{volume+number+eid}{%
    \setunit{\addspace}%
    \printtext[parens]{%
        \printfield{volume}%
        \setunit*{\addcolon}%
        \printfield{number}}%
    \setunit{\addcomma\space}%
    \printfield{eid}}
\xpatchbibmacro{date+extradate}{\printtext[parens]}{\setunit*{\space}\printtext}{}{}
\renewbibmacro{in:}{\ifentrytype{article}{}{\printtext{\bibstring{in}\intitlepunct}}}
\DeclareNameAlias{sortname}{last-first}
\renewcommand{\bibnamedelimi}{. }

%%% Microtypography (better line breaking / font expansion) %%%
\RequirePackage[protrusion=true,final]{microtype}

%%% Underline with line-break support (for hyperlinks etc.) %%%
\RequirePackage[normalem]{ulem}

%%% Footnotes %%%
\RequirePackage[hang,flushmargin,bottom]{footmisc}
\renewcommand{\footnoterule}{\kern-3pt\hrule width 140pt height 0.6pt\kern9pt}

%%% ICIS Figure/Table environments %%%
% \begin{icisfigure}[placement]{label}{Caption text}
%   \includegraphics[...]{...}
% \end{icisfigure}
\newenvironment{icisfigure}[3][htbp]{%
    \def\icis@figlabel{#2}%
    \def\icis@figcap{#3}%
    \begin{figure}[#1]\centering%
    \tabular{|c|}\hline\rule{0pt}{6pt}%
}{%
    \rule{0pt}{4pt}\\%
    \hline%
    \rule{0pt}{14pt}\textbf{Figure~\ref{\icis@figlabel}. \icis@figcap}\rule{0pt}{0pt}\\[4pt]%
    \hline%
    \endtabular%
    \captionsetup{labelformat=empty}\caption{}\label{\icis@figlabel}%
    \end{figure}%
}

% \begin{icistable}[placement]{label}{Caption text}{col-spec}
%   row1 \\ \hline
%   row2 \\ \hline
% \end{icistable}
\newsavebox{\icis@tbox}
\newenvironment{icistable}[4][htbp]{%
    \def\icis@tablabel{#2}%
    \def\icis@tabcap{#3}%
    \begin{table}[#1]\centering%
    \renewcommand{\arraystretch}{1.2}%
    \begin{lrbox}{\icis@tbox}%
    \tabular{#4}\hline%
}{%
    \hline\endtabular\end{lrbox}%
    \begingroup\renewcommand{\arraystretch}{1}\setlength{\tabcolsep}{0pt}%
    \tabular{|c|}%
    \hline%
    \usebox{\icis@tbox}\\[-\arrayrulewidth]\hline%
    \makebox[\wd\icis@tbox][c]{\rule{0pt}{14pt}\normalsize\textbf{Table~\ref{\icis@tablabel}. \icis@tabcap}}\\[4pt]\hline%
    \endtabular%
    \endgroup%
    \captionsetup{labelformat=empty}\caption{}\label{\icis@tablabel}%
    \end{table}%
}

%%% Font %%%
\setmainfont[Ligatures={Common,TeX}]{Georgia}
\setmonofont{Courier New}
\urlstyle{rm}

% Named sizes matching ICIS spec
\renewcommand{\normalsize}{\fontsize{10}{12}\selectfont}  % body: 10pt/12pt
\renewcommand{\LARGE}{\fontsize{13}{15}\selectfont}       % Heading 1 / author name: 13pt
\renewcommand{\large}{\fontsize{11}{13}\selectfont}       % Heading 2: 11pt
\renewcommand{\Huge}{\fontsize{20}{24}\selectfont}        % Title: 20pt

%%% Layout %%%
\setlength{\parindent}{0pt}
\setlength{\parskip}{4.5pt}
\setlength{\textfloatsep}{6pt plus 2pt minus 2pt}
\setlength{\intextsep}{6pt plus 2pt minus 2pt}
\setlength{\floatsep}{10pt plus 2pt minus 2pt}

%%% Metadata commands %%%
\newcommand{\shorttitle}[1]{\gdef\@shorttitle{#1}}
\newcommand{\researchtype}[1]{\gdef\@researchtype{#1}}
\newcommand{\conference}[1]{\gdef\@conference{#1}}
\gdef\@shorttitle{}
\gdef\@researchtype{}
\gdef\@conference{International Conference on Information Systems}

% Standard ICIS blind-review warning (14pt bold red, as per template)
\newcommand{\submissionwarning}{%
    {\color[HTML]{FF0000}\fontsize{14}{16}\selectfont\bfseries
    <{}<{}<{}Authors and abstracts SHOULD NOT BE in the file that contains the body
    of the paper --- they are added during the submissions process in the review
    system.{}>{}>{}> Once submitted, no changes in paper or authorship are allowed.\par}%
}

%%% Author accumulation (used in final mode) %%%
% \addauthor{Full Name}{Affiliation, Country}{email}
\let\@icisauthors\@empty
\newcommand{\icis@oneauthor}[3]{%
    \begin{tabular}[t]{@{}c@{}}
        {\LARGE\bfseries #1}\\[2pt]%
        {\LARGE #2}\\[2pt]%
        {\normalsize #3}%
    \end{tabular}}
\newcommand{\addauthor}[3]{%
    \ifx\@icisauthors\@empty
        \gdef\@icisauthors{\icis@oneauthor{#1}{#2}{#3}}%
    \else
        \g@addto@macro\@icisauthors{\qquad\icis@oneauthor{#1}{#2}{#3}}%
    \fi}

%%% Title block %%%
\renewcommand{\maketitle}{%
    {\centering
    {\Huge\bfseries\@title\par}%
    \ifx\@researchtype\@empty\else
        {\fontsize{12}{14}\selectfont\itshape\@researchtype\par}%
    \fi
    \if@finalversion
        \ifx\@icisauthors\@empty\else
            \vspace{6pt}\@icisauthors\par%
        \fi
    \fi
    \par}%
    \thispagestyle{plain}%
}

%%% Abstract %%%
% Final mode: ICIS-styled (bold heading, indented italic body)
% Submission mode: silently suppressed (ICIS policy — no abstract in blind review file)
\if@finalversion
    \renewenvironment{abstract}{%
        \begin{center}{\LARGE\bfseries\abstractname}\end{center}%
        \list{}{\setlength{\leftmargin}{0.5in}\setlength{\rightmargin}{0.5in}}%
        \item\relax\itshape}
    {\endlist}
\else
    \renewenvironment{abstract}%
        {\PackageWarning{icis}{Abstract suppressed in submission mode}\setbox\z@\vbox\bgroup}%
        {\egroup}
\fi

%%% Sections (10pt before/after per ICIS spec) %%%
\renewcommand{\section}{\vspace{-\parskip}%
    \@startsection{section}{1}{0pt}{10pt}{5.5pt}{\bfseries\LARGE}}
\renewcommand{\subsection}{\vspace{-\parskip}%
    \@startsection{subsection}{2}{0pt}{10pt}{5.5pt}{\bfseries\large\itshape}}
\renewcommand{\subsubsection}{\vspace{-\parskip}%
    \@startsection{subsubsection}{3}{0pt}{10pt}{5.5pt}{\bfseries}}
\setcounter{secnumdepth}{0}

%%% Header / Footer %%%
\newcommand{\@hffont}{\fontsize{9}{11}\selectfont}
\pagestyle{fancy}
\fancyhf{}
\fancyhead[R]{\@hffont\textit{\@shorttitle}}
\fancyfoot[R]{\@hffont\textit{\@conference}\quad\textbf{\thepage}}
\fancypagestyle{plain}{%
    \fancyhf{}
    \fancyhead[R]{\@hffont\textit{\@shorttitle}}
    \fancyfoot[R]{\@hffont\textit{\@conference}\quad\textbf{\thepage}}
}
\renewcommand{\headrulewidth}{0pt}
\renewcommand{\footrulewidth}{0pt}
