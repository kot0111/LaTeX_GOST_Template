% !TeX program  = xelatex
% !TeX encoding = UTF-8
% !TeX root     = diploma.tex
\NeedsTeXFormat{LaTeX2e}
\ProvidesClass{include/gost}[2025/03/27 kot0111 student work]

\DeclareOption*{\PassOptionsToClass{\CurrentOption}{extarticle}}
\ProcessOptions\relax

\LoadClass{extarticle}
\RequirePackage[a4paper,left=30mm, right=15mm, top=20mm, bottom=20mm]{geometry} % Настройка полей
\renewcommand{\baselinestretch}{1.45}
% \linespread{1.45}
% \RequirePackage{setspace}
% \onehalfspacing

\emergencystretch=30pt 

\RequirePackage{expl3}
% \ExplSyntaxOn
% % ... ваш код ...
% \ExplSyntaxOff


\RequirePackage{hyperref}
\hypersetup{hidelinks}

\RequirePackage{pdfpages} % Добавляет возможность вставить pdf в документ
\RequirePackage{icomma} % Позваляет использовать , в чеслах вместо .
\RequirePackage{cmap} % Добавляет возможность корректно копировать текст из pdf

\RequirePackage{fontspec} % Установка шрифта
\setmainfont{Times New Roman}
% \setmonofont{Courier New}
% \setsansfont{Arial}

\RequirePackage[english,russian]{babel}
\addto{\captionsrussian}{
    \renewcommand{\contentsname}{  \centerline{\normalsize Оглавление}\vspace{-2em}} % Замена слова Содержание на Оглавление
} % Определение настроек, которые включаются только для документов на русском языке

% Отступ в первом абзаце
\RequirePackage{indentfirst} % Добавление красной строки
\setlength{\parindent}{1.25cm}
\setlength{\parskip}{0pt}

\righthyphenmin=2 % Разрешить переносить слоги в 2 буквы (стандартное значение 3)

% \RequirePackage{tocloft}
% \renewcommand{\cftsecfont}{}
% \renewcommand{\cftsecpagefont}{\normalfont}

% Настройка отображения разделов в оглавлении
\RequirePackage{titletoc}
\dottedcontents{section}[1em]{}{1em}{0.7pc}
\dottedcontents{subsection}[3em]{}{2em}{0.7pc}
\dottedcontents{subsubsection}[5em]{}{3em}{0.7pc}

% Настройка форматирования разделов
\RequirePackage{titlesec}
\titleformat{\section}[hang]{\centering\bfseries}{\thesection}{1em}{}
\titleformat{\subsection}[block]{\centering\bfseries}{\thesubsection}{1em}{}
\titleformat{\subsubsection}[block]{\centering\itshape\bfseries}{\thesubsubsection}{1em}{}
\titlespacing{\section}{0pt}{\baselineskip}{\baselineskip}
\titlespacing{\subsection}{0pt}{\baselineskip}{\baselineskip}
\titlespacing{\subsubsection}{0pt}{\baselineskip}{\baselineskip}


% настройка списков
\RequirePackage{enumitem}
\setlist{nosep, topsep=-\parskip, align=left, leftmargin=0cm, itemindent=2.05cm, labelsep=0.3cm, labelwidth=0.5cm}

% подсчет объектов для реферата
\RequirePackage{lastpage}
\RequirePackage{totcount}

\newcounter{tottables}
\newcounter{totpics}
\newtotcounter{citnum}
\newcounter{tpwa}

\regtotcounter{totpics}
\regtotcounter{tottables}
\regtotcounter{tpwa}

\regtotcounter{citnum}
\setcounter{citnum}{-1}

\def\oldincludegraphics{} \let\oldincludegraphics=\includegraphics
\def\includegraphics{\stepcounter{totpics}\oldincludegraphics}

\def\oldtable{} \let\oldtable=\table
\def\table{\stepcounter{tottables}\oldtable}

% нумерация списка литературы
\RequirePackage[square,numbers,sort&compress]{natbib}
\renewcommand{\bibnumfmt}[1]{#1.\hfill \stepcounter{citnum}}

\RequirePackage{minted} % Вставка красивого кода в файл, требует выполнения "pip install pygments"
\usemintedstyle{colorful}

\RequirePackage{amsmath,amssymb,amsthm} % Пакеты математики, базовая база


% Включаем нумерацию по разделам, гост допускает сквозную нумерацию
\makeatletter
\renewcommand{\thefigure}{%
  \ifnum\value{section}=0
    \@arabic\c@figure%
  \else
    \thesection.\@arabic\c@figure%
  \fi}
\renewcommand{\thetable}{%
  \ifnum\value{section}=0
    \@arabic\c@table
  \else
    \thesection.\@arabic\c@table
  \fi}
\renewcommand{\theequation}{\thesection.\@arabic\c@equation}

\@addtoreset{figure}{section}
\@addtoreset{table}{section}
\@addtoreset{equation}{section}
\makeatother

\RequirePackage{caption} % Пакет для настройки подписей к картинкам и таблицам
\DeclareCaptionLabelSeparator{defffis}{ ~---~ } %Разделитель
\captionsetup[figure]{justification=centering, labelsep=defffis, format=plain, font={normal,stretch=1.0}} %Подпись рис. центр
\captionsetup[table]{justification=raggedright, labelsep=defffis, format=plain, singlelinecheck=false, font={normal,stretch=1.0}} %Подпись табл. слева
\DeclareCaptionLabelFormat{gostfigure}{Рисунок #2}
\captionsetup[figure]{labelformat=gostfigure}
\DeclareCaptionLabelFormat{gosttable}{Таблица #2}
\captionsetup[table]{labelformat=gosttable}

\RequirePackage{mathtext} % Кириллица в формулах
% \RequirePackage{gensymb} % Некоторые символы по типу градусов и т.п.
\RequirePackage{upgreek} % Еще чут-чуть символов
\RequirePackage{euscript} % Изменение шрифта формул
\RequirePackage{mathrsfs} % Изменение шрифта формул

\usepackage[normalem]{ulem}
\RequirePackage{tabularx}
\RequirePackage{wrapfig} % Картинки с обтеканием

\def\bib{
    \renewcommand{\refname}{Список использованных источников}
    \addcontentsline{toc}{section}{\refname}
    \bibliographystyle{include/gost780u_edu}
    \bibliography{include/lib.bib}
    \setcounter{tpwa}{\value{page}}%
}

\def\autotag{\stepcounter{equation}\tag{\theequation}}

\makeatletter
    \newcommand{\printauthor}{\@author}
    \newcommand{\printtitle}{\@title}

    \newcommand{\supervisor}[1]{\gdef\@supervisor{#1}}
    \newcommand{\printsupervisor}{\@supervisor}
    \newcommand{\supervisorreg}[1]{\gdef\@supervisorreg{#1}}
    \newcommand{\printsupervisorreg}{\@supervisorreg}
    \supervisor{}
    \supervisorreg{}

    \newcommand{\advisor}[1]{\gdef\@advisor{#1}}
    \newcommand{\printadvisor}{\@advisor}
    \newcommand{\advisorreg}[1]{\gdef\@advisorreg{#1}}
    \newcommand{\printadvisorreg}{\@advisorreg}
    \advisor{}
    \advisorreg{}


    \newcounter{appsection}
    \def\mainlastpagelabel{}

    \newcommand{\appendixsection}[2][\@empty]{%

        \dottedcontents{section}[0em]{}{0em}{0.7pc}

        \refstepcounter{appsection}%

        \ifx#1\@empty
        \section*{Приложение \Asbuk{appsection} \\ #2}%
        \addcontentsline{toc}{section}{Приложение \Asbuk{appsection} #2}%
        \else
        \section*{Приложение \Asbuk{appsection} \\ \textmd{#1} \\ #2}%
        \addcontentsline{toc}{section}{Приложение \Asbuk{appsection} #1 #2}%
        \fi

        \renewcommand{\thefigure}{\Asbuk{appsection}.\arabic{figure}}%
        \renewcommand{\thetable}{\Asbuk{appsection}.\arabic{table}}%
        \renewcommand{\theequation}{\Asbuk{appsection}.\arabic{equation}}%
        \setcounter{figure}{0}%
        \setcounter{table}{0}%
        \setcounter{equation}{0}%
    }

\makeatother



