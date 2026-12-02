# UofG Lecture Notes Template

A LaTeX template for course notes following UofG branding, built on
[kaobook](https://github.com/fmarotta/kaobook). `main.tex` builds the notes and
`solutions.tex` builds the tutor solutions to the end-of-chapter problems.

<p>
  <img src="docs/title-page.png" width="45%" alt="Title page">
  <img src="docs/example-page.png" width="45%" alt="A page from the ENG4185 radar notes">
</p>

*From ENG4185/5072 Radar & Electro-Optic Systems 4/M notes.*

## Building

Needs pdfLaTeX, biber and a recent TeX distribution (TeX Live 2025 or later).

On Overleaf, upload the project, set the compiler to pdfLaTeX and the main document
to `main.tex`. For the solutions, switch the main document to `solutions.tex`.

Locally:

```
latexmk -pdf main.tex
latexmk -pdf solutions.tex
```

## MWE

Set the course details in `tex/course.sty`:

```latex
\coursecode{ENG1234}
\coursetitle{Course 1}
\lecturer[firstname.lastname@glasgow.ac.uk]{Firstname Lastname}
\addbibresource{bib/references.bib}
```

Write a chapter, e.g. `chapters/01-intro.tex`:

```latex
\chapter{Introduction}\label{ch:intro}

It was the best of times it was the worst of times \sidecite{key}.

\begin{keyresult}
  $e = mc^2$
\end{keyresult}

\begin{problem}[1]\label{p:intro-1}
  How much energy is in a \SI{40}{g} biscuit? Should you eat it?
\end{problem}
\begin{solution}
  About \SI{3.6e15}{J}. Yes.
\end{solution}
```

and include it in `main.tex` with `\include{chapters/01-intro}`. The solution only
appears in the solutions PDF.

`chapters/01-example.tex` uses every command in the template, with comments.

## Acknowledgement

Built on kaobook v0.9.8 by Federico Marotta (https://github.com/fmarotta/kaobook),
which is based on Ken Arroyo Ohori's doctoral thesis and the Tufte-LaTeX class and
was adapted for LaTeX Templates by Vel. kaobook is distributed under the LaTeX
Project Public License 1.3c (`tex/LICENSE-kaobook-LPPL.txt`).

`tex/kaobook.cls`, `tex/kao.sty` and `tex/kaorefs.sty` have been modified to compile
with LaTeX 2025 and later.  Originals are available from the kaobook repository.

## Licence

MIT (see `LICENSE`), except the kaobook files, which stay under the LPPL. The
University of Glasgow logo is included for use by UofG staff under the University's
brand guidelines and is not covered by either licence.

## Author

James Hayes, James Watt School of Engineering, University of Glasgow
(j.hayes.1@research.gla.ac.uk).
