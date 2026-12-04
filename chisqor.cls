% ---------------------------------------------------------------------------
% chisqor.cls — Chisqor Consulting Ltd document class
% Reports, proposals and technical notes in the Chisqor house style.
% Built on article; compiles with pdfLaTeX (Overleaf default) or XeLaTeX.
%
% \documentclass[options]{chisqor}
%
%   style1    (default) Matches the Chisqor Quarto report: teal top strip,
%             navy cover band, navy headings with teal rules, striped tables.
%   style2    Matches the Chisqor PowerPoint template: white cover, teal
%             headings, "Chisqor | #ClearDataClearImpact" footer.
%
%   report | proposal | note   document type label on the cover (default: report)
%   draft                      adds a DRAFT watermark
%   nocover                    simple title block instead of a cover page
% ---------------------------------------------------------------------------
\NeedsTeXFormat{LaTeX2e}
\ProvidesClass{chisqor}[2026/10/02 Chisqor Consulting Ltd document class]

\newcommand{\chisqor@doctype}{Report}
\newif\ifchisqor@draft
\newif\ifchisqor@cover   \chisqor@covertrue
\newif\ifchisqor@styleone \chisqor@styleonetrue
\DeclareOption{style1}{\chisqor@styleonetrue}
\DeclareOption{style2}{\chisqor@styleonefalse}
\DeclareOption{report}{\renewcommand{\chisqor@doctype}{Report}}
\DeclareOption{proposal}{\renewcommand{\chisqor@doctype}{Proposal}}
\DeclareOption{note}{\renewcommand{\chisqor@doctype}{Technical note}}
\DeclareOption{draft}{\chisqor@drafttrue}
\DeclareOption{nocover}{\chisqor@coverfalse}
\DeclareOption*{\PassOptionsToClass{\CurrentOption}{article}}
\ProcessOptions\relax
\LoadClass[11pt, a4paper]{article}

% ----- Packages ---------------------------------------------------------------
\RequirePackage[T1]{fontenc}
\RequirePackage[utf8]{inputenc}
\RequirePackage{tgadventor}                % style 2 headings: Century Gothic look (qag)
\RequirePackage{tgheros}                   % body: Helvetica-like sans, Segoe UI / Arial look (qhv)
\renewcommand{\sfdefault}{qhv}
\renewcommand{\familydefault}{\sfdefault}
\RequirePackage{microtype}
\RequirePackage[a4paper, top=2.6cm, bottom=2.4cm, left=2.2cm, right=2.2cm,
                headheight=1.2cm, headsep=0.6cm, footskip=1.1cm]{geometry}
\RequirePackage[table]{xcolor}
\RequirePackage{graphicx}
\RequirePackage{tikz}
\RequirePackage{fancyhdr}
\RequirePackage{titlesec}
\RequirePackage{titletoc}
\RequirePackage{lastpage}
\RequirePackage{booktabs}
\RequirePackage{array}
\RequirePackage{enumitem}
\RequirePackage[most]{tcolorbox}
\RequirePackage{etoolbox}

% ----- Colours ----------------------------------------------------------------
\definecolor{ChisqorDeepTeal}{HTML}{055F56}   % brand teal (logo outer arc)
\definecolor{ChisqorPPTTeal}{HTML}{0D7377}    % PowerPoint title teal
\definecolor{ChisqorBlue}{HTML}{0070C0}       % PowerPoint note blue
\definecolor{ChisqorNavy}{HTML}{04242F}
\definecolor{ChisqorLogoBlue}{HTML}{0B376C}
\definecolor{ChisqorMist}{HTML}{EAF2F5}
\definecolor{ChisqorGrey}{HTML}{8A99A3}
\definecolor{ChisqorInk}{HTML}{1F2D33}
\definecolor{ChisqorSeafoam}{HTML}{9FD3CB}

% Role colours: what each style uses for accents, headings and sub-headings
\ifchisqor@styleone
  \colorlet{ChisqorTeal}{ChisqorDeepTeal}
  \colorlet{ChisqorHeading}{ChisqorNavy}
  \colorlet{ChisqorSubheading}{ChisqorLogoBlue}
  \colorlet{ChisqorSubsubheading}{ChisqorDeepTeal}
  \colorlet{ChisqorLink}{ChisqorLogoBlue}
\else
  \colorlet{ChisqorTeal}{ChisqorPPTTeal}
  \colorlet{ChisqorHeading}{ChisqorPPTTeal}
  \colorlet{ChisqorSubheading}{ChisqorBlue}
  \colorlet{ChisqorSubsubheading}{ChisqorPPTTeal}
  \colorlet{ChisqorLink}{ChisqorBlue}
\fi

\RequirePackage[font={small}, labelfont={bf, color=ChisqorTeal}]{caption}
\RequirePackage[hidelinks]{hyperref}
\hypersetup{colorlinks=true, linkcolor=ChisqorHeading, urlcolor=ChisqorLink, citecolor=ChisqorTeal}
\color{ChisqorInk}

\ifchisqor@styleone
  \newcommand{\chisqor@headfont}{\fontfamily{qhv}\selectfont}
\else
  \newcommand{\chisqor@headfont}{\fontfamily{qag}\selectfont}
\fi

% ----- Metadata ------------------------------------------------------------------
\newcommand{\chisqor@subtitle}{}
\newcommand{\chisqor@client}{}
\newcommand{\chisqor@reference}{}
\newcommand{\chisqor@confidentiality}{}
\newcommand{\chisqor@version}{}
\newcommand{\chisqor@affiliation}{}
\newcommand{\chisqor@abstract}{}
\newcommand{\chisqor@logo}{figures/chisqor-logo.png}
\newcommand{\subtitle}[1]{\renewcommand{\chisqor@subtitle}{#1}}
\newcommand{\client}[1]{\renewcommand{\chisqor@client}{#1}}
\newcommand{\reference}[1]{\renewcommand{\chisqor@reference}{#1}}
\newcommand{\confidentiality}[1]{\renewcommand{\chisqor@confidentiality}{#1}}
\newcommand{\version}[1]{\renewcommand{\chisqor@version}{#1}}
\newcommand{\affiliation}[1]{\renewcommand{\chisqor@affiliation}{#1}}
\renewcommand{\abstract}[1]{\renewcommand{\chisqor@abstract}{#1}}
\newcommand{\logo}[1]{\renewcommand{\chisqor@logo}{#1}}
\newcommand{\chisqortoday}{\two@digits{\day}-\two@digits{\month}-\the\year}
\date{\chisqortoday}

% ----- Headings -----------------------------------------------------------------------
\setcounter{secnumdepth}{3}
\ifchisqor@styleone
  % Quarto style: navy section titles over a teal rule, blue sub-sections, teal sub-sub-sections
  \titleformat{\section}
    {\chisqor@headfont\Large\bfseries\color{ChisqorHeading}}
    {\thesection}{0.5em}{}[{\color{ChisqorTeal}\vspace{-0.4ex}\titlerule[1.2pt]}]
\else
  % PowerPoint style: teal section titles over a thin teal rule
  \titleformat{\section}
    {\chisqor@headfont\Large\bfseries\color{ChisqorHeading}}
    {\thesection}{0.6em}{}[{\color{ChisqorTeal}\titlerule[0.6pt]}]
\fi
\titleformat{\subsection}
  {\chisqor@headfont\large\bfseries\color{ChisqorSubheading}}{\thesubsection}{0.5em}{}
\titleformat{\subsubsection}
  {\chisqor@headfont\normalsize\bfseries\color{ChisqorSubsubheading}}{\thesubsubsection}{0.5em}{}
\titlespacing*{\section}{0pt}{2.6ex plus .5ex minus .2ex}{1.4ex}
\titlespacing*{\subsection}{0pt}{1.8ex plus .4ex minus .2ex}{0.6ex}

% Table of contents: same heading look as sections
\renewcommand{\contentsname}{\ifchisqor@styleone Table of contents\else Contents\fi}
\ifchisqor@styleone
  \dottedcontents{section}[1.6em]{\addvspace{0.2em}}{1.6em}{0.6pc}
  \dottedcontents{subsection}[3.8em]{}{2.2em}{0.6pc}
\fi
\renewcommand{\tableofcontents}{%
  \section*{\contentsname}\@starttoc{toc}\par\vspace{1em}}

\setlist[itemize,1]{label={\color{ChisqorTeal}\textbullet}, leftmargin=1.4em}
\setlist[itemize,2]{label={\color{ChisqorSubheading}\textendash}}
\setlist[enumerate,1]{label={\color{ChisqorTeal}\bfseries\arabic*.}}
\setlength{\parskip}{0.5em}
\setlength{\parindent}{0pt}

% ----- Header and footer -------------------------------------------------------
\pagestyle{fancy}
\fancyhf{}
\renewcommand{\headrule}{{\color{ChisqorTeal}\hrule height 0.6pt}}
\fancyhead[R]{\includegraphics[height=0.85cm]{\chisqor@logo}}
\ifchisqor@styleone
  \fancyhead[L]{\footnotesize\color{ChisqorNavy}\@title}
  \fancyfoot[L]{\scriptsize\color{ChisqorGrey}Chisqor Consulting Ltd \textperiodcentered\ \textit{Insight. Impact. Innovation.}}
  \fancyfoot[R]{\scriptsize\color{ChisqorGrey}\thepage\ / \pageref*{LastPage}}
  \fancypagestyle{plain}{\fancyhf{}\renewcommand{\headrule}{}%
    \fancyfoot[R]{\scriptsize\color{ChisqorGrey}\thepage\ / \pageref*{LastPage}}}
\else
  \fancyhead[L]{\small\color{ChisqorTeal}\chisqor@headfont\@title}
  \fancyfoot[C]{\scriptsize\color{ChisqorTeal}Chisqor \,|\, \#ClearDataClearImpact}
  \fancyfoot[R]{\scriptsize\color{ChisqorGrey}\thepage\ / \pageref*{LastPage}}
  \fancyfoot[L]{\scriptsize\color{ChisqorGrey}\chisqor@confidentiality}
  \fancypagestyle{plain}{\fancyhf{}\renewcommand{\headrule}{}%
    \fancyfoot[C]{\scriptsize\color{ChisqorTeal}Chisqor \,|\, \#ClearDataClearImpact}}
\fi

% ----- Abstract / summary box ----------------------------------------------------------
\newtcolorbox{chisqorsummary}[1][Abstract]{%
  enhanced, breakable, colback=ChisqorMist, colframe=ChisqorMist, boxrule=0pt, arc=3pt,
  left=10pt, right=10pt, top=8pt, bottom=8pt,
  fonttitle=\bfseries\color{ChisqorNavy}, coltitle=ChisqorNavy, colbacktitle=ChisqorMist,
  title=#1, titlerule=0pt, toptitle=2pt, bottomtitle=0pt}

% ----- Cover pages ------------------------------------------------------------------
\newcommand{\chisqor@authorline}{%
  \textbf{\@author}\ifx\chisqor@affiliation\@empty\else\ --- \chisqor@affiliation\fi}

% Style 1: teal strip, logo, navy band with title, details bottom-left
\newcommand{\chisqor@coverone}{%
  \begin{titlepage}
    \begin{tikzpicture}[remember picture, overlay]
      \fill[ChisqorDeepTeal] (current page.north west) rectangle ([yshift=-0.25cm]current page.north east);
      \node[anchor=north west, inner sep=0] at ([xshift=2.2cm, yshift=-1.9cm]current page.north west)
        {\includegraphics[width=4.2cm]{\chisqor@logo}};
      \fill[ChisqorNavy] ([yshift=-9.9cm]current page.north west) rectangle ([yshift=-16.2cm]current page.north east);
      \node[anchor=west, text width=\textwidth, align=left, inner sep=0, text=white]
        at ([xshift=2.2cm, yshift=-13.05cm]current page.north west) {%
          {\fontsize{26}{31}\selectfont\bfseries\@title\par}
          \ifx\chisqor@subtitle\@empty\else\vspace{1.1em}{\Large\color{ChisqorSeafoam}\chisqor@subtitle\par}\fi
          \ifx\chisqor@client\@empty\else\vspace{1.3em}{\normalsize Prepared for: \textbf{\chisqor@client}\par}\fi};
      \node[anchor=south west, text width=\textwidth, align=left, inner sep=0, text=ChisqorNavy, font=\small]
        at ([xshift=2.2cm, yshift=2.3cm]current page.south west) {%
          \chisqor@authorline\par
          \@date\par
          \ifx\chisqor@reference\@empty\else Reference: \chisqor@reference\par\fi
          \ifx\chisqor@version\@empty\else Version: \chisqor@version\par\fi
          \ifx\chisqor@confidentiality\@empty\else\vspace{0.9em}{\bfseries\color{ChisqorDeepTeal}\MakeUppercase{\chisqor@confidentiality}\par}\fi
          \vspace{1.3em}{\footnotesize\color{ChisqorGrey}Chisqor Consulting Ltd \textperiodcentered\ chisqor.com \textperiodcentered\ info@chisqor.com\par}};
    \end{tikzpicture}
  \end{titlepage}}

% Style 2: white cover matching the PowerPoint title slide
\newcommand{\chisqor@covertwo}{%
  \begin{titlepage}
    \begin{tikzpicture}[remember picture, overlay]
      \node[anchor=north west, inner sep=0] at ([xshift=2.3cm, yshift=-2.2cm]current page.north west)
        {\includegraphics[height=3.2cm]{\chisqor@logo}};
      \node[anchor=north east, inner sep=0, text=ChisqorGrey, font=\small\chisqor@headfont]
        at ([xshift=-2.3cm, yshift=-2.6cm]current page.north east)
        {\MakeUppercase{\chisqor@doctype}};
      \draw[ChisqorTeal, line width=0.8pt]
        ([xshift=2.3cm, yshift=-7.2cm]current page.north west) -- ([xshift=-2.3cm, yshift=-7.2cm]current page.north east);
      \node[anchor=north west, text width=\textwidth, align=left, inner sep=0]
        at ([xshift=2.3cm, yshift=-8.2cm]current page.north west) {%
          {\chisqor@headfont\fontsize{30}{36}\selectfont\bfseries\color{ChisqorTeal}\@title\par}
          \ifx\chisqor@subtitle\@empty\else\vspace{0.8em}{\chisqor@headfont\Large\color{ChisqorNavy}\chisqor@subtitle\par}\fi
          \ifx\chisqor@client\@empty\else\vspace{2.2em}{\large Prepared for: \textbf{\chisqor@client}\par}\fi};
      \node[anchor=south west, text width=\textwidth, align=left, inner sep=0]
        at ([xshift=2.3cm, yshift=3.4cm]current page.south west) {%
          {\large \chisqor@authorline\par}\vspace{0.4em}
          {\normalsize Date: \textbf{\@date}\par}
          \ifx\chisqor@reference\@empty\else{\normalsize Reference: \chisqor@reference\par}\fi
          \ifx\chisqor@version\@empty\else{\normalsize Version: \chisqor@version\par}\fi
          \ifx\chisqor@confidentiality\@empty\else\vspace{0.8em}{\bfseries\color{ChisqorBlue}\MakeUppercase{\chisqor@confidentiality}\par}\fi};
      \node[anchor=south, inner sep=0, text=ChisqorTeal, font=\small]
        at ([yshift=1.6cm]current page.south)
        {Chisqor Consulting Ltd \,|\, \href{https://chisqor.com}{chisqor.com} \,|\, info@chisqor.com};
      \node[anchor=south, inner sep=0, text=ChisqorGrey, font=\footnotesize\itshape]
        at ([yshift=1.1cm]current page.south) {Insight. Impact. Innovation.};
    \end{tikzpicture}
  \end{titlepage}}

\renewcommand{\maketitle}{%
  \ifchisqor@cover
    \ifchisqor@styleone\chisqor@coverone\else\chisqor@covertwo\fi
    \setcounter{page}{1}%
  \else
    \begin{center}
      \includegraphics[height=2cm]{\chisqor@logo}\par\vspace{1em}
      {\chisqor@headfont\LARGE\bfseries\color{ChisqorHeading}\@title\par}
      \ifx\chisqor@subtitle\@empty\else\vspace{0.4em}{\large\color{ChisqorNavy}\chisqor@subtitle\par}\fi
      \vspace{0.8em}{\@author\ \,|\, \@date\par}
    \end{center}\vspace{1em}
  \fi
  \ifx\chisqor@abstract\@empty\else
    \begin{chisqorsummary}[\ifchisqor@styleone Abstract\else Summary\fi]\chisqor@abstract\end{chisqorsummary}
    \vspace{1em}
  \fi}

% ----- Draft watermark ----------------------------------------------------------------
\ifchisqor@draft
  \AddToHook{shipout/background}{%
    \put(0,0){\begin{tikzpicture}[remember picture, overlay]
      \node[rotate=45, text=ChisqorGrey!25, font=\fontsize{90}{90}\selectfont\bfseries]
        at (current page.center) {DRAFT};
    \end{tikzpicture}}}
\fi

% ----- Boxes ---------------------------------------------------------------------------
% \begin{keyfindings} ... \end{keyfindings}
\newtcolorbox{keyfindings}[1][Key findings]{%
  enhanced, breakable, colback=ChisqorMist, colframe=ChisqorTeal,
  boxrule=0pt, leftrule=4pt, arc=0pt, outer arc=0pt,
  left=10pt, right=10pt, top=6pt, bottom=6pt,
  fonttitle=\bfseries, coltitle=\ifchisqor@styleone ChisqorNavy\else ChisqorTeal\fi,
  colbacktitle=ChisqorMist, title=#1, titlerule=0pt}
% \begin{chisqornote}[Title] ... \end{chisqornote}
\ifchisqor@styleone
  \newtcolorbox{chisqornote}[1][Note]{%
    enhanced, breakable, colback=white, colframe=ChisqorLogoBlue!45, boxrule=0.6pt, arc=2pt,
    fonttitle=\bfseries, coltitle=ChisqorLogoBlue, colbacktitle=ChisqorLogoBlue!12,
    title={\textcolor{ChisqorLogoBlue}{\textsf{i}}\ #1}}
\else
  \newtcolorbox{chisqornote}[1][Note]{%
    enhanced, breakable, colback=white, colframe=ChisqorBlue, boxrule=0.6pt, arc=2pt,
    fonttitle=\bfseries, coltitle=white, colbacktitle=ChisqorBlue, title=#1}
\fi

% ----- Tables: navy header row (+ striped body in style 1) --------------------------------
% Header row:  \chisqorheader \chisqorth{Group} & \chisqorth{N} & \chisqorth{\%} \\
\newcommand{\chisqorheader}{\rowcolor{ChisqorNavy}}
\newcommand{\chisqorth}[1]{\textcolor{white}{\textbf{#1}}}
\ifchisqor@styleone
  \AtBeginEnvironment{tabular}{\rowcolors{2}{white}{ChisqorMist}}
\fi

% ----- Closing copyright page ------------------------------------------------------------
\newcommand{\chisqorcopyrightpage}{%
  \clearpage\thispagestyle{plain}
  \vspace*{\fill}
  \noindent\makebox[\textwidth][c]{\includegraphics[height=4.2cm]{\chisqor@logo}}\par
  \vspace{1.5em}
  {\large\bfseries\color{\ifchisqor@styleone ChisqorNavy\else ChisqorBlue\fi}Copyright \textcopyright\ Chisqor, \the\year\par}\medskip
  {\ttfamily\small\frenchspacing
  All property rights and copyright are reserved.\par\smallskip
  This document contains proprietary data, information, and materials developed by Chisqor for
  dedicated use only and may not be communicated, copied, reproduced, distributed, published, or
  cited, in whole or in part, without the prior written consent of Chisqor. Where explicit written
  permission has been granted, appropriate attribution must be included, followed by ``by courtesy
  of Chisqor''.\par\smallskip
  Any unauthorized use or infringement of these materials may give rise to legal action and claims
  for damages, without prejudice to any other rights of Chisqor, including rights relating to
  patents, trademarks, or other forms of intellectual property protection.\par}
  \vspace*{\fill}}

\endinput
