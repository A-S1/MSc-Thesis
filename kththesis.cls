%% forked from https://gits-15.sys.kth.se/giampi/kthlatex kthlatex-0.2rc4 on 2020-02-13
\NeedsTeXFormat{LaTeX2e}
\ProvidesClass{kththesis}[2025/05/25 KTH Thesis formatting]

\newif\ifdigitaloutput
\DeclareOption{digitaloutput}{\digitaloutputtrue}

% Add optional nomenclature pages following glossary
\newif\ifnomenclature
\DeclareOption{nomenclature}{\nomenclaturetrue}
\nomenclaturefalse

\newif\ifinswedish
\DeclareOption{english}{}
\DeclareOption{swedish}{\inswedishtrue}

\newif\ifgfivepaper
\DeclareOption{a4paper}{}
\DeclareOption{g5paper}{\gfivepapertrue}

% options for bachelor or master thesis - not currently used
\newif\ifbachelor
\DeclareOption{bachelor}{\bachelortrue}
\DeclareOption{master}{}

\newif\ifbiblatex
\DeclareOption{bibtex}{}
\DeclareOption{biblatex}{\biblatextrue}

\newif\ifkth@includeExtraAbstracts \kth@includeExtraAbstractsfalse % Default to false
\DeclareOption{includeExtraAbstracts}{\kth@includeExtraAbstractstrue}

%% Send any unknown option to the report class
\DeclareOption*{\PassOptionsToClass{\CurrentOption}{report}}

\ProcessOptions\relax

% Some macros to make access to the options easier
\let\ifCLASSOPTIONincludeExtraAbstracts\ifkth@includeExtraAbstracts

\ifgfivepaper
  \LoadClass[10pt]{report}
\else
  \LoadClass[12pt]{report}
\fi

% to do string comparison
\usepackage{xstring}

%% Load other packages
\usepackage{comment}

\ifxeorlua
  \RequirePackage{polyglossia}
  \ifinswedish
    \setmainlanguage{swedish}
    \setotherlanguage[variant=us]{english}
    \setotherlanguage[variant=french, frenchpart=false]{french}
    \setotherlanguage[variant=spanish]{spanish}
    %\setotherlanguages{italian,norsk,german,danish,dutch,estonian}
        \setotherlanguage[variant=monotonic]{greek}
    \setotherlanguage[numerals=western]{hindi}
    \setotherlanguage[numerals=arabic, forceheadingpunctuation=false]{russian}
    \setotherlanguage[variant=simplified]{chinese} % numerals=arabic

    \setotherlanguages{italian,norsk,german,danish,dutch,estonian, finnish}

  \else
    \setmainlanguage[variant=us]{english}
    \setotherlanguage[variant=french, frenchpart=false]{french}
    \setotherlanguage[variant=spanish]{spanish}
    \setotherlanguage[variant=bokmal]{norwegian}
    \setotherlanguage[variant=german, spelling=new]{german}
    \setotherlanguage[variant=monotonic]{greek}
    \setotherlanguage[numerals=western]{hindi}
    \setotherlanguage[numerals=arabic, forceheadingpunctuation=false]{russian}
    \setotherlanguage[variant=simplified]{chinese} % numerals=arabic
    
    %\setotherlanguages{swedish,italian,danish,dutch,estonian}
    \setotherlanguages{swedish,italian,danish,dutch,estonian, finnish}
    %\setotherlanguage{swedish}
  \fi
\else
  \RequirePackage[utf8]{inputenc}
  \ifinswedish
    % can replace USenglish with UKenglish if desired
    \RequirePackage[main=swedish,english,french,spanish,italian,norsk,ngerman,danish,dutch,estonian]{babel}
  \else
    % can replace USenglish with UKenglish if desired
    \RequirePackage[main=english,swedish,french,spanish,italian,norsk,ngerman,danish,dutch,estonian]{babel}
  \fi
\fi

\ifgfivepaper
\RequirePackage[paperwidth=169mm,paperheight=239mm,twoside,
  top=30mm,bottom=30mm,inner=36mm,outer=18mm,
  headsep=10mm,headheight=5mm]{geometry} % Set paper and contents dimensions
\else
\RequirePackage[a4paper,twoside,
  top=37mm,bottom=50mm,inner=45mm,outer=35mm,
  headsep=15mm,headheight=6mm,footskip=25mm]{geometry} % Set paper and contents dimensions
\fi
\RequirePackage{fancyhdr} % Take control of headers and footers
%\RequirePackage{emptypage} % Supress page numbers on otherwise empty pages

\RequirePackage{pdfpages} % Used to include the preformatted KTH cover pages

\RequirePackage{titlesec} % Redefine the appearance of headers
% === Patch to circumvent a bug in the titlesec package version 2.10.1
\@ifpackagelater{titlesec}{2016/03/21}{%
 % Package titlesec is on version 2.10.2 or higher, nothing to do %
}{%
 % Check if package titlesec is on version 2.10.1 %
 \@ifpackagelater{titlesec}{2016/03/15}{%
  % Package titlesec on version 2.10.1, patch accordingly %
  \RequirePackage{etoolbox}%
  \patchcmd{\ttlh@hang}{\parindent\z@}{\parindent\z@\leavevmode}{}{}%
  \patchcmd{\ttlh@hang}{\noindent}{}{}{}%
 }{%
  % Package titlsecon is on version 2.10.0 or lower, nothing to do %
 }%
}
% === End of titlesec patch

\ifxeorlua
  \RequirePackage{fontspec}
  \defaultfontfeatures{Ligatures={TeX}} % This enables TeX style ligatures such as ---, '', ``, and so on
  \setmainfont{TeX Gyre Termes}  %% Times like font
  \setsansfont{TeX Gyre Heros}   %% Helvetica like font
  \setmonofont{TeX Gyre Cursor}  %% Courier like font
  \newfontfamily\pageNumberFont{TeX Gyre Termes}
  \usepackage{mathtools}
  \usepackage[warnings-off={mathtools-colon,mathtools-overbracket}]{unicode-math}
  % Choose a math font
  % The [version=bold, FakeBold=1.2] is to avoid warnings about lack of bold font
  \setmathfont{TeX Gyre Pagella Math}[version=normal]
  \setmathfont{TeX Gyre Pagella Math}[version=bold, BoldFeatures={FakeBold=1.5}]
  %\setmathfont{TeX Gyre Pagella Math}
  %\setmathfont{STIX Two Math}[version=bold, FakeBold=1.2] %% a font for math - even more glyphs
  %\setmathfont{STIX Two Math}[BoldFeatures={FakeBold=1.5}]
  \newfontfamily\mystixtextfont{STIX Two Text}
  \newfontfamily\greekfont[Script=Greek]{Noto Serif}
  \newfontfamily\hindifont[Script=Devanagari]{Noto Sans Devanagari}
  \newfontfamily\russianfont[Script=Cyrillic]{Noto Serif}
  \newfontfamily\cjkfont[Script=CJK]{Noto Sans Mono CJK SC}
  
\else
  \RequirePackage[T1]{fontenc}
  \RequirePackage{tgtermes}
  \RequirePackage{tgheros}
  \RequirePackage{tgcursor}
\fi

% Set up the header and footer for plain style pages
\fancypagestyle{plain}{%
\fancyhf{}% clear all header and footer fields
\fancyfoot[C]{\pageNumberFont\small\selectfont\thepage}
\renewcommand{\headrulewidth}{0pt}%
\renewcommand{\footrulewidth}{0pt}%
}
% Set up the header and footer
\fancyhead{}
%\fancyhead[RO]{\sffamily\small\leftmark\thinspace|\thinspace\thepage}
%\fancyhead[LE]{\sffamily\small\thepage\thinspace|\thinspace\leftmark}
% Without conversion to uppercase
% Note that we need to switch to the familydefault for the page numbers
\fancyhead[RO]{{\sffamily\small\nouppercase\leftmark\thinspace|\thinspace}{\pageNumberFont\small\selectfont\thepage}}
\fancyhead[LE]{{\pageNumberFont\small\selectfont\thepage}{\sffamily\small\thinspace|\thinspace\nouppercase\leftmark}}
\fancyfoot{}
\renewcommand{\headrulewidth}{0pt}
\pagestyle{fancy}


% Add 5% extra linespacing
\linespread{1.05}

% Set the proper format for the headers
\titleformat{\chapter}[display]
  {\normalfont\sffamily\huge\bfseries}
  {\chaptertitlename\ \thechapter}{20pt}{\Huge}
\titleformat{\section}
  {\normalfont\sffamily\Large\bfseries}
  {\thesection}{1em}{}
\titleformat{\subsection}
  {\normalfont\sffamily\large\bfseries}
  {\thesubsection}{1em}{}
\titleformat{\subsubsection}
  {\normalfont\sffamily\normalsize\bfseries}
  {\thesubsubsection}{1em}{}

\renewenvironment{abstract}{\section*{\abstractname}}

%% Macros from the package phfnote
% \phfnoteSaveDefs{〈identifier〉}{〈list of macro names〉} saves the current definitions of the given list of macros under the identifier. The list of macros is specified as a comma-separated list of macro names. Note that there cannot be spaces after the commas in the list.

\def\phfnoteSaveDefs#1#2{%
  \csgdef{phfnote@restoredefs@#1}{}%
  \def\@tmpa{#2}%
  \@for\next:=\@tmpa\do{%
    \global\csletcs{phfnote@restoredefs@#1@\next}{\next}%
    \expandafter\xappto\csname phfnote@restoredefs@#1\endcsname{%
      \noexpand\csletcs{\next}{phfnote@restoredefs@#1@\next}%
    }%
  }%
}

% \phfnoteRestoreDef{〈identifier〉} - restores the saved macros
\def\phfnoteRestoreDefs#1{%
  \ifcsname phfnote@restoredefs@#1\endcsname%
    \csname phfnote@restoredefs@#1\endcsname%
  \else%
    \PackageError{phfnote}{\string\phfnoteRestoreDefs: no such
      definitions stored (#1)}{}
  \fi%
}

%% To give warnings about the use of citations, we set a hook before the abstract and one after it
%% The first saves the definition of \cite and sets up a warning while the second hook restores it
\BeforeBeginEnvironment{abstract}{\phfnoteSaveDefs{origcmds}{cite,ref,Cref,cref}%
\renewcommand{\cite}[1]{{\NotoSansFont \textcolor{red}{⁉\uuline{cite}⁉}}\PackageWarning{kththesis}{attempt to use cite command in an abstract}}%
\renewcommand{\ref}[1]{{\NotoSansFont \textcolor{red}{⁉\uuline{ref}⁉}}\PackageWarning{kththesis}{attempt to use ref command in an abstract}}%
\renewcommand{\Cref}[1]{{\NotoSansFont \textcolor{red}{⁉\uuline{Cref}⁉}}\PackageWarning{kththesis}{attempt to use Cref command in an abstract}}%
\renewcommand{\cref}[1]{{\NotoSansFont \textcolor{red}{⁉\uuline{cref}⁉}}\PackageWarning{kththesis}{attempt to use cref command in an abstract}}%
}

\AfterEndEnvironment{abstract}{\phfnoteRestoreDefs{origcmds}}

% Turn off autodot - although it might be used at the end of headings in Russian
\newcommand{\autodot}{}

\newcommand{\keywordHeading}[1]{\subsection*{#1}}

% Define commands for setting the user definable parts of the title page

\let\@subtitle\@empty
\newcommand{\subtitle}[1]{\def\@subtitle{#1}}
\let\@alttitle\@empty
\newcommand{\alttitle}[1]{\def\@alttitle{#1}}
\let\@altsubtitle\@empty
\newcommand{\altsubtitle}[1]{\def\@altsubtitle{#1}}
\let\@hostcompany\@empty
\newcommand{\hostcompany}[1]{\def\@hostcompany{#1}}
\let\@hostorganization\@empty
\newcommand{\hostorganization}[1]{\def\@hostorganization{#1}}

\let\@school\@empty
\newcommand{\school}[1]{\def\@school{#1}}

% First author's information
\let\@authorsLastname\@empty
\newcommand{\authorsLastname}[1]{\def\@authorsLastname{#1}}
\let\@authorsFirstname\@empty
\newcommand{\authorsFirstname}[1]{\def\@authorsFirstname{#1}}
\let\@email\@empty
\newcommand{\email}[1]{\def\@email{#1}}
\let\@kthid\@empty
\newcommand{\kthid}[1]{\def\@kthid{#1}}
%\let\@orcid\@empty
%\newcommand{\orcid}[1]{\def\@orcid{#1}}
\let\@authorsSchool\@empty
\newcommand{\authorsSchool}[1]{\def\@authorsSchool{#1}}
\let\@authorsDepartment\@empty
\newcommand{\authorsDepartment}[1]{\def\@authorsDepartment{#1}}
% Information about the city and country for the acknowledgement
\let\@authorCity\@empty
\newcommand{\authorCity}[1]{\def\@authorCity{#1}}
\let\@authorCountry\@empty
\newcommand{\authorCountry}[1]{\def\@authorCountry{#1}}
\let\@authorCityCountryDate\@empty
% Define the command so that if a date is not specified it will not output the comma; it only outputs the comma if there is a date.
\ExplSyntaxOn
\cs_set_eq:NN  \IfEmptyTF  \tl_if_blank:nTF
\ExplSyntaxOff
\NewDocumentCommand{\authorCityCountryDate}{m}{
\def\@authorCityCountryDate{\ifx\@authorCity\@empty%
    Stockholm%
    \else%
    \ifx\@authorCountry\@empty%
    \@authorCity%
    \else%
    \@authorCity, \@authorCountry%
    \fi%
    \fi%
    \IfEmptyTF{#1}{}{, #1}%
    }%
}
\authorCityCountryDate{\MONTH\enspace\the\year} % default month and year for the acknowledgement signature

% Second author's information
\let\@secondAuthorsLastname\@empty
\newcommand{\secondAuthorsLastname}[1]{\def\@secondAuthorsLastname{#1}}
\let\@secondAuthorsFirstname\@empty
\newcommand{\secondAuthorsFirstname}[1]{\def\@secondAuthorsFirstname{#1}}
\let\@secondemail\@empty
\newcommand{\secondemail}[1]{\def\@secondemail{#1}}
\let\@secondkthid\@empty
\newcommand{\secondkthid}[1]{\def\@secondkthid{#1}}
%\let\@secondorcid\@empty
%\newcommand{\secondorcid}[1]{\def\@secondorcid{#1}}
\let\@secondAuthorsSchool\@empty
\newcommand{\secondAuthorsSchool}[1]{\def\@secondAuthorsSchool{#1}}
\let\@secondAuthorsDepartment\@empty
\newcommand{\secondAuthorsDepartment}[1]{\def\@secondAuthorsDepartment{#1}}
% Information about the city and country for the acknowledgement
\let\@secondAuthorCity\@empty
\newcommand{\secondAuthorCity}[1]{\def\@secondAuthorCity{#1}}
\let\@secondAuthorCountry\@empty
\newcommand{\secondAuthorCountry}[1]{\def\@secondAuthorCountry{#1}}
\let\@secondAuthorCityCountryDate\@empty
% Define the command so if a date is not specified it will not output the comma; it only outputs the comma if there is a date.
\NewDocumentCommand{\secondAuthorCityCountryDate}{m}{
\def\@secondAuthorCityCountryDate{\ifx\@secondAuthorCity\@empty%
    Stockholm%
    \else%
    \ifx\@secondAuthorCountry\@empty%
    \@secondAuthorCity%
    \else%
    \@secondAuthorCity, \@secondAuthorCountry%
    \fi%
    \fi%
    \IfEmptyTF{#1}{}{, #1}%%
    }%
}

\let\@supervisorAsLastname\@empty
\newcommand{\supervisorAsLastname}[1]{\def\@supervisorAsLastname{#1}}
\let\@supervisorAsFirstname\@empty
\newcommand{\supervisorAsFirstname}[1]{\def\@supervisorAsFirstname{#1}}
\let\@supervisorAsEmail\@empty
\newcommand{\supervisorAsEmail}[1]{\def\@supervisorAsEmail{#1}}
\let\@supervisorAsKTHID\@empty
\newcommand{\supervisorAsKTHID}[1]{\def\@supervisorAsKTHID{#1}}
\let\@supervisorAsOrganization\@empty
\newcommand{\supervisorAsOrganization}[1]{\def\@supervisorAsOrganization{#1}}
\let\@supervisorAsSchool\@empty
\newcommand{\supervisorAsSchool}[1]{\def\@supervisorAsSchool{#1}}
\let\@supervisorAsDepartment\@empty
\newcommand{\supervisorAsDepartment}[1]{\def\@supervisorAsDepartment{#1}}

\let\@supervisorBsLastname\@empty
\newcommand{\supervisorBsLastname}[1]{\def\@supervisorBsLastname{#1}}
\let\@supervisorBsFirstname\@empty
\newcommand{\supervisorBsFirstname}[1]{\def\@supervisorBsFirstname{#1}}
\let\@supervisorBsEmail\@empty
\newcommand{\supervisorBsEmail}[1]{\def\@supervisorBsEmail{#1}}
\let\@supervisorBsKTHID\@empty
\newcommand{\supervisorBsKTHID}[1]{\def\@supervisorBsKTHID{#1}}
\let\@supervisorBsOrganization\@empty
\newcommand{\supervisorBsOrganization}[1]{\def\@supervisorBsOrganization{#1}}
\let\@supervisorBsSchool\@empty
\newcommand{\supervisorBsSchool}[1]{\def\@supervisorBsSchool{#1}}
\let\@supervisorBsDepartment\@empty
\newcommand{\supervisorBsDepartment}[1]{\def\@supervisorBsDepartment{#1}}

\let\@supervisorCsLastname\@empty
\newcommand{\supervisorCsLastname}[1]{\def\@supervisorCsLastname{#1}}
\let\@supervisorCsFirstname\@empty
\newcommand{\supervisorCsFirstname}[1]{\def\@supervisorCsFirstname{#1}}
\let\@supervisorCsEmail\@empty
\newcommand{\supervisorCsEmail}[1]{\def\@supervisorCsEmail{#1}}
\let\@supervisorCsKTHID\@empty
\newcommand{\supervisorCsKTHID}[1]{\def\@supervisorCsKTHID{#1}}
\let\@supervisorCsOrganization\@empty
\newcommand{\supervisorCsOrganization}[1]{\def\@supervisorCsOrganization{#1}}
\let\@supervisorCsSchool\@empty
\newcommand{\supervisorCsSchool}[1]{\def\@supervisorCsSchool{#1}}
\let\@supervisorCsDepartment\@empty
\newcommand{\supervisorCsDepartment}[1]{\def\@supervisorCsDepartment{#1}}

\let\@supervisorDsLastname\@empty
\newcommand{\supervisorDsLastname}[1]{\def\@supervisorDsLastname{#1}}
\let\@supervisorDsFirstname\@empty
\newcommand{\supervisorDsFirstname}[1]{\def\@supervisorDsFirstname{#1}}
\let\@supervisorDsEmail\@empty
\newcommand{\supervisorDsEmail}[1]{\def\@supervisorDsEmail{#1}}
\let\@supervisorDsKTHID\@empty
\newcommand{\supervisorDsKTHID}[1]{\def\@supervisorDsKTHID{#1}}
\let\@supervisorDsOrganization\@empty
\newcommand{\supervisorDsOrganization}[1]{\def\@supervisorDsOrganization{#1}}
\let\@supervisorDsSchool\@empty
\newcommand{\supervisorDsSchool}[1]{\def\@supervisorDsSchool{#1}}
\let\@supervisorDsDepartment\@empty
\newcommand{\supervisorDsDepartment}[1]{\def\@supervisorDsDepartment{#1}}

\let\@examinersLastname\@empty
\newcommand{\examinersLastname}[1]{\def\@examinersLastname{#1}}
\let\@examinersFirstname\@empty
\newcommand{\examinersFirstname}[1]{\def\@examinersFirstname{#1}}
\let\@examinersEmail\@empty
\newcommand{\examinersEmail}[1]{\def\@examinersEmail{#1}}
\let\@examinersKTHID\@empty
\newcommand{\examinersKTHID}[1]{\def\@examinersKTHID{#1}}
\let\@examinersOrganization\@empty
\newcommand{\examinersOrganization}[1]{\def\@examinersOrganization{#1}}
\let\@examinersSchool\@empty
\newcommand{\examinersSchool}[1]{\def\@examinersSchool{#1}}
\let\@examinersDepartment\@empty
\newcommand{\examinersDepartment}[1]{\def\@examinersDepartment{#1}}

\let\@courseCycle\@empty
\newcommand{\courseCycle}[1]{\def\@courseCycle{#1}}
\let\@courseCode\@empty
\newcommand{\courseCode}[1]{\def\@courseCode{#1}}
\let\@courseCredits\@empty
\newcommand{\courseCredits}[1]{\def\@courseCredits{#1}}

\let\@degreeName\@empty
\newcommand{\degreeName}[1]{\def\@degreeName{#1}}
\let\@subjectArea\@empty
\newcommand{\subjectArea}[1]{\def\@subjectArea{#1}}

\let\@secondDegreeName\@empty
\newcommand{\secondDegreeName}[1]{\def\@secondDegreeName{#1}}
\let\@secondSubjectArea\@empty
\newcommand{\secondSubjectArea}[1]{\def\@secondSubjectArea{#1}}

% Data related to the oral presentation
\let\@presentationDateAndTimeISO\@empty
\newcommand{\presentationDateAndTimeISO}[1]{\def\@presentationDateAndTimeISO{#1}}
\let\@presentationLanguage\@empty
\newcommand{\presentationLanguage}[1]{\def\@presentationLanguage{#1}}
\let\@presentationRoom\@empty
\newcommand{\presentationRoom}[1]{\def\@presentationRoom{#1}}
\let\@presentationAddress\@empty
\newcommand{\presentationAddress}[1]{\def\@presentationAddress{#1}}
\let\@presentationCity\@empty
\newcommand{\presentationCity}[1]{\def\@presentationCity{#1}}

\let\@opponentsNames\@empty
\newcommand{\opponentsNames}[1]{\def\@opponentsNames{#1}}

% Data for DIVA National Subject Cateories fields
\let\@nationalsubjectcategories\@empty
\newcommand{\nationalsubjectcategories}[1]{\def\@nationalsubjectcategories{#1}}

% Data for UN's Sustainable Development Goals (SDGs)
\let\@SDGs\@empty
\newcommand{\SDGs}[1]{\def\@SDGs{#1}}

% Keywords
\let\@EnglishKeywords\@empty
\newcommand{\EnglishKeywords}[1]{\def\@EnglishKeywords{#1}}

\let\@SwedishKeywords\@empty
\newcommand{\SwedishKeywords}[1]{\def\@SwedishKeywords{#1}}

\ExplSyntaxOn
\cs_new_eq:NN \strcompare \str_if_eq:nnTF
\ExplSyntaxOff

\makeatletter
%% Changed to use expl3 strcompare rather than xstring's IfEqCase, since the later is not expandable
%% The insight for this is from Enrico Gregorio - egreg's posing of 26 April 2016 at 
%% https://tex.stackexchange.com/questions/306484/how-do-i-perform-an-expandable-string-comparison

\newcommand{\InsertKeywords}[1]{
\strcompare{#1}{english}{\@EnglishKeywords}{}%
\strcompare{#1}{swedish}{\@SwedishKeywords}{}%
}
\makeatletter


\let\@programcode\@empty
\newcommand{\programcode}[1]{%
\def\@programcode{#1}%
\edef\@prgmcode{\programmecodeToString{#1}}}

\let\@secondProgramcode\@empty
\newcommand{\secondProgramcode}[1]{%
\def\@secondProgramcode{#1}%
\edef\@secondprgmcode{\programmecodeToString{#1}}}

\let\@edprogram\@empty
\newcommand{\edprogram}[1]{%
\def\@edprogram{#1}}

\let\@secondedProgram\@empty
\newcommand{\secondedProgram}[1]{%
\def\@secondedProgram{#1}}

% to store the user's choice of copyright or copyleft
\let\@copyrightleft\@empty
% note that the command has to change the definition of \@copyrightleft globally, hence \gdef and not \def
\newcommand{\thesiscopyrightleft}[1]{\gdef\@copyrightleft{#1}}

% get all of the information about the school codes and program codes
\input{lib/schools_and_programs.ins}

\newcommand{\MONTH}{%
  \ifinswedish
  \ifcase\the\month
  \or januari% 1
  \or februari% 2
  \or mars% 3
  \or april% 4
  \or maj% 5
  \or juni% 6
  \or juli% 7
  \or augusti% 8
  \or september% 9
  \or oktober% 10
  \or november% 11
  \or december% 12
  \fi
  \else
  \ifcase\the\month
  \or January% 1
  \or February% 2
  \or March% 3
  \or April% 4
  \or May% 5
  \or June% 6
  \or July% 7
  \or August% 8
  \or September% 9
  \or October% 10
  \or November% 11
  \or December% 12
  \fi
\fi
}


% The Overleaf TeX Live includes these fonts, so there is little you have to do!
% The list of such fonts is at https://www.overleaf.com/learn/latex/Questions%2FWhich_OTF_or_TTF_fonts_are_supported_via_fontspec%3F
%
\newfontfamily{\NotoSansJPFont}[Ligatures=TeX,
 Mapping=tex-text,
    ]{Noto Sans Mono CJK JP}

\newfontfamily{\NotoSansFont}[Ligatures=TeX,
    Mapping=tex-text,
    ]{Noto Sans}
    
\newfontfamily{\NotoSerifFont}[Ligatures=TeX,
    Mapping=tex-text,
    ]{Noto Serif}


% Get and store information about the series and the number within this series, i.e, TRITA numbers
%"Series": \{
%	"Title of series": "TRITA-ICT-EX",
%	"No. in series": "2019:00"
\let\@thesisSeries\@empty
\let\@thesisSeriesNumber\@empty
\newcommand{\trita}[2]{\def\@thesisSeries{#1}\def\@thesisSeriesNumber{#2}}

% for cover illustration
\let\@coverIllustration\@empty
\newcommand{\coverIllustration}[1]{\def\@coverIllustration{#1}}
\let\@coverIllustrationCredit\@empty
\newcommand{\coverIllustrationCredit}[1]{\def\@coverIllustrationCredit{#1}}

% for new KTH cover
% Load the Arial font as it is used for the KTH covers
% 
\ifluatex
\newfontfamily\coverlfont[Ligatures=TeX]{Arial}
    
\newfontfamily\coverbfont[Ligatures=TeX]{Arial Bold}
\else
\ifxetex
\newfontfamily\coverlfont[Mapping=tex-text]{Arial}
    
\newfontfamily\coverbfont[Mapping=tex-text]{Arial Bold}
%\newfontfamily\coversbfont[Mapping=tex-text]{Arial Medium}
\else
\newcommand\coverlfont{\fontfamily{helvet}\selectfont\sffamily}
\newcommand\coverbfont{\fontfamily{helvet}\selectfont\sffamily\bfseries}
\fi
\fi
% For information about the page layout see https://www.overleaf.com/learn/latex/Page_size_and_margins
\newcommand{\kthcover}{
% Note that the values have only been adjusted for A4 paper!
\ifgfivepaper
  \newgeometry{top=65mm,bottom=30mm,left=62mm,right=18mm}
\else
  \newgeometry{top=232.34pt,bottom=70.9pt,left=70.9pt, right=70.9pt} % formerly {top=56mm,bottom=30mm,left=74pt, right=35mm}
\fi

\thispagestyle{empty}



\begin{textblock*}{106.16898110pt}(226.77pt, 35.4pt) % formerly 20pt, 40pt
\includegraphics[width=106.16898110pt, height=118.9419140pt, keepaspectratio]{KTH_logo_RGB_bla.png}
\end{textblock*}
%\vspace{160pt}
\begin{center}
% look for a second subject
\ifx\@secondSubjectArea\@empty

  \ifinswedish
  {\fontsize{12}{13} \coverlfont 
  Examensarbete inom \@subjectArea\\
  }
  \addvspace{8pt}
    {\fontsize{10}{12}  \coverlfont
  \IfEqCase{\@courseCycle}{%
    {XXX}{\textcolor{red}{*****Okänd cykel*****,}}%
    {1}{Grundnivå,}%
    {2}{Avancerad nivå,}%
  }[\typeout{unknown cycle}]
~\IfEqCase{\@courseCredits}{%
    {XXX}{\textcolor{red}{*****Okänt antal *****}}%
    {5.0}{5}%
    {7.5}{7,5}%
    {10.0}{10}%
    {12.0}{12}%
    {14.0}{14}%
    {15.0}{15}%
    {16.0}{16}%
    {18.0}{18}%
    {20.0}{20}%
    {22.5}{22,5}%
    {28.0}{28}%
    {30.0}{30}%
    {35.0}{33}%
    {37.5}{37,5}%
    {45.0}{45}%
    {60.0}{60}%
    {90.0}{90}%
    {120.0}{120}%
    {180.0}{180}%
    {210.0}{210}%
    {240.0}{240}%
    {300.0}{300}%
    {330.0}{330}%
    }[\typeout{unknown credits}]%
~hp\\
    }
  \else
{\coverlfont \fontsize{12}{13}
  Degree Project in \@subjectArea\\
}
  \addvspace{8pt}
  {\fontsize{10}{12} \coverlfont 
  \IfEqCase{\@courseCycle}{%
    {XXX}{\textcolor{red}{*****Unknown cycle*****,}}
    {1}{First cycle,}%
    {2}{Second cycle,}%
  }[\typeout{unknown cycle}]
\,\IfEqCase{\@courseCredits}{%
    {XXX}{\textcolor{red}{*****Unknown number of *****}}%
    {5.0}{5}%
    {7.5}{7.5}%
    {10.0}{10}%
    {12.0}{12}%
    {14.0}{14}%
    {15.0}{15}%
    {16.0}{16}%
    {18.0}{18}%
    {20.0}{20}%
    {22.5}{22.5}%
    {28.0}{28}%
    {30.0}{30}%
    {35.0}{33}%
    {37.5}{37.5}%
    {45.0}{45}%
    {60.0}{60}%
    {90.0}{90}%
    {120.0}{120}%
    {180.0}{180}%
    {210.0}{210}%
    {240.0}{240}%
    {300.0}{300}%
    {330.0}{330}%
    }[\typeout{unknown credits}]%
~credits\\
  }
  \fi
    
\else
  \ifinswedish
  {\fontsize{12}{13} \coverlfont 
      \ifthenelse{\equal{\@subjectArea}{\@secondSubjectArea}}
    {Examensarbete inom teknikområdet och huvudområdet \@subjectArea\\}
    {Examensarbete inom teknikområdet \@subjectArea\ och huvudområdet \@secondSubjectArea\\}%
  }
%  \IfEqCase{\@degreeName}{%
%    {Both}{Examensarbete inom teknikområdet \@subjectArea\ och huvudområdet \@secondSubjectArea\\}%
%    {Same}{Examensarbete inom teknikområdet och huvudområdet \@subjectArea\\}%
%  }[\typeout{unknown degree name in case for both Masters degrees}]
  \addvspace{8pt}
   {\fontsize{10}{12} \coverlfont
  \IfEqCase{\@courseCycle}{%
    {XXX}{\textcolor{red}{*****Okänd cykel*****,}}%
    {1}{Grundnivå,}%
    {2}{Avancerad nivå,}%
  }[\typeout{unknown cycle}]
~\IfEqCase{\@courseCredits}{%
    {XXX}{\textcolor{red}{*****Okänt antal *****}}%
    {15.0}{15}%
    {30.0}{30}%
    }[\typeout{unknown credits}]%
~hp\\
    }
  \else
  {\fontsize{12}{13} \coverlfont
  \ifthenelse{\equal{\@subjectArea}{\@secondSubjectArea}}
    {Degree Project in the Field of Technology and the Main Field of Study \@subjectArea\\}
    {Degree Project in the Field of Technology \@subjectArea\ and the Main Field of Study \@secondSubjectArea\\}%
  }
%    \IfEqCase{\@degreeName}{%
%    {Both}{Degree Project in the Field of Technology \@subjectArea\ and the Main Field of Study \@secondSubjectArea\\}%
%    {Same}{Degree Project in the Field of Technology and the Main Field of Study \@subjectArea\\}%
%  }[\typeout{unknown degree name in case for both Masters degrees}]
  
  \addvspace{8pt}
  {\fontsize{10}{12} \coverlfont
  \IfEqCase{\@courseCycle}{%
    {XXX}{\textcolor{red}{*****Unknown cycle*****,}}%
    {1}{First cycle,}%
    {2}{Second cycle,}%
  }[\typeout{unknown cycle}]
\,\IfEqCase{\@courseCredits}{%
    {XXX}{\textcolor{red}{*****Unknown number of *****}}%
    {15.0}{15}%
    {30.0}{30}%
    }[\typeout{unknown credits}]%
~credits\\
  }
  \fi


\fi
\addvspace{28pt}
{\fontsize{26}{30}\coverbfont \@title \par }


\ifx\@subtitle\@empty\relax
\else
\addvspace{12pt}
    {\fontsize{16}{18}\coverlfont  \@subtitle \par }
\fi

\addvspace{30pt}
    {\fontsize{12}{13}\coverbfont
    \expandafter\MakeUppercase\expandafter\@authorsFirstname\space\expandafter\MakeUppercase\expandafter\@authorsLastname \par
    \ifx\@secondAuthorsLastname\@empty\relax
    \else\addvspace{2pt}\expandafter\MakeUppercase\expandafter\@secondAuthorsFirstname\space\expandafter\MakeUppercase\expandafter\@secondAuthorsLastname \par
    \fi
    }
\end{center}
% Include a cover picture if one is specified
% Note that the author may need to adjust the height and width to get exacty what they want.
\vfill
\ifx\@coverIllustration\@empty\relax
\else
\addvspace{1cm}
    \begin{center}
    \IfFileExists{\@coverIllustration}{
\noindent\includegraphics[width=16cm, height=10cm, keepaspectratio]{\@coverIllustration}
    }{}
    \end{center}
\fi
\restoregeometry
\clearpage
}

\newcommand{\kthbackcover}{
% Note that the values have only been adjusted for A4 paper!
\ifgfivepaper
  \newgeometry{top=65mm,bottom=30mm,left=62mm,right=18mm}
\else
  \newgeometry{top=65mm,bottom=30mm,left=74pt, right=35mm}
\fi

\thispagestyle{empty}

% Generate the back cover with the TRITA number and the fixed graphical elements
\begin{textblock*}{5cm}(38.83pt, {\paperheight - 101pt}) % {block width} (coords) 
\noindent{\fontsize{10}{12}\coverlfont 
    \ifx\@thesisSeries\@empty %\relax
        TRITA xxxx:yyy
        \else
        	\@thesisSeries\,\ifx\@thesisSeriesNumber\@empty\relax
            \else
            \@thesisSeriesNumber
             \fi
    \fi\\
}
\end{textblock*}
\begin{textblock*}{510pt}(38.83pt, {\paperheight - 90pt}) % {block width} (coords) 
\ifinswedish
\noindent{\fontsize{8}{10}\coverlfont Stockholm, Sverige \the\year{}}\\
  \else
\noindent{\fontsize{8}{10}\coverlfont Stockholm, Sweden \the\year{}}\\
  \fi
\end{textblock*}
\begin{textblock*}{5cm}(38.83pt, {\paperheight - 63pt}) % {block width} (coords)  - was 44pt
\noindent{\fontsize{8}{9}\coverlfont
    \textcolor{kth-blue}{www.kth.se}
}
\end{textblock*}

\restoregeometry
\null\newpage
}

% Command to print out the standardized title page
\renewcommand{\titlepage}{
\ifgfivepaper
  \newgeometry{top=65mm,bottom=30mm,left=62mm,right=18mm}
\else
  \newgeometry{top=65mm,bottom=30mm,left=74pt,right=35mm} % formerly left=50mm
\fi

\thispagestyle{empty}

\ifinswedish\selectlanguage{swedish}\fi

\begin{huge}
  \begin{flushleft}
    \noindent\sffamily\bfseries \@title \par
  \end{flushleft}
\end{huge}

\ifx\@subtitle\@empty\relax
\else
\begin{Large}
  \vspace{1ex}
  \begin{flushleft}
    \noindent\sffamily\bfseries \@subtitle \par
  \end{flushleft}
\end{Large}
\fi


\vspace{10mm}
\begin{large}
  \begin{flushleft}
    \sffamily
    \expandafter\MakeUppercase\expandafter\@authorsFirstname\space\expandafter\MakeUppercase\expandafter\@authorsLastname \par
    \ifx\@secondAuthorsLastname\@empty\relax
    \else\vspace{1ex}\expandafter\MakeUppercase\expandafter\@secondAuthorsFirstname\space\expandafter\MakeUppercase\expandafter\@secondAuthorsLastname \par
    \fi
  \end{flushleft}
\end{large}

\vfill

\begin{flushleft}
  \sffamily
  \ifinswedish
%    \programmecode{\@programcode}\par
%    \ifx\@secondProgramcode och \programmecode{\@secondProgramcode} \par \fi  % for a second program
    \@prgmcode\par
    \ifx\@prgmcode och \@secondprgmcode \par  \fi   % for a second program
    \ifx\@date\@empty\relax\else Datum: \@date\\ \vspace{5mm} \fi
    \ifx\@supervisorCsLastname\@empty
    \ifx\@supervisorBsLastname\@empty
    Handledare: \@supervisorAsFirstname\space\@supervisorAsLastname
        \else
    Handledare: \@supervisorAsFirstname\space\@supervisorAsLastname,  \@supervisorBsFirstname\space\@supervisorBsLastname
        \fi
    \else
        Handledare: \@supervisorAsFirstname\space\@supervisorAsLastname,  \@supervisorBsFirstname\space\@supervisorBsLastname,
        \@supervisorCsFirstname\space\@supervisorCsLastname,
        \@supervisorDsFirstname\space\@supervisorDsLastname,
            
    \par
    \fi
    Examinator: \@examinersFirstname\space\@examinersLastname\par
    \quad\@examinersSchool\par
    \ifx\@hostcompany\@empty\relax\else Uppdragsgivare: \@hostcompany \par \fi
    \ifx\@hostorganization\@empty\relax\else Uppdragsgivare: \@hostorganization \par \fi
    \ifx\@alttitle\empty\relax\else Engelsk titel: %
    \begin{otherlanguage}{english}\sffamily\@alttitle\end{otherlanguage} \fi
    \ifx\@altsubtitle\@empty\relax
    \else
    English subtitle \begin{otherlanguage}{english}\sffamily\@altsubtitle\end{otherlanguage} \\
    \fi
  \else
    \@prgmcode\par
    \ifx\@prgmcode och \@secondprgmcode \par  \fi   % for a second program
    \ifx\@date\@empty\relax\else Date: \@date\\ \vspace{5mm} \fi
    
    \ifx\@supervisorCsLastname\@empty
        \ifx\@supervisorBsLastname\@empty
    Supervisor: \@supervisorAsFirstname\space\@supervisorAsLastname
        \else
    Supervisors: \@supervisorAsFirstname\space\@supervisorAsLastname,  \@supervisorBsFirstname\space\@supervisorBsLastname
        \fi
    \else
        Supervisors: \@supervisorAsFirstname\space\@supervisorAsLastname,  \@supervisorBsFirstname\space\@supervisorBsLastname,
            \@supervisorCsFirstname\space\@supervisorCsLastname,
        \@supervisorDsFirstname\space\@supervisorDsLastname
    \par
    \fi

    Examiner: \@examinersFirstname\space\@examinersLastname\par
    \quad\@examinersSchool\par
    \ifx\@hostcompany\@empty\relax\else Host company: \@hostcompany \par \fi
    \ifx\@hostorganization\@empty\relax\else Host organization: \@hostorganization \par \fi
    \ifx\@alttitle\empty\relax\else Swedish title: %
        \begin{otherlanguage}{swedish}
        \sffamily\@alttitle\end{otherlanguage}
        \par \fi
    \ifx\@altsubtitle\@empty\relax\else {\sffamily 
    Swedish subtitle:} %
        \begin{otherlanguage}{swedish}
        \sffamily\@altsubtitle\end{otherlanguage} \par \fi
  \fi
\end{flushleft}
\restoregeometry
\clearpage
}

% Command to print out the standardized document information page
\newcommand{\bookinfopage}{
\ifgfivepaper
  \newgeometry{top=140mm,bottom=30mm,left=12.25mm,right=35mm}
\else
  \newgeometry{top=250mm,bottom=30mm,left=74pt,right=35mm}
\fi
\thispagestyle{empty}
\begin{flushleft}
  \sffamily
  \copyright\enspace\the\year\quad\@authorsFirstname\space\@authorsLastname 
  \ifx\@secondAuthorsLastname\@empty\relax
  \else
    \ifinswedish
      \enspace och\enspace\@secondAuthorsFirstname\space\@secondAuthorsLastname \\
    \else
      \enspace and\enspace\@secondAuthorsFirstname\space\@secondAuthorsLastname \\
    \fi
  \fi
    \vspace{1ex}
    \ifx\@coverIllustrationCredit\@empty\relax
    \else
    \ifinswedish
    Omslagsillustration:\ 
    \else
    Cover illustration:\ 
    \fi
    \@coverIllustrationCredit\\
    \vspace{1ex}
    \fi
\end{flushleft}
\thesiscopyrightleft{copyright}
% make the following code conditional upon the package hyperxmp being used
\ltx@ifpackageloaded{hyperxmp}{
\newcommand{\mycopyright}{%
  {Copyright (c)}\ \the\year\ \@authorsFirstname\ \@authorsLastname %
  \ifx\@secondAuthorsLastname\@empty\relax%
  \else%
    \ifinswedish%
      \  och\ \@secondAuthorsFirstname\ \@secondAuthorsLastname%
    \else%
      \  and\ \@secondAuthorsFirstname\ \@secondAuthorsLastname%
    \fi%
  \fi%
}
\hypersetup{
     pdfcopyright={\mycopyright} 
}
}{}% end of ifpackage conditional
\restoregeometry
\clearpage
}

% bookinfo page with CC license
% CC BY (Attribution)
% CC BY-NC (Attribution + Non-commercial)
% CC BY-ND (Attribution + No derivatives)
% CC BY-NC-ND (Attribution + Non-commercial + No derivatives)
% CC BY-SA (Attribution + ShareAlike)
% CC BY-NC-SA (Attribution + Non-commercial + ShareAlike)
% CC0 (Zero)
\newcommand{\bookinfopageCC}{
\ifgfivepaper
  \newgeometry{top=130mm,bottom=30mm,left=12.25mm,right=35mm}
\else
  \newgeometry{top=220mm,bottom=30mm,left=74pt,right=35mm}
\fi
\thispagestyle{empty}
\begin{flushleft}
  \sffamily
  \IfEqCase{\doclicense@modifier}{%
    {by}{CC BY}%
    {by-nc}{CC BY-NC}%
    {by-nd}{CC BY-ND}%
    {by-nc-nd}{CC BY-NC-ND}%
    {by-sa}{CC BY-SA}%
    {by-nc-sa}{CC BY-NC-SA}%
    {zero}{CC0}%
  }[\typeout{Creative Commons code  \doclicense@modifier not found}\copyright]
  \enspace\the\year\quad\@authorsFirstname\space\@authorsLastname 
  \ifx\@secondAuthorsLastname\@empty\relax
  \else
    \ifinswedish
      \enspace och\enspace\@secondAuthorsFirstname\space\@secondAuthorsLastname \\
    \else
      \enspace and\enspace\@secondAuthorsFirstname\space\@secondAuthorsLastname \\
    \fi
  \fi
  \doclicenseThis
\end{flushleft}
\thesiscopyrightleft{\doclicense@modifier}
% make the following code conditional upon the package hyperxmp being used
\ltx@ifpackageloaded{hyperxmp}{
\let\@myCC\@empty
\ifdefstring{\doclicense@modifier}{by}{\def\@myCC{CC BY}}
\ifdefstring{\doclicense@modifier}{by-nc}{\def\@myCC{CC BY-NC}}
\ifdefstring{\doclicense@modifier}{by-nd}{\def\@myCC{CC BY-ND}}
\ifdefstring{\doclicense@modifier}{by-nc-nd}{\def\@myCC{CC BY-NC-ND}}
\ifdefstring{\doclicense@modifier}{by-sa}{\def\@myCC{CC BY-SA}}
\ifdefstring{\doclicense@modifier}{by-nc-sa}{\def\@myCC{CC BY-NC-SA}}
\ifdefstring{\doclicense@modifier}{zero}{\def\@myCC{CC0}}

\newcommand{\mycopyright}{%
 \@myCC\ \the\year\ \@authorsFirstname\ \@authorsLastname%
  \ifx\@secondAuthorsLastname\@empty\relax%
  \else%
    \ifinswedish%
      \  och\ \@secondAuthorsFirstname\ \@secondAuthorsLastname%
    \else%
      \ and\ \@secondAuthorsFirstname\ \@secondAuthorsLastname %
    \fi%
  \fi%
}

\hypersetup{
     pdfcopyright={\mycopyright} 
}
}{}% end of ifpackage conditional
\restoregeometry
\clearpage
}

% If the doclicense package is installed, then use the \bookinfoCC when encountering a \bookinfo command
\AtBeginDocument{\@ifpackageloaded{doclicense}
  {%
    \renewcommand{\bookinfopage}{\bookinfopageCC}
  }
  {\relax}
}

\newcommand{\acknowlegmentssignature}{
 \ifx\@secondAuthorsLastname\@empty
 \begin{flushleft}
\@authorCityCountryDate\\
    \@authorsFirstname\space\@authorsLastname
 \end{flushleft}
\else
\begin{flushleft}
\begin{tabular}{l l}
\@authorCityCountryDate & \@secondAuthorCityCountryDate \\
    \@authorsFirstname\space\@authorsLastname &
    \@secondAuthorsFirstname\space\@secondAuthorsLastname \\
%       \ifinswedish
%       \enspace & \enspace\@secondAuthorsFirstname\space\@secondAuthorsLastname \\
%       \else
%       \enspace and\enspace\@secondAuthorsFirstname\space\@secondAuthorsLastname \\
%       \fi
\end{tabular}
\end{flushleft}
\fi

\cleardoublepage
}

\newcommand{\frontmatter}{
  \pagenumbering{roman}
  % when using backref with hyperref one cannot manually reset the page numbers, but needs to use different numbering schemes - see https://tex.stackexchange.com/questions/93889/why-does-backref-refer-to-wrong-page
%  \setcounter{page}{1}
}

\newcommand{\mainmatter}{
  \cleardoublepage
  \pagenumbering{arabic}
}

\newcommand{\divainfo}[2]{
\makeatletter
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%% for writing to a JSON file
\newwrite\jsonfile
\immediate\openout\jsonfile=fordiva.json
\immediate\write\jsonfile{\@charlb}
\immediate\write\jsonfile{"Author1": \@charlb \ifx\@authorsLastname\@empty%\relax
     \else
     "Last name": "\@authorsLastname",
     \fi
     \ifx\@authorsFirstname\@empty%\relax
     \else
     "First name": "\@authorsFirstname",
     \fi
     \ifx\@kthid\@empty%\relax
     \else
     "Local User Id": "\@kthid",
     \fi
     \ifx\@email\@empty%\relax
     \else
     "E-mail": "\@email",
     \fi
     \ifx\@authorsSchool\@empty%\relax
     \else
     "organisation": \@charlb"L1": "\@authorsSchool"
     \ifx\@authorsDepartment\@empty%\relax
     \else
     ,"L2": "\@authorsDepartment"
     \fi
     \@charrb
     \fi
\@charrb,}
\ifx\@secondAuthorsLastname\@empty\relax
\else
\immediate\write\jsonfile{
        "Author2": \@charlb \ifx\@secondAuthorsLastname\@empty%\relax
            \else
        "Last name": "\@secondAuthorsLastname",
        \fi
        \ifx\@secondAuthorsFirstname\@empty%\relax
            \else
        "First name": "\@secondAuthorsFirstname",
        \fi
        \ifx\@secondkthid\@empty%\relax
            \else
        "Local User Id": "\@secondkthid",
        \fi
        \ifx\@secondemail\@empty%\relax
            \else
        "E-mail": "\@secondemail",
        \fi
        \ifx\@secondAuthorsSchool\@empty%\relax
        \else
        "organisation": \@charlb"L1": "\@secondAuthorsSchool"
        \ifx\@secondAuthorsDepartment\@empty%\relax
        \else
        ,"L2": "\@secondAuthorsDepartment"
        \fi
        \@charrb
		\fi
\@charrb,}
\fi % end of conditional for secondAuthorsLastname
\immediate\write\jsonfile{\ifx\@courseCycle\@empty%\relax
\else
"Cycle": "\@courseCycle",
\fi
\ifx\@courseCode\@empty%\relax
\else
"Course code": "\@courseCode",
\fi
\ifx\@courseCredits\@emptyv
\else
"Credits": "\@courseCredits",
\fi
}
\immediate\write\jsonfile{"Degree1": \@charlb"Educational program": "\@prgmcode"% 
       \ifx\@programcode\@empty%\relax
       \else
       ,"programcode": "\@programcode"
       \fi
        \ifx\@degreeName\@empty%\relax
       \else
       ,"Degree": "\@degreeName"
       \fi
        \ifx\@subjectArea\@empty%\relax
       \else
       ,"subjectArea": "\@subjectArea"
       \fi
       \@charrb,
       }
       \ifx\@secondProgramcode\@empty%\relax           %% If there is a second program code then add this element
       \else
        \immediate\write\jsonfile{
        "Degree2": \@charlb"Educational program": "\@secondprgmcode" %
        \ifx\@secondProgramcode\@empty%\relax
         \else
         ,"programcode": "\@secondProgramcode"
         \fi
         \ifx\@secondDegreeName\@empty%\relax
        \else
        ,"Degree": "\@secondDegreeName"
        \fi
            \ifx\@secondSubjectArea\@empty%\relax
        \else
         ,"SubjectArea": "\@secondSubjectArea"
         \fi
         \@charrb,\\
       }
     \fi
\immediate\write\jsonfile{"Title": \@charlb
       "Main title": "\@title",
       \ifx\@subtitle\@empty%\relax
       \else
       "Subtitle": "\@subtitle",
       \fi
       \ifinswedish
       "Language": "swe"
       \else
       "Language": "eng"
       \fi
       \@charrb,
    "Alternative title": \@charlb
    "Main title": "\@alttitle",
    \ifx\@altsubtitle\@empty%\relax
    \else
    "Subtitle": "\@altsubtitle",
    \fi
    \ifinswedish
    "Language": "eng"
    \else
    "Language": "swe"
    \fi
    \@charrb,
}
\ifx\@supervisorAsLastname\@emptyv
        \else
\immediate\write\jsonfile{"Supervisor1": \@charlb "Last name": "\@supervisorAsLastname",
    \ifx\@supervisorAsFirstname\@emptyv
    \else
    "First name": "\@supervisorAsFirstname",
    \fi
    \ifx\@supervisorAsKTHID\@empty%\relax
    \else
    "Local User Id": "\@supervisorAsKTHID",
    \fi
    \ifx\@supervisorAsEmail\@empty%\relax
    \else
    "E-mail": "\@supervisorAsEmail",
    \fi
    \ifx\@supervisorAsOrganization\@empty
    \ifx\@supervisorAsSchool\@empty%\relax
    \else
    "organisation": \@charlb"L1": "\@supervisorAsSchool"
    \ifx\@supervisorAsDepartment\@empty%\relax
    \else
    ,"L2": "\@supervisorAsDepartment"
    \fi
    \@charrb
    \fi
    \else
    "Other organisation": "\@supervisorAsOrganization"
    \fi
    \@charrb,
}
\fi
\ifx\@supervisorBsLastname\@empty%\relax
\else
\immediate\write\jsonfile{"Supervisor2": \@charlb "Last name": "\@supervisorBsLastname",
    \ifx\@supervisorBsFirstname\@empty%\relax
    \else
    "First name": "\@supervisorBsFirstname",
    \fi
    \ifx\@supervisorBsKTHID\@empty%\relax
    \else
    "Local User Id": "\@supervisorBsKTHID",
    \fi
    \ifx\@supervisorBsEmail\@empty%\relax
    \else
    "E-mail": "\@supervisorBsEmail",
    \fi
    \ifx\@supervisorBsOrganization\@empty
    \ifx\@supervisorBsSchool\@empty%\relax
    \else
    "organisation": \@charlb"L1": "\@supervisorBsSchool"
    \ifx\@supervisorBsDepartment\@empty%\relax
    \else
    ,"L2": "\@supervisorBsDepartment"
    \fi
    \@charrb
    \fi
    \else
    "Other organisation": "\@supervisorBsOrganization"
    \fi
    \@charrb,
}
\fi
\ifx\@supervisorCsLastname\@empty%\relax
\else
\immediate\write\jsonfile{"Supervisor3": \@charlb "Last name": "\@supervisorCsLastname",
    \ifx\@supervisorCsFirstname\@empty%\relax
    \else
    "First name": "\@supervisorCsFirstname",
    \fi
    \ifx\@supervisorCsKTHID\@empty%\relax
    \else
    "Local User Id": "\@supervisorCsKTHID",
    \fi
    \ifx\@supervisorCsEmail\@empty%\relax
    \else
    "E-mail": "\@supervisorCsEmail",
    \fi
    \ifx\@supervisorCsOrganization\@empty
    \ifx\@supervisorCsSchool\@empty%\relax
    \else
    "organisation": \@charlb"L1": "\@supervisorCsSchool"
    \ifx\@supervisorCsDepartment\@empty%\relax
    \else
    ,"L2": "\@supervisorCsDepartment"
    \fi
    \@charrb
    \fi
    \else
    "Other organisation": "\@supervisorCsOrganization"
    \fi
    \@charrb,
}
\fi
\ifx\@supervisorDsLastname\@emptyv
        \else
\immediate\write\jsonfile{"Supervisor4": \@charlb "Last name": "\@supervisorDsLastname",
    \ifx\@supervisorDsFirstname\@emptyv
    \else
    "First name": "\@supervisorDsFirstname",
    \fi
    \ifx\@supervisorDsKTHID\@empty%\relax
    \else
    "Local User Id": "\@supervisorDsKTHID",
    \fi
    \ifx\@supervisorDsEmail\@empty%\relax
    \else
    "E-mail": "\@supervisorDsEmail",
    \fi
    \ifx\@supervisorDsOrganization\@empty
    \ifx\@supervisorDsSchool\@empty%\relax
    \else
    "organisation": \@charlb"L1": "\@supervisorDsSchool"
    \ifx\@supervisorDsDepartment\@empty%\relax
    \else
    ,"L2": "\@supervisorDsDepartment"
    \fi
    \@charrb
    \fi
    \else
    "Other organisation": "\@supervisorDsOrganization"
    \fi
    \@charrb,
}
\fi
\ifx\@examinersLastname\@empty%\relax
\else
\immediate\write\jsonfile{"Examiner1": \@charlb "Last name": "\@examinersLastname",
    \ifx\@examinersFirstname\@empty%\relax
    \else
    "First name": "\@examinersFirstname",
    \fi
    \ifx\@examinersKTHID\@empty%\relax
    \else
    "Local User Id": "\@examinersKTHID",
    \fi
    \ifx\@examinersEmail\@empty%\relax
    \else
    "E-mail": "\@examinersEmail",
    \fi
    \ifx\@examinersOrganization\@empty
    \ifx\@examinersSchool\@empty%\relax
    \else
    "organisation": \@charlb"L1": "\@examinersSchool"
    \ifx\@examinersDepartment\@empty%\relax
    \else
    ,"L2": "\@examinersDepartment"
    \fi
    \@charrb
    \fi
    \else
    "Other organisation": "\@examinersOrganization"\@charrb
    \fi
    \@charrb,
}
\fi
\immediate\write\jsonfile{\ifx\@hostcompany\@empty%\relax
\else
"Cooperation": \@charlb "Partner_name": "\@hostcompany"\@charrb,
\fi
}
\ifx\@nationalsubjectcategories\@empty%\relax
\else
\immediate\write\jsonfile{"National Subject Categories": "\@nationalsubjectcategories",
}
\fi
\ifx\@SDGs\@empty%\relax
\else
\immediate\write\jsonfile{"SDGs": "\@SDGs",
}
\fi
% \ifx\@hostorganization\@empty\relax\else Host organization: \@hostorganization\\\fi
% "\pageref{pg:lastPageofPreface},\pageref{pg:lastPageofMainmatter}" \@charrb,
\immediate\write\jsonfile{"Other information": \@charlb"Year": "\the\year", "Number of pages": 
    "\getpagerefnumber{pg:lastPageofPreface},\getpagerefnumber{pg:lastPageofMainmatter}" \@charrb,
}
\ifx\@copyrightleft\@empty
\immediate\write\jsonfile{"Copyrightleft": "None",
}
\else
\immediate\write\jsonfile{"Copyrightleft": "\@copyrightleft",
}
\fi
\immediate\write\jsonfile{"Series": \@charlb
    \ifx\@thesisSeries\@empty\relax,
        \else
        	"Title of series": "\@thesisSeries"
        	\ifx\@thesisSeriesNumber\@empty\relax
            \else
            , "No. in series": "\@thesisSeriesNumber"
             \fi
    \fi
    \@charrb,
}
\ifx\@opponentsNamea\@empty\relax
\else
\immediate\write\jsonfile{"Opponents": \@charlb "Name": "\@opponentsNames"\@charrb,
}
\fi
\ifx\@presentationDateAndTimeISO\@empty%\relax,
\else
\immediate\write\jsonfile{"Presentation": \@charlb "Date": "\@presentationDateAndTimeISO"
        \ifx\@presentationLanguage\@empty%\relax,
        \else
        ,"Language": "\@presentationLanguage"
        \fi
        \ifx\@presentationRoom\@empty%
        \else
        ,"Room": "\@presentationRoom"
        \fi
        \ifx\@presentationAddress\@empty%\relax,
        \else
        ,"Address": "\@presentationAddress"
        \fi
        \ifx\@presentationCity\@empty%\relax,
        \else
        ,"City": "\@presentationCity"
        \fi
        \@charrb,
}
\fi
\immediate\write\jsonfile{"Number of lang instances": "\countsc{lang}",}
% pdflatex cannot handle the abstracts or the keywords in the code below,
% it generates a "! TeX capacity exceeded, sorry [input stack size=5000]." 
% error message.
\ifxeorlua
\immediate\write\jsonfile{"abstracts": \@charlb}
 \foreach \i in {1,...,\countsc{lang}} {
 %\getstored[\i]{lang}
  \newcommand{\templangs}{\qgetstored{\i}{lang}}
  \tokenize{\lang}{\templangs}
  \immediate\write\jsonfile{"\lang": €€€€}
  \immediate\write\jsonfile{"\qgetstored{\i}{abstracts}"}
  \immediate\write\jsonfile{€€€€,}
}
\immediate\write\jsonfile{\@charrb,} % end the abstracts dict

\immediate\write\jsonfile{"keywords": \@charlb}
\foreach \i in {1,...,\countsc{lang}} {
    \newcommand{\templangs}{\qgetstored{\i}{lang}}
    \tokenize{\lang}{\templangs}
    \newcommand{\fee}{\qgetstored{\i}{keywords}}
    % Because \qgetstored{\i}{keywords} returned a string,
    % we need to convert this string into tokens so it can be evaluated
    % we do this using the function \tokenisze from the xstring package
    \tokenize{\fumble}{\fee}
    \immediate\write\jsonfile{"\lang": €€€€}
    %\immediate\write\jsonfile{"\fee"}  %% This would write out the contents of the stored keywords
    \immediate\write\jsonfile{"\fumble"} %% This expands the macros in the keywords and write the results
    \immediate\write\jsonfile{€€€€,}
}
    \immediate\write\jsonfile{\@charrb} % end the keywords dict
\fi % end of the ifxeorlua

    \immediate\write\jsonfile{\@charrb} % end the JSON dict

    \closeout\jsonfile
    
     %%%%%% Now make the For DiVA page
    \thispagestyle{empty}
    \sffamily\tiny
    \begin{flushleft}
    \{\\
        "Author1": \{ \ifx\@authorsLastname\@empty\relax
     \else
     "Last name": "\@authorsLastname",\\
     \fi
     \ifx\@authorsFirstname\@empty\relax
     \else
     "First name": "\@authorsFirstname",\\
     \fi
     \ifx\@kthid\@empty\relax
     \else
     "Local User Id": "\@kthid",\\
     \fi
     \ifx\@email\@empty\relax
     \else
     "E-mail": "\@email",\\
     \fi
     \ifx\@authorsSchool\@empty\relax
     \else
     "organisation": \{"L1": "\@authorsSchool",\\
     \ifx\@authorsDepartment\@empty\relax
     \else
     ,"L2": "\@authorsDepartment"
     \fi
     \}\\
     \fi
    \},\\
    \ifx\@secondAuthorsLastname\@empty\relax
    \else
        "Author2": \{ \ifx\@secondAuthorsLastname\@empty\relax
            \else
        "Last name": "\@secondAuthorsLastname",\\
        \fi
        \ifx\@secondAuthorsFirstname\@empty\relax
            \else
        "First name": "\@secondAuthorsFirstname",\\
        \fi
        \ifx\@secondkthid\@empty\relax
            \else
        "Local User Id": "\@secondkthid",\\
        \fi
        \ifx\@secondemail\@empty\relax
            \else
        "E-mail": "\@secondemail",\\
        \fi
        \ifx\@secondAuthorsSchool\@empty\relax
        \else
        "organisation": \{"L1": "\@secondAuthorsSchool",\\
        \ifx\@secondAuthorsDepartment\@empty\relax
        \else
        "L2": "\@secondAuthorsDepartment"
        \fi
        \}\\
		\fi
    \},\\
    \fi
    \ifx\@courseCycle\@empty\relax
    \else
    "Cycle": "\@courseCycle",\\
    \fi
    \ifx\@courseCode\@empty\relax
    \else
    "Course code": "\@courseCode",\\
    \fi
    \ifx\@courseCredits\@empty\relax
    \else
    "Credits": "\@courseCredits",\\
     \fi

       "Degree1": \{"Educational program": "\@prgmcode"\\ % 
       \ifx\@programcode\@empty\relax
       \else
       ,"programcode": "\@programcode"\\
       \fi

        \ifx\@degreeName\@empty\relax
       \else
       ,"Degree": "\@degreeName"\\
       \fi
        \ifx\@subjectArea\@empty\relax
       \else
       ,"subjectArea": "\@subjectArea"\\
       \fi
       \},\\
       \ifx\@secondProgramcode\@empty\relax            %% If there is a second program code then add this element
       \else
        "Degree2": \{"Educational program": "\@secondprgmcode"\\
        \ifx\@secondProgramcode\@empty\relax
         \else
         ,"programcode": "\@secondProgramcode"\\
         \fi
         \ifx\@secondDegreeName\@empty\relax
        \else
        ,"Degree": "\@secondDegreeName"\\
        \fi
            \ifx\@secondSubjectArea\@empty\relax
        \else
         ,"SubjectArea": "\@secondSubjectArea"\\
         \fi
         \},\\
       \fi
       "Title": \{\\
       "Main title": "\@title",\\
       \ifx\@subtitle\@empty\relax
       \else
       "Subtitle": "\@subtitle",\\
       \fi
       \ifinswedish
       "Language": "swe"
       \else
       "Language": "eng"
       \fi
       \},\\
    "Alternative title": \{\\
    "Main title": "\@alttitle",\\
    \ifx\@altsubtitle\@empty\relax
    \else
    "Subtitle": "\@altsubtitle",\\
    \fi
    \ifinswedish
    "Language": "eng"\\
    \else
    "Language": "swe"\\
    \fi
    \},\\
     \ifx\@supervisorAsLastname\@empty\relax
        \else
    "Supervisor1": \{ "Last name": "\@supervisorAsLastname",\\
    \ifx\@supervisorAsFirstname\@empty\relax
    \else
    "First name": "\@supervisorAsFirstname",\\
    \fi
    \ifx\@supervisorAsKTHID\@empty\relax
    \else
    "Local User Id": "\@supervisorAsKTHID",\\
    \fi
    \ifx\@supervisorAsEmail\@empty\relax
    \else
    "E-mail": "\@supervisorAsEmail",\\
    \fi
    \ifx\@supervisorAsOrganization\@empty
    \ifx\@supervisorAsSchool\@empty\relax
    \else
    "organisation": \{"L1": "\@supervisorAsSchool",\\
    \ifx\@supervisorAsDepartment\@empty\relax
    \else
    "L2": "\@supervisorAsDepartment"
    \fi
    \}\\
    \fi
    \else
    "Other organisation": "\@supervisorAsOrganization"\\
    \fi
    \},\\
    \fi
    \ifx\@supervisorBsLastname\@empty\relax
    \else
    "Supervisor2": \{ "Last name": "\@supervisorBsLastname",\\
    \ifx\@supervisorBsFirstname\@empty\relax
    \else
    "First name": "\@supervisorBsFirstname",\\
    \fi
    \ifx\@supervisorBsKTHID\@empty\relax
    \else
    "Local User Id": "\@supervisorBsKTHID",\\
    \fi
    \ifx\@supervisorBsEmail\@empty\relax
    \else
    "E-mail": "\@supervisorBsEmail",\\
    \fi
    \ifx\@supervisorBsOrganization\@empty
    \ifx\@supervisorBsSchool\@empty\relax
    \else
    "organisation": \{"L1": "\@supervisorBsSchool",\\
    \ifx\@supervisorBsDepartment\@empty\relax
    \else
    "L2": "\@supervisorBsDepartment"
    \fi
    \}\\
    \fi
    \else
    "Other organisation": "\@supervisorBsOrganization"\\
    \fi
    \},\\
    \fi
        \ifx\@supervisorCsLastname\@empty\relax
    \else
    "Supervisor3": \{ "Last name": "\@supervisorCsLastname",\\
    \ifx\@supervisorCsFirstname\@empty\relax
    \else
    "First name": "\@supervisorCsFirstname",\\
    \fi
    \ifx\@supervisorCsKTHID\@empty\relax
    \else
    "Local User Id": "\@supervisorCsKTHID",\\
    \fi
    \ifx\@supervisorCsEmail\@empty\relax
    \else
    "E-mail": "\@supervisorCsEmail",\\
    \fi
    \ifx\@supervisorCsOrganization\@empty
    \ifx\@supervisorCsSchool\@empty\relax
    \else
    "organisation": \{"L1": "\@supervisorCsSchool",\\
    \ifx\@supervisorCsDepartment\@empty\relax
    \else
    "L2": "\@supervisorCsDepartment"
    \fi
    \}\\
    \fi
    \else
    "Other organisation": "\@supervisorCsOrganization"\\
    \fi
    \},\\
    \fi
        \ifx\@supervisorDsLastname\@empty\relax
    \else
    "Supervisor4": \{ "Last name": "\@supervisorDsLastname",\\
    \ifx\@supervisorDsFirstname\@empty\relax
    \else
    "First name": "\@supervisorDsFirstname",\\
    \fi
    \ifx\@supervisorDsKTHID\@empty\relax
    \else
    "Local User Id": "\@supervisorDsKTHID",\\
    \fi
    \ifx\@supervisorDsEmail\@empty\relax
    \else
    "E-mail": "\@supervisorDsEmail",\\
    \fi
    \ifx\@supervisorDsOrganization\@empty
    \ifx\@supervisorDsSchool\@empty\relax
    \else
    "organisation": \{"L1": "\@supervisorDsSchool",\\
    \ifx\@supervisorDsDepartment\@empty\relax
    \else
    "L2": "\@supervisorDsDepartment"
    \fi
    \}\\
    \fi
    \else
    "Other organisation": "\@supervisorDsOrganization"\\
    \fi
    \},\\
    \fi
    \ifx\@examinersLastname\@empty\relax
        \else
    "Examiner1": \{ "Last name": "\@examinersLastname",\\
    \ifx\@examinersFirstname\@empty\relax
    \else
    "First name": "\@examinersFirstname",\\
    \fi
    \ifx\@examinersKTHID\@empty\relax
    \else
    "Local User Id": "\@examinersKTHID",\\
    \fi
    \ifx\@examinersEmail\@empty\relax
    \else
    "E-mail": "\@examinersEmail",\\
    \fi
    \ifx\@examinersOrganization\@empty
    \ifx\@examinersSchool\@empty\relax
    \else
    "organisation": \{"L1": "\@examinersSchool",\\
    \ifx\@examinersDepartment\@empty\relax
    \else
    "L2": "\@examinersDepartment"
    \fi
    \}\\
    \fi
    \else
    "Other organisation": "\@examinersOrganization"\}\\
    \fi
    \},\\
    \fi
    \ifx\@hostcompany\@empty\relax
    \else
    "Cooperation": \{ "Partner\_name": "\@hostcompany"\},\\
    \fi
    \ifx\@nationalsubjectcategories\@empty\relax
    \else
    \textquotedbl\relax National Subject Categories\textquotedbl\relax: \textquotedbl\relax\@nationalsubjectcategories\textquotedbl\relax,\\
    \fi
    \ifx\@SDGs\@empty%\relax
    \else
    \textquotedbl\relax SDGs\textquotedbl\relax:
    \textquotedbl\relax\@SDGs\textquotedbl\relax,\\
    \fi
    % \ifx\@hostorganization\@empty\relax\else Host organization: \@hostorganization\\\fi
    "Other information": \{"Year": "\the\year", "Number of pages": \char`\"\pageref{#1},\pageref{#2}\char`\"
    \},\\
    \ifx\@copyrightleft\@empty
    "Copyrightleft": "None",\\
    \else
    "Copyrightleft": "\@copyrightleft",\\
    \fi
    "Series": \{
    \ifx\@thesisSeries\@empty\relax
        \else
        	"Title of series": "\@thesisSeries"
        	\ifx\@thesisSeriesNumber\@empty\relax
            \else
            , "No. in series": "\@thesisSeriesNumber"
             \fi
    \fi
    \},\\
        \ifx\@opponentsNamea\@empty\relax
        \else
    "Opponents": \{ "Name": "\@opponentsNames"\},\\
       \fi
        \ifx\@presentationDateAndTimeISO\@empty\relax
        \else
       "Presentation": \{ "Date": "\@presentationDateAndTimeISO"\par
        \ifx\@presentationLanguage\@empty\relax
        \else
        ,"Language":"\@presentationLanguage"\par
        \fi
        \ifx\@presentationRoom\@empty\relax
        \else
        ,"Room": "\@presentationRoom"\par
        \fi
        \ifx\@presentationAddress\@empty\relax
        \else
        ,"Address": "\@presentationAddress"\par
        \fi
        \ifx\@presentationCity\@empty\relax
        \else
        ,"City": "\@presentationCity"
        \fi
        \},\par
    \fi
    "Number of lang instances": \textquotedbl\relax\countsc{lang}\textquotedbl\relax,\\
    \foreach \i in {1,...,\countsc{lang}} {
      "Abstract[\getstored[\i]{lang}]": €€€€\\
      \ifxeorlua
       % if using XeLaTeX or LuaLaTeX get the unprocessed saved abstracts (i.e., in latex form)
      \typestoredx{\i}{abstracts}
      \else
      % if using pdflatex get the processed saved abstracts - otherwise it will have problems with utf-8 characters
      \getstored[\i]{abstracts}
      \fi
    }
    \foreach \i in {1,...,\countsc{lang}} {
      €€€€,\\
      "Keywords[\getstored[\i]{lang}]": €€€€\\
      \getstored[\i]{keywords}
      €€€€,\\
    }
   \}

    % Attach the fordiva.json file
    \IfFileExists{fordiva.json}{
    \attachfile[description={fordiva.json}]{fordiva.json}
    }{}
   \end{flushleft}
\clearpage


 
    %% experiment with dc:description
\newcommand{\myabstract}{abstract: unknown}
 \foreach \i in {1,...,\countsc{lang}} {
  \newcommand{\templangs}{\qgetstored{\i}{lang}}
  \tokenize{\lang}{\templangs}
  \typeout{templangs}
    \typeout{\templangs}
   \typeout{raw qget}
   \typeout{\qgetstored{1}{abstracts}}
   \StrSubstitute{q}{q}{\qgetstored{\i}{abstracts}}[\@myabstract]
    \typeout{myabstract}
    \typeout{\@myabstract}
    \replaceBS{\@myabstract}{\@myabstract}

    \typeout{myabstract after substitution}
    \typeout{\myabstract}
    %\StrSubstitute{\@myabstract}{¢item}{*char'}[\@myabstract]
    
    \replaceBS{\@myabstract}{\@myabstract}
    \typeout{myabstract after cleanup}
    \typeout{\@myabstract}
   %\StrLeft{\@myabstract}{100}[\@myabstract]
    \renewcommand{\myabstract}{\@myabstract}
    %% Convert from three-letter language code to short language code
    \IfEqCase{\templangs}{
    {eng}{\XMPLangAlt{en-US}{pdfsubject={\myabstract}}}%
    {swe}{\XMPLangAlt{sv}{pdfsubject={\myabstract}}}%
    {fre}{\XMPLangAlt{fr-FR}{pdfsubject={\myabstract}}}%
    {spa}{\XMPLangAlt{es-ES}{pdfsubject={\myabstract}}}%
    {ita}{\XMPLangAlt{it}{pdfsubject={\myabstract}}}%
    {nno}{\XMPLangAlt{nn}{pdfsubject={\myabstract}}}%
    {nob}{\XMPLangAlt{nb}{pdfsubject={\myabstract}}}%
    {nor}{\XMPLangAlt{no}{pdfsubject={\myabstract}}}%
    {ger}{\XMPLangAlt{de-DE}{pdfsubject={\myabstract}}}%
    {dan}{\XMPLangAlt{da}{pdfsubject={\myabstract}}}%
    {dut}{\XMPLangAlt{nl}{pdfsubject={\myabstract}}}%
    {est}{\XMPLangAlt{et}{pdfsubject={\myabstract}}}%
    {ukr}{\XMPLangAlt{uk}{pdfsubject={\myabstract}}}%
    {lat}{\XMPLangAlt{la}{pdfsubject={\myabstract}}}%
    {fin}{\XMPLangAlt{fi}{pdfsubject={\myabstract}}}%
    {ice}{\XMPLangAlt{is}{pdfsubject={\myabstract}}}%
    {yid}{\XMPLangAlt{yi}{pdfsubject={\myabstract}}}%
    {lit}{\XMPLangAlt{lt}{pdfsubject={\myabstract}}}%
    {pol}{\XMPLangAlt{pl}{pdfsubject={\myabstract}}}%
    {por}{\XMPLangAlt{pt}{pdfsubject={\myabstract}}}%
    {per}{\XMPLangAlt{fa}{pdfsubject={\myabstract}}}%
    {rum}{\XMPLangAlt{ro}{pdfsubject={\myabstract}}}%
    {hin}{\XMPLangAlt{hi}{pdfsubject={\myabstract}}}%
    {hun}{\XMPLangAlt{hu}{pdfsubject={\myabstract}}}%
    {bul}{\XMPLangAlt{bg}{pdfsubject={\myabstract}}}%
    {alb}{\XMPLangAlt{sq}{pdfsubject={\myabstract}}}%
    {cat}{\XMPLangAlt{ca}{pdfsubject={\myabstract}}}%
    {chi}{\XMPLangAlt{zh}{pdfsubject={\myabstract}}}%
    {ara}{\XMPLangAlt{ar}{pdfsubject={\myabstract}}}%
    {bel}{\XMPLangAlt{be}{pdfsubject={\myabstract}}}%
    {rus}{\XMPLangAlt{ru}{pdfsubject={\myabstract}}}%
    {vie}{\XMPLangAlt{vi}{pdfsubject={\myabstract}}}%
    {scc}{\XMPLangAlt{sr}{pdfsubject={\myabstract}}}% deprecated B code
    {cze}{\XMPLangAlt{cs}{pdfsubject={\myabstract}}}%
    [\typeout{unknown three-letter language code}]
    }

}

}

\makeatother
% Due to parsing problems with Overleaf's checking for balance of
% start and ends of beginning and ending use of "otherlanguage" and
% because babel and polyglossia & biblatex use different names for Norsk and German
% the following new commands have been added

\ifxeorlua
    \newcommand{\babelpolyLangStop}[1]{\end{#1}}
\else
    \newcommand{\babelpolyLangStop}[1]{\end{otherlanguage}}
\fi

\ifxeorlua
   \newcommand{\babelpolyLangStart}[1]{\begin{#1}}
\else
    \newcommand{\babelpolyLangStart}[1]{\begin{otherlanguage}{#1}}
\fi

\ExplSyntaxOn
% Note that this function returns the _string_ stored in the scontents buffer
\cs_new:Npn \qgetstored #1 #2
{
\__scontents_getfrom_seq:nn {#1} {#2}
}

\NewDocumentCommand{\replaceBS}{mm}
 {
  \tl_set_eq:NN #2 #1
  \tl_replace_all:NVn #2 \c_backslash_other_tl { ¢ }
 }
\tl_const:Nx \c_backslash_other_tl { \cs_to_str:N \\ }
\cs_generate_variant:Nn \tl_replace_all:Nnn { NV }

\ExplSyntaxOff
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
% Experimental code for doing a sanity check - to see what default values are still in the document
% these should have been replaced by the author.
%

\makeatletter
% --- Expl3 Definitions for SDG Range Check ---
\ExplSyntaxOn

% Declare expl3 variables for the check process
\int_new:N \l_kththesis_check_min_int      % Stores the minimum allowed value
\int_new:N \l_kththesis_check_max_int      % Stores the maximum allowed value
\int_new:N \l_kththesis_current_item_int   % Stores the current item from the list as an integer
\seq_new:N \g_kththesis_invalid_sdgs_seq    % Stores items from the list that are out of range
\bool_new:N \g_kththesis_all_sdgs_valid_bool % Flag to indicate if all items were within range


% --- Main function to check SDG range ---
% #1 = comma-separated list of SDGs (e.g., "1,9")
% #2 = minimum allowed value (e.g., 1)
% #3 = maximum allowed value (e.g., 17)
\cs_new_protected:Npn \kththesis_check_sdg_range:nnn #1#2#3 {
    %checking~"#1"~"#2"~"#3"\par
    \typeout{checking~#1:~Actual="#1",~Min=#2,~Max=#3} % Debugging: shows in .log file
    % Set effective min/max values for comparison (min-1 and max+1)
    % Note that we have to decrement the first and increment the last
    % as the  \int_compare_p:nNn comparison relations are < and > -- rather than <= and >=
    \int_set:Nn \l_kththesis_check_min_int {#2}
    \int_decr:N \l_kththesis_check_min_int              % Becomes min-1
    \int_set:Nn \l_kththesis_check_max_int {#3}
    \int_incr:N \l_kththesis_check_max_int              % Becomes max+1
    
    % Clear results from previous runs of this function
    \seq_gclear:N \g_kththesis_invalid_sdgs_seq
    \bool_gset_true:N \g_kththesis_all_sdgs_valid_bool % Assume all items are valid until proven otherwise
    \seq_set_split:Nne \l_tmpa_seq { , }  { #1 } % 'e' expansion to expand #1 before splitting
    
    %~value~is:~\seq_use:Nnnn \l_tmpa_seq { ~and~ } { ,~ } { ,~and~ } \par
    % Iterate through each item in the sequence
    \seq_map_variable:NNn \l_tmpa_seq \l_tmpa_tl {
        % For robust error handling check if the input is not a number
        % --- CRITICAL FIX: Check if the item is numeric first ---
        \IfInteger{\l_tmpa_tl}
        { % True: Item is numeric, proceed with comparison
            %l_tmpa_tl~is:~\tl_use:N {\l_tmpa_tl}\par
            \int_set:Nn \l_kththesis_current_item_int {\l_tmpa_tl}
            % Debugging output for each item
            \typeout{ -- Checking~item: \tl_use:N \l_tmpa_tl\ (int: \int_use:N \l_kththesis_current_item_int)}
            % Compare the current item with the min/max range
            % \bool_lazy_and:nTF checks if (item > min-1) AND (item < max+1)
            \bool_lazy_and:nnTF
                { \int_compare_p:nNn { \l_kththesis_current_item_int } > { \l_kththesis_check_min_int } }
                { \int_compare_p:nNn { \l_kththesis_current_item_int } < { \l_kththesis_check_max_int } }
            { % True branch: Item is within range (do nothing, it's valid)
                \typeout{~~~~--~Item~is~within~range.}
            }
            { % False branch: Item is OUT of range
                \typeout{~~~~--~Item~is~OUT~of~range!}
                \bool_gset_false:N \g_kththesis_all_sdgs_valid_bool % Mark the overall check as having invalid items
                \seq_gput_right:Ne \g_kththesis_invalid_sdgs_seq {\l_tmpa_tl} % Add the _value_ of the invalid item to the sequence
            }
        }{
        % False: Item is NOT numeric
            \typeout{ ~-~Checking~item:~\tl_use:N \l_tmpa_tl\ (non-numeric)}
            \bool_gset_false:N \g_kththesis_all_sdgs_valid_bool % Mark overall check as invalid
            \seq_gput_right:Ne \g_kththesis_invalid_sdgs_seq { \l_tmpa_tl } % Add non-numeric item to invalid list
        }
    }
    
}

% --- Wrapper macro for easy calling from standard LaTeX mode ---
% This macro is what you will use in your document.
% #1 = The comma-separated list of SDGs (e.g., from \@SDGs)
% #2 = Minimum allowed value
% #3 = Maximum allowed value
\newcommand{\checkSDGRange}[3]{
    \ExplSyntaxOn % Activate expl3 syntax for the call to the expl3 function
    \tl_if_empty:eTF {#1} {
    Empty~list
    }
    {
        % Call the expl3 core function to perform the check
        \kththesis_check_sdg_range:nnn {#1}{#2}{#3}
    
        % Report results based on the flags set by the expl3 function
        \bool_if:NTF \g_kththesis_all_sdgs_valid_bool
        { % All items were valid
            All~SDGs~are~within~the~range~[#2-#3].
        }
        { % Some items were invalid
            The~following~SDGs~are~out~of~range~[#2-#3]:~\seq_use:Nn \g_kththesis_invalid_sdgs_seq {,~} .
            \PackageWarning{kththesis}{The~following~SDGs~are~out~of~range~[#2-#3]:~\seq_use:Nn \g_kththesis_invalid_sdgs_seq {,~}.~Detected~at~end~of~document~}%
        }
    }
    \ExplSyntaxOff % Deactivate expl3 syntax
}

\newcommand{\checkSDGs}[0]{
\checkSDGRange{\@SDGs}{1}{17}
}
\ExplSyntaxOff % End of all expl3 definitions

% --- Expl3 Definitions for National Subject Categories Check ---
\ExplSyntaxOn

% Declare expl3 variables for the check process
\seq_new:N \g_kththesis_invalid_NSCs_seq    % Stores items from the list that are out of range
\bool_new:N \g_kththesis_all_NSCs_valid_bool % Flag to indicate if all items were within range

\seq_const_from_clist:Nn \c_kththesis_all_NSCs_seq { 1,101,10101,10102,10103,10104,10105,10106,10199,102,10201,10202,10203,10204,10205,10206,10207,10208,10210,10211,10212,10213,10214,10299,103,10301,10302,10303,10304,10305,10307,10308,10399,104,10401,10402,10403,10404,10405,10406,10407,10408,10499,105,10501,10502,10503,10504,10505,10506,10507,10508,10509,10510,10599,106,10601,10604,10605,10606,10607,10608,10609,10610,10611,10612,10613,10614,10615,10616,10699,107,10799,2,201,20101,20102,20103,20104,20105,20106,20107,20109,20110,20199,202,20201,20202,20203,20204,20205,20206,20207,20208,20209,20299,203,20301,20302,20304,20305,20306,20307,20309,20310,20399,204,20402,20403,20405,20406,20407,20499,205,20501,20502,20503,20504,20505,20506,20599,206,20601,20602,20603,20604,20605,20606,20699,207,20702,20703,20704,20705,20707,20799,208,20801,20802,20803,20899,209,20901,20902,20903,20904,20905,20906,20909,20999,210,21002,21003,21004,21005,21099,211,21199,3,301,30101,30102,30103,30104,30105,30106,30107,30108,30109,30110,30111,30112,30113,30114,30115,30116,30117,30118,30199,302,30201,30202,30203,30204,30205,30206,30207,30208,30209,30211,30212,30213,30215,30216,30217,30218,30219,30220,30221,30222,30223,30224,30225,30226,30227,30228,30229,30230,30299,303,30301,30303,30304,30305,30306,30307,30308,30309,30310,30311,30312,30313,30314,30399,304,30401,30402,30403,30499,305,30501,30502,30599,4,401,40101,40102,40103,40104,40105,40106,40107,402,40201,403,40301,40302,40303,40399,404,40401,40402,405,40502,40504,40505,40506,40507,40599,5,501,50101,50102,502,50201,50202,50203,503,50301,50302,50304,50399,504,50401,50402,50404,50405,50406,505,50501,50503,506,50601,50604,507,50701,50702,50703,508,50801,50804,50805,509,50902,50903,50904,50905,50906,50907,50908,50909,50910,50911,50912,50999,6,601,60101,60102,60103,60104,60105,602,60201,60202,60203,60204,60205,60206,60207,603,60301,60302,60303,60304,60306,604,60407,60408,60409,60410,60411,60412,60413,60414,60415,60416,60417,60418,60419,605,60502,60503,60504,60599 }


% --- Main function to check SDG range ---
% #1 = comma-separated list of SDGs (e.g., "1,9")
\cs_new_protected:Npn \kththesis_check_NSCs:n #1 {
    %checking~"#1"\par
    \typeout{checking~#1:~Actual="#1"} % Debugging: shows in .log file

    % Clear results from previous runs of this function
    \seq_gclear:N \g_kththesis_invalid_NSCs_seq
    \bool_gset_true:N \g_kththesis_all_NSCs_valid_bool % Assume all items are valid until proven otherwise
    \seq_set_split:Nne \l_tmpa_seq { , }  { #1 } % 'e' expansion to expand #1 before splitting
    
    %~value~is:~\seq_use:Nnnn \l_tmpa_seq { ~and~ } { ,~ } { ,~and~ } \par
    % Iterate through each item in the sequence
    \seq_map_variable:NNn \l_tmpa_seq \l_tmpa_tl {
        % For robust error handling check if the input is not a number
        % --- CRITICAL FIX: Check if the item is numeric first ---
        \IfInteger{\l_tmpa_tl}
        { % True: Item is numeric, proceed with comparison
            % Compare the current item with the valid values
            \seq_if_in:NVTF \c_kththesis_all_NSCs_seq {\l_tmpa_tl}
            { % True branch: Item is within range (do nothing, it's valid)
                \typeout{~~~~--~Item~is~valid.}
            }
            { % False branch: Item is invalid
                \typeout{~~~~--~Item~is~invalid!}
                \bool_gset_false:N \g_kththesis_all_NSCs_valid_bool % Mark the overall check as having invalid items
                \seq_gput_right:Ne \g_kththesis_invalid_NSCs_seq {\l_tmpa_tl} % Add the _value_ of the invalid item to the sequence
            }
        }{
        % False: Item is NOT numeric
            \typeout{ ~-~Checking~item:~\tl_use:N \l_tmpa_tl\ (non-numeric)}
            \bool_gset_false:N \g_kththesis_all_NSCs_valid_bool % Mark overall check as invalid
            \seq_gput_right:Ne \g_kththesis_invalid_NSCs_seq { \l_tmpa_tl } % Add non-numeric item to invalid list
        }
    }
    
}

% --- Wrapper macro for easy calling from standard LaTeX mode ---
% This macro is what you will use in your document.
% #1 = The comma-separated list of SDGs (e.g., from \@SDGs)
\newcommand{\checkNSCs}[1]{
    \ExplSyntaxOn % Activate expl3 syntax for the call to the expl3 function
    \tl_if_empty:eTF {#1} {
    Empty~list
    }
    {
        % Call the expl3 core function to perform the check
        \kththesis_check_NSCs:n {#1}
    
        % Report results based on the flags set by the expl3 function
        \bool_if:NTF \g_kththesis_all_NSCs_valid_bool
        { % All items were valid
            %All~national~subject~categories~are~valid.
        }
        { % Some items were invalid
            %The~following~national~subject~categories~are~invalid:~\seq_use:Nn \g_kththesis_invalid_NSCs_seq {,~} .
            \PackageWarning{kththesis}{The~following~national~subject~categories~are~invalid:~\seq_use:Nn \g_kththesis_invalid_NSCs_seq {,~}.~Detected~at~end~of~document~}%
        }
    }
    \ExplSyntaxOff % Deactivate expl3 syntax
}

\newcommand{\checknationalsubjectcategories}[0]{
\checkNSCs{\@nationalsubjectcategories}
}
\ExplSyntaxOff % End of all expl3 definitions

% --- Expl3 Definitions for Sanity Check ---
% All expl3 commands and variable declarations must be within \ExplSyntaxOn / \ExplSyntaxOff.
\ExplSyntaxOn

% --- Global Counters and Sequence for Sanity Check Results ---
\int_new:N \g_kth@defaultCount_int       % Counts values that are still at default
\int_new:N \g_kth@totalCheckedCount_int   % Counts total values checked
\seq_new:N \g_kth@unchangedValues_seq     % Stores names of values that are still at default

% --- Helper Macro to Compare a Value with its Default (expl3 syntax) ---
% #1 = A descriptive name for the value (e.g., "Author Name")
% #2 = The actual stored value (will be expanded via 'e' type)
% #3 = The default value (will be expanded via 'e' type)
\cs_new_protected:Npn \kth@check@value:nnn #1#2#3 {
    \typeout{Checking #1: Actual="#2", Default="#3"} % Debugging: shows in .log file
    \int_gincr:N \g_kth@totalCheckedCount_int % Increment global total count
    \str_if_eq:eeTF {#2}{#3} % Robust string comparison (expands both arguments 'e')
    { % True branch: Value is still at default
        \typeout{ -- Still at default value} % Debugging
        \int_gincr:N \g_kth@defaultCount_int % Increment global default count
        \seq_gput_right:Nn \g_kth@unchangedValues_seq {#1} % Add descriptive name to global sequence
    }
    { % False branch: Value has been changed
        \typeout{ -- Value changed (OK)} % Debugging
        % Do nothing, as per requirement "warning message per unchanged value"
    }
}
 
% --- The Main Sanity Check Macro (expl3 version) ---
% This macro runs the checks and issues warnings.
\cs_new_protected:Npn \kth@perform@sanity@check_expl3: {
    % Reset counters and sequence for each run
    \int_gzero:N \g_kth@defaultCount_int
    \int_gzero:N \g_kth@totalCheckedCount_int
    \seq_gclear:N \g_kth@unchangedValues_seq

    % --- Call expl3 helper for each item to check ---
    % Pass the content of the standard LaTeX macros directly.

    % Added checks
    \kth@check@value:nnn {courseCycle}{\@courseCycle}{XXX}
    \kth@check@value:nnn {courseCode}{\@courseCode}{XX100X}
    \kth@check@value:nnn {courseCredits}{\@courseCredits}{XXX}
    \kth@check@value:nnn {programcode}{\@programcode}{TXXXX}
    \kth@check@value:nnn {degreeName}{\@degreeName}{*****Unknown~degree*****}
    \kth@check@value:nnn {subjectArea}{\@subjectArea}{*****Unknown~subject~area*****}
    
    % title related
    \kth@check@value:nnn {title}{\@title}{This~is~the~title~in~the~language~of~the~thesis}
    \kth@check@value:nnn {subtitle}{\@subtitle}{A~subtitle~in~the~language~of~the~thesis}
    \ifinswedish
    \kth@check@value:nnn {alttitle}{\@alttitle}{This is the English translation of the title}
    \kth@check@value:nnn {altsubtitle}{\@altsubtitle}{This is the English translation of the subtitle}
    \else
    \kth@check@value:nnn {alttitle}{\@alttitle}{Detta~är~den~svenska~översättningen~av~titeln}
    \kth@check@value:nnn {altsubtitle}{\@altsubtitle}{Detta~är~den~svenska~översättningen~av~undertiteln}
    \fi

    % --- Author Information ---
    \kth@check@value:nnn {authorsLastname}{\@authorsLastname}{Student}
    \kth@check@value:nnn {authorsFirstname}{\@authorsFirstname}{Fake~A.}
    \kth@check@value:nnn {email}{\@email}{XXXXXXXXXXXX@kth.se}
    \kth@check@value:nnn {kthid}{\@kthid}{u1XXXXXX}
    \kth@check@value:nnn {authorsSchool}{\@authorsSchool}{\schoolAcronym{XXX}}

    \tl_if_empty:NTF \@hostcompany
    { % nothing to do - there is no host company
    }
    { % otherwise, check details of host company
    \kth@check@value:nnn {hostcompany}{\@hostcompany}{Företaget~AB}
    }

    \tl_if_empty:NTF \@hostorganization
    { % nothing to do - there is no host organization
    }
    { % otherwise, check details of host organization
    \kth@check@value:nnn {hostorganization}{\@hostorganization}{XXXNationalLab}
    }
    
    % If there is a second author - add them here:
    \tl_if_empty:NTF \@secondAuthorsLastname
    { % nothing to do - there is no second author
    }
    { % otherwise, check details of second author
    \kth@check@value:nnn {secondAuthorsLastname}{\@secondAuthorsLastname}{Student}
    \kth@check@value:nnn {secondAuthorsFirstname}{\@secondAuthorsFirstname}{Fake~B.}
    \kth@check@value:nnn {secondemail}{\@secondemail}{XXXXXXXXXXXX@kth.se}
    \kth@check@value:nnn {secondkthid}{\@secondkthid}{u1XXXXXX}
    \kth@check@value:nnn {secondAuthorsSchool}{\@secondAuthorsSchool}{\schoolAcronym{XXX}}
    }

    % --- Supervisor Information ---
    \tl_if_empty:NTF \@supervisorAsLastname
    { % nothing to do - there is no second supervisor
    }
    { % otherwise, check details of first supervisor
    \kth@check@value:nnn {supervisorAsLastname}{\@supervisorAsLastname}{Supervisor}
    \kth@check@value:nnn {supervisorAsFirstname}{\@supervisorAsFirstname}{A.~Busy}
    \kth@check@value:nnn {supervisorAsEmail}{\@supervisorAsEmail}{XXXXXXXXXXXX@kth.se}
    \kth@check@value:nnn {supervisorAsKTHID}{\@supervisorAsKTHID}{u1XXXXXX}
    \kth@check@value:nnn {supervisorAsSchool}{\@supervisorAsSchool}{\schoolAcronym{XXX}}
    \kth@check@value:nnn {supervisorAsDepartment}{\@supervisorAsDepartment}{XXX}
    }
    
    % If there is a second supervisor add them here:
    \tl_if_empty:NTF \@supervisorBsLastname
    { % nothing to do - there is no second supervisor
    }
    { % otherwise, check details of second supervisor
    \kth@check@value:nnn {supervisorBsLastname}{\@supervisorBsLastname}{Supervisor}
    \kth@check@value:nnn {supervisorBsFirstname}{\@supervisorBsFirstname}{Another~Busy}
    \kth@check@value:nnn {supervisorBsEmail}{\@supervisorBsEmail}{XXXXXXXXXXXX@kth.se}
    \kth@check@value:nnn {supervisorBsKTHID}{\@supervisorBsKTHID}{u1XXXXXX}
    \kth@check@value:nnn {supervisorBsSchool}{\@supervisorBsSchool}{\schoolAcronym{XXX}}
    \kth@check@value:nnn {supervisorBsDepartment}{\@supervisorBsDepartment}{XXX}
    }

    % If there is a third supervisor add them here:
    \tl_if_empty:NTF \@supervisorCsLastname
    { % nothing to do - there is no third supervisor
    }
    { % otherwise, check details of third supervisor
    \kth@check@value:nnn {supervisorCsLastname}{\@supervisorCsLastname}{Supervisor}
    \kth@check@value:nnn {supervisorCsFirstname}{\@supervisorCsFirstname}{Third~Busy}
    \kth@check@value:nnn {supervisorCsEmail}{\@supervisorCsEmail}{XXXXXXXXXXXX@tu.va}
    \kth@check@value:nnn {supervisorCsOrganization}{\@supervisorCsOrganization}{Timbuktu~University,~Department~of~Pseudoscience}
    }

    % --- Examiner Information ---
    \kth@check@value:nnn {examinersLastname}{\@examinersLastname}{ExaminersLastname}
    \kth@check@value:nnn {examinersFirstname}{\@examinersFirstname}{ExaminersFirstname}
    \kth@check@value:nnn {examinersEmail}{\@examinersEmail}{XXXXXXXXXXXX@kth.se}
    \kth@check@value:nnn {examinersKTHID}{\@examinersKTHID}{u1XXXXXX}
    \kth@check@value:nnn {examinersSchool}{\@examinersSchool}{\schoolAcronym{XXX}}
    \kth@check@value:nnn {examinersDepartment}{\@examinersDepartment}{XXX}

    %  --- SDG and National Subject Categories Information ---
    \kth@check@value:nnn {nationalsubjectcategories}{\@nationalsubjectcategories}{ddddd,~ddddd}
    \kth@check@value:nnn {SDGs}{\@SDGs}{XXX,~XXX}

    % --- Keywords ---
    \kth@check@value:nnn {EnglishKeywords}{\@EnglishKeywords}{KeywordA,~KeywordB,~KeywordC}
    \kth@check@value:nnn {SwedishKeywords}{\@SwedishKeywords}{NyckelordA,~NyckelordB,~NyckelordC}

    %  --- Name of opponent or opponents ---
    % If it not empty and not the default, then we check the other presentation
    % related parameters to see if they have their default values
    \tl_if_empty:NTF \@opponentsNames
    { % nothing to do - there is no opponent named
    }
    {
        \kth@check@value:nnn {opponentsNames}{\@opponentsNames}{Shuting Yu}
        \str_compare:eNeTF {\@opponentsNames} = {Shuting Yu}
        { % Nothing to do - this is the set default
        }
        { % if False - check the other presentation values for defaults
            \kth@check@value:nnn {presentationDateAndTimeISO}{\@presentationDateAndTimeISO}{2022-03-15~13:00}
            \kth@check@value:nnn {presentationLanguage}{\@presentationLanguage}{English}
            % \{eng}
            \kth@check@value:nnn {presentationDateAndTimeISO}{\@presentationDateAndTimeISO}{2025-08-22~10:15}
            \kth@check@value:nnn {presentationRoom}{\@presentationRoom}{3721}
            \kth@check@value:nnn {presentationAddress}{\@presentationAddress}{Lindstedtsvägen~25}
            \presentationCity{Stockholm}
        }
    }


    % --- Issue Warnings based on results (using expl3 variables and sequence) ---
    \int_compare:nNnTF { \g_kth@totalCheckedCount_int } = { 0 }
    { % No values were checked (e.g., if list of checks is empty)
        % No warning needed
    }
    { % Values were checked
        \int_compare:nNnTF { \g_kth@defaultCount_int } = { \g_kth@totalCheckedCount_int } % All values are at default
        { % All values are at default
            \PackageWarning{kththesis}{The~state~of~the~project~is~the~default~configuration,~please~customize~it~for~yourself.~Detected~at~end~of~document~}
        }
        { % Some values are default, some are changed
            \int_compare:nNnTF { \g_kth@defaultCount_int } > { 0 } % Only if there are any unchanged values
            { % There are some unchanged values. Use \seq_use:Nnnn for formatted list.
              % Nnnn means it uses the sequence, then a separator for the last two items,
              % a separator for all items, and a separator for the last two items in a list of 3+.
              % Here: {item1, item2 and item3}
                \PackageWarning{kththesis}{Some~values~are~still~set~at~their~default~value.~Please~review~the~following:~\seq_use:Nnnn \g_kth@unchangedValues_seq {~and~}{,~}{,~and~}.~Detected~at~end~of~document~}%
            }
            { % No unchanged values left (all changed)
                % No action
            }
        }
    }
    \@ifpackagelater{expl3}{2024-03-14}{%
        \checkSDGs{}
    }{%
        % need the expl3 package as of TeX Live 2024 for
        % \tl_if_empty:eTF and \seq_set_split:Nne
        % USed when checking SDGs
    }
    \checknationalsubjectcategories{}
}
\ExplSyntaxOff % End of expl3 definitions

% --- Standard LaTeX wrapper macro for calling the expl3 helper ---
% This makes the expl3-based sanity check callable from standard LaTeX mode.
\ExplSyntaxOn
\NewDocumentCommand{\kthPerformSanityCheck}{}
{%
    \kth@perform@sanity@check_expl3: % Call the expl3 helper (note the colon)
}
\ExplSyntaxOff % Deactivate expl3 syntax
\makeatother

\AtEndDocument{\kthPerformSanityCheck}

\endinput
