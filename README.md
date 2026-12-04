<div align="center">

<img src="https://raw.githubusercontent.com/neu-data/.github/main/assets/banner.svg" alt="Chisqor Consulting Ltd" width="100%" />

# Chisqor LaTeX document template

**Reports, proposals and technical notes in the Chisqor house style — ready for Overleaf.**

[![Open in Overleaf](https://img.shields.io/badge/Open%20in-Overleaf-055F56?style=flat&logo=overleaf&logoColor=white)](https://www.overleaf.com/docs?snip_uri=https://raw.githubusercontent.com/neu-data/latex-report-template/main/overleaf.zip)
![LaTeX](https://img.shields.io/badge/LaTeX-document%20class-0B376C?style=flat&logo=latex&logoColor=white)
![Chisqor](https://img.shields.io/badge/Chisqor-brand-04242F?style=flat)

</div>

---

## Two styles, one class

Pick the look with a single class option:

| `\documentclass[style1]{chisqor}` — **default** | `\documentclass[style2]{chisqor}` |
|---|---|
| Matches the **Chisqor Quarto report** | Matches the **Chisqor PowerPoint template** |
| ![Style 1](examples/preview-style1.png) | ![Style 2](examples/preview-style2.png) |
| Teal top strip, navy cover band with white title | White cover, teal title, logo and rule |
| Navy headings over teal rules, blue sub-sections | Teal headings, blue sub-sections (Century Gothic look) |
| Abstract box, dotted table of contents | Summary box |
| Navy header row with striped table body | Navy header row with booktabs rules |
| Footer: *Chisqor Consulting Ltd · Insight. Impact. Innovation.* | Footer: *Chisqor \| #ClearDataClearImpact* |
| Example: [`main.tex`](main.tex) → [PDF](examples/example-style1.pdf) | Example: [`main-style2.tex`](main-style2.tex) → [PDF](examples/example-style2.pdf) |

## What you get in both

- **Cover page** — logo, title and subtitle, "Prepared for" client, author and affiliation, date, reference, version, classification and Chisqor contact line
- **Headers and footers** — document title and logo above a teal rule; page `n / total`
- **`\abstract{}`** printed as a summary box after the cover
- **`keyfindings`** and **`chisqornote`** boxes
- **Navy table header rows** with `\chisqorheader` and `\chisqorth{}`
- **Closing copyright page** with `\chisqorcopyrightpage`
- Author–year references with biblatex

## Use it on Overleaf

Click **Open in Overleaf** above, or download [`overleaf.zip`](overleaf.zip) and use **New Project → Upload Project**. Overleaf's default **pdfLaTeX** compiler and biber are used automatically.

The project contains both examples. `main.tex` (style 1) compiles by default; to see style 2, open **Menu → Main document** and choose `main-style2.tex`, or change `style1` to `style2` in the first line of `main.tex`.

## Use it locally

```bash
git clone https://github.com/neu-data/latex-report-template.git my-report
cd my-report
latexmk -pdf main.tex
```

## Front matter

```latex
\documentclass[style1, report]{chisqor}   % style1 | style2; report | proposal | note; draft; nocover

\title{Report Title}
\subtitle{Short descriptive subtitle}
\author{Analyst Name}
\affiliation{Chisqor Consulting Ltd}
\client{Client organisation}
\reference{NDC-2026-000}
\version{1.0}
\confidentiality{Confidential}
% \date{29-04-2026}                   % defaults to today, DD-MM-YYYY
\abstract{Executive summary shown in a box after the cover.}

\begin{document}
\maketitle
...
\chisqorcopyrightpage
\end{document}
```

## Building blocks

```latex
\begin{keyfindings}
  \begin{itemize}
    \item Finding one, with its size and uncertainty.
  \end{itemize}
\end{keyfindings}

\begin{chisqornote}[Reproducibility]
  All results were produced from version-controlled code.
\end{chisqornote}

\begin{tabular}{lrr}
  \toprule
  \chisqorheader \chisqorth{Group} & \chisqorth{N} & \chisqorth{\%} \\
  \midrule
  Overall & 1,200 & 84.2 \\
  \bottomrule
\end{tabular}
```

Add `draft` to the class options for a DRAFT watermark.

---

<div align="center">

**Chisqor Consulting Ltd** · *Insight. Impact. Innovation.*
[chisqor.com](https://chisqor.com) · [info@chisqor.com](mailto:info@chisqor.com)

</div>
