% business.cls — LaTeX rebuild of the "Business CV" Word template.
% Compile with LuaLaTeX (needed for the Public Sans variable font).
%
% Colour options: navy (default), blue, black, burgundy, green, orange
%   \documentclass[green]{business}
\NeedsTeXFormat{LaTeX2e}
\ProvidesClass{business}[2026/11/19 Business CV template]

% ---------- colour variants (taken from the six .docx files) ----------
\def\cv@accent{213C92}\def\cv@accentlight{6477B3}
\DeclareOption{navy}    {\def\cv@accent{213C92}\def\cv@accentlight{6477B3}}
\DeclareOption{blue}    {\def\cv@accent{1588CF}\def\cv@accentlight{5BACDD}}
\DeclareOption{black}   {\def\cv@accent{525252}\def\cv@accentlight{868686}}
\DeclareOption{burgundy}{\def\cv@accent{81311A}\def\cv@accentlight{A76F5F}}
\DeclareOption{green}   {\def\cv@accent{226143}\def\cv@accentlight{64907B}}
\DeclareOption{orange}  {\def\cv@accent{A96B15}\def\cv@accentlight{C3975B}}
\DeclareOption*{\PassOptionsToClass{\CurrentOption}{article}}
\ProcessOptions\relax
\LoadClass[10pt]{article}

\RequirePackage{iftex}
\ifLuaTeX\else
  \ClassError{business}{Compile with LuaLaTeX}{Run lualatex (or latexmk) instead.}
\fi

\RequirePackage[letterpaper,top=0.35in,bottom=0.35in,left=0.5in,right=0.5in]{geometry}
\RequirePackage{xcolor}
\RequirePackage{fontspec}
\RequirePackage{fontawesome5}
\RequirePackage{tikz}
\RequirePackage{enumitem}
\RequirePackage{tabularx}
\RequirePackage{needspace}
\RequirePackage[hidelinks]{hyperref}

% ---------- colours ----------
\definecolor{accent}{HTML}{\cv@accent}
\definecolor{accentlight}{HTML}{\cv@accentlight}
\definecolor{ink}{HTML}{24272E}       % titles
\definecolor{body}{HTML}{52575E}      % body text
\definecolor{contact}{HTML}{3B3E45}   % header contact text
\definecolor{muted}{HTML}{7F7F7F}     % section headings, dates
\definecolor{rule}{HTML}{DBDFE5}      % hairlines

% ---------- fonts ----------
% Body: Public Sans (variable font shipped with the template, in fonts/ at
% the project root — documents are compiled from the root)
\def\cv@fontpath{fonts/}
\setmainfont{PublicSans-VariableFont_wght.ttf}[
  Path=\cv@fontpath,
  Renderer=HarfBuzz,
  RawFeature={axis={wght=400}},
  BoldFont=PublicSans-VariableFont_wght.ttf,
  BoldFeatures={RawFeature={axis={wght=650}}},
  ItalicFont=PublicSans-Italic-VariableFont_wght.ttf,
  ItalicFeatures={RawFeature={axis={wght=400}}},
  BoldItalicFont=PublicSans-Italic-VariableFont_wght.ttf,
  BoldItalicFeatures={RawFeature={axis={wght=650}}},
]
\newfontfamily\mediumfont{PublicSans-VariableFont_wght.ttf}[
  Path=\cv@fontpath, Renderer=HarfBuzz, RawFeature={axis={wght=500}},
  BoldFont=PublicSans-VariableFont_wght.ttf,
  BoldFeatures={RawFeature={axis={wght=700}}}]
% Headings: Raleway (ships with MiKTeX/TeX Live as the `raleway` package)
\newfontfamily\namebold{Raleway-Bold.otf}
\newfontfamily\namelight{Raleway-Light.otf}
\newfontfamily\headingfont{Raleway-Bold.otf}[LetterSpace=18]

\linespread{1.03}
\color{body}
\pagestyle{empty}
\setlength{\parindent}{0pt}
\setlength{\parskip}{0pt}
\raggedright

% ---------- header ----------
\newcommand*{\cv@first}{}\newcommand*{\cv@last}{}\newcommand*{\cv@tagline}{}
\newcommand*{\name}[2]{\def\cv@first{#1}\def\cv@last{#2}}
\newcommand*{\tagline}[1]{\def\cv@tagline{#1}}

\newcommand*{\cv@contacts}{}
\newif\ifcv@firstcontact \cv@firstcontacttrue
% \contact{icon}{text}{url}  — url may be empty
\newcommand{\contact}[3]{%
  \g@addto@macro\cv@contacts{\cv@contactrow{#1}{#2}{#3}}}
\newcommand{\cv@icon}[1]{%
  \tikz[baseline=(i.base)]\node[circle,draw=accent,line width=0.85pt,
    inner sep=0pt,minimum size=1.35em,text=accent,font=\scriptsize](i){#1};}
\newcommand{\cv@contactrow}[3]{%
  \ifcv@firstcontact\global\cv@firstcontactfalse
  \else\par\vspace{0.3em}{\color{rule}\hrule height 0.6pt}\vspace{0.3em}\fi
  \hfill{\fontsize{9.5}{12}\selectfont\color{contact}%
    \if\relax\detokenize{#3}\relax #2\else\href{#3}{#2}\fi}%
  \hspace{0.45em}\cv@icon{#1}\par}

\newcommand{\makeheader}{%
  \begin{minipage}[c]{0.6\textwidth}
    {\fontsize{28}{30}\selectfont\color{accent}%
      {\namebold\MakeUppercase{\cv@first}}\hspace{0.25em}{\namelight\MakeUppercase{\cv@last}}}\par
    \vspace{0.2em}
    {\mediumfont\fontsize{12}{14}\selectfont\color{ink}\cv@tagline}
  \end{minipage}\hfill
  \begin{minipage}[c]{0.36\textwidth}
    \cv@contacts
  \end{minipage}\par
  \vspace{0.1em}}

% ---------- sections ----------
% A heading reserves room for itself plus the first entry line, so the first
% entry after a heading skips its own Needspace (which would allow a break).
\newif\ifcv@afterhead
\newcommand{\cvsection}[1]{%
  \par\addvspace{0.75em}\Needspace{3.5\baselineskip}%
  {\headingfont\fontsize{12}{14}\selectfont\color{muted}\MakeUppercase{#1}}\par
  \nopagebreak\vspace{0.1em}%
  \makebox[0pt][l]{\color{accent}\rule[1.4pt]{0.55in}{2.6pt}}%
  {\color{rule}\rule{\linewidth}{0.6pt}}\par\nopagebreak
  \vspace{0.2em}\global\cv@afterheadtrue}

% \cventry{role}{organisation}{location}{dates}
\newcommand{\cventry}[4]{%
  \par\addvspace{0.5em}%
  \ifcv@afterhead\nopagebreak\global\cv@afterheadfalse
  \else\Needspace{2.2\baselineskip}\fi
  {\mediumfont\fontsize{11}{14}\selectfont\color{ink}#1}\hfill
  {\fontsize{9.5}{12}\selectfont
    {\color{accentlight}#2}{\color{muted}\if\relax\detokenize{#3}\relax\else, #3\fi
    \if\relax\detokenize{#4}\relax\else\ \textbar\ #4\fi}}\par
  \vspace{0.2em}}

% grey sub-line under an entry (advisor, department, …)
\newcommand{\cvsub}[1]{{\fontsize{9.5}{12.5}\selectfont #1}\par\vspace{0.05em}}
\newcommand{\cvlabel}[1]{{\color{ink}#1}}

% bullet list
\newlist{cvitems}{itemize}{1}
\setlist[cvitems]{label={\tikz[baseline=-0.6ex]\fill[accentlight](0,0)circle(1.3pt);},
  leftmargin=1.5em,labelsep=0.6em,topsep=0.2em,itemsep=0.05em,parsep=0pt,
  before=\fontsize{9.5}{12.5}\selectfont}

% \cvpub{title}{authors}{venue}{date}
\newcommand{\cvpub}[4]{%
  \par\addvspace{0.45em}%
  \begin{tabular*}{\linewidth}{@{}p{0.84\linewidth}@{\extracolsep{\fill}}r@{}}
    \leavevmode\raggedright\mediumfont\fontsize{10.5}{13.5}\selectfont\color{ink}#1 &
    \leavevmode\fontsize{9.5}{12}\selectfont\color{muted}#4
  \end{tabular*}\par
  \vspace{0.05em}%
  {\fontsize{9.5}{13}\selectfont #2}\par
  {\fontsize{9.5}{13}\selectfont\color{accentlight}#3}\par}

% \cvaward{title}{detail}{date}
\newcommand{\cvaward}[3]{%
  \par\addvspace{0.6em}%
  {\mediumfont\fontsize{10.5}{14}\selectfont\color{ink}#1}\hfill
  {\fontsize{9.5}{12}\selectfont\color{muted}#3}\par
  \if\relax\detokenize{#2}\relax\else{\fontsize{9.5}{13}\selectfont #2}\par\fi}

% skills: \begin{cvskills} \cvskill{label}{items} ... \end{cvskills}
\newenvironment{cvskills}
  {\par\vspace{0.4em}\fontsize{9.5}{13}\selectfont
   \tabularx{\linewidth}{@{}>{\mediumfont\color{ink}}l@{\hspace{1.2em}}X@{}}}
  {\endtabularx\par}
\newcommand{\cvskill}[2]{#1 & #2\\[0.25em]}

% keyword emphasis inside bullets
\newcommand{\kw}[1]{{\mediumfont\bfseries\color{ink}#1}}

\endinput
