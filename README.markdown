# ICIS LaTeX Template

![ICIS 2024](https://img.shields.io/badge/ICIS-2024%20Bangkok-blue)
![ICIS 2025](https://img.shields.io/badge/ICIS-2025%20Nashville-blue)
![ICIS 2026](https://img.shields.io/badge/ICIS-2026%20Lisbon-blue)
![XeLaTeX](https://img.shields.io/badge/engine-XeLaTeX-green)

A LaTeX class for ICIS (International Conference on Information Systems) paper submissions,
supporting both blind review and camera-ready (final) formats from a single file.

## Requirements

- **XeLaTeX** — required for Georgia font support
- **Biber** — required for bibliography (bundled with TeX Live / MiKTeX)
- **Georgia font** installed on the system
  - macOS/Windows: pre-installed
  - Ubuntu/Debian: `sudo apt-get install msttcorefonts`

## Usage

### Blind review submission

```latex
\documentclass{icis}

\title{Your Paper Title}
\shorttitle{Short Title Up To 8 Words}   % page header
\researchtype{Completed Research Paper}  % shown below title
\conference{Forty-Seventh International Conference on Information Systems, Lisbon, Portugal 2026}

\addbibresource{references.bib}
\begin{document}
\maketitle
...
\printbibliography
\end{document}
```

Authors and abstracts must NOT appear in the blind review file (ICIS policy).
If `\begin{abstract}` is present, it is silently suppressed with a compile warning.

### Camera-ready (final) submission

```latex
\documentclass[final]{icis}

\title{Your Paper Title}
\shorttitle{Short Title Up To 8 Words}
\researchtype{Completed Research Paper}
\conference{Forty-Sixth International Conference on Information Systems, Nashville, Tennessee, USA 2025}

\addauthor{Full Name}{Institution, Country}{email@example.com}
\addauthor{Second Author}{Institution, Country}{email@example.com}

\addbibresource{references.bib}
\begin{document}
\maketitle

\begin{abstract}
Your abstract text here (≤150 words).
\emph{\textbf{Keywords:} keyword1, keyword2}
\end{abstract}
...
\printbibliography
\end{document}
```

Switching from submission to final only requires:
1. Change `\documentclass{icis}` → `\documentclass[final]{icis}`
2. Add `\addauthor{}{}{}`  for each author
3. Update `\conference{}` if needed
4. Add `\begin{abstract}...\end{abstract}`

## Compilation

```
xelatex paper.tex
biber paper
xelatex paper.tex
xelatex paper.tex   # third pass resolves biblatex labels
```

## Figures and Tables

Use standard LaTeX `\caption` and `\label` — `\ref{}` works normally:

```latex
\begin{figure}[htbp]
  \centering
  \includegraphics[width=0.8\textwidth]{figure.png}
  \caption{Caption text here.}
  \label{fig:example}
\end{figure}

\begin{table}[htbp]
  \centering
  \begin{tabular}{...}
    ...
  \end{tabular}
  \caption{Table caption.}
  \label{tab:example}
\end{table}
```

Caption style (bold, period separator) is applied automatically by the class.

## Citations

Use biblatex commands:

| Command | Output |
|---------|--------|
| `\autocite{key}` | (Author, Year) |
| `\parencite{key}` | (Author, Year) |
| `\textcite{key}` | Author (Year) |
| `\citeauthor{key}` | Author |
| `\citeyear{key}` | Year |

## Class options summary

| Option | Effect |
|--------|--------|
| *(none)* | Blind review — no authors, abstract suppressed |
| `final` | Camera-ready — authors and abstract shown |

## Ubuntu font note

If XeLaTeX complains about `Ligatures={Common,TeX}`, replace in your preamble:

```latex
\setmainfont[Ligatures={Common,TeX}]{Georgia}
→
\setmainfont{Georgia}
```
