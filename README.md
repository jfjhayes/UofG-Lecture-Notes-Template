# University of Glasgow lecture-notes template

Lecture notes in the [kaobook](https://github.com/fmarotta/kaobook) layout (wide
margin for notes, references and small figures) with University of Glasgow brand
colours. It produces two PDFs from the same source:

| Compile | To get |
|---|---|
| `main.tex` | The notes |
| `solutions.tex` | Tutor solutions to the end-of-chapter problems, taken from the notes |

## Starting a new course

1. On Overleaf: New Project → Upload Project → this zip. Menu → Settings: **Compiler
   pdfLaTeX**, Main document `main.tex`. Recompile.
2. Edit **`tex/course.sty`**: course code and title, lecturer, session, `.bib` files.
3. Replace `chapters/01-example.tex` with your own chapters (copy it as a starting
   point: it uses every command once, with comments) and list them in `main.tex`
   with `\include{chapters/...}`.
4. Put symbols in `tex/notation.sty`, references in `bib/`, photographs and plots
   in `figures/photos/` and `figures/generated/`, and short answers in
   `appendices/answers.tex`.

You should not need to edit `tex/uofgnotes.sty` (the style), `solutions.tex`,
`latexmkrc` or the kaobook files `tex/kao*`.

**Tutor solutions:** Menu → Main document → `solutions.tex`, Recompile, then switch
back to `main.tex`. If it says `main.sol not found`, compile `main.tex` once first.

**Faster compiles:** uncomment `\includeonly{...}` near the top of `main.tex` and name
the chapters you are working on.

## Files

| Path | Contents |
|---|---|
| `main.tex` | The notes: title page, contents, chapters, answers, references |
| `solutions.tex` | Tutor solutions (never needs editing) |
| `tex/course.sty` | **Everything specific to the course** |
| `tex/notation.sty` | Symbol commands, e.g. `\fc` for f<sub>c</sub> |
| `tex/uofgnotes.sty` | The style: colours, title page, boxes, margin notes, problems |
| `tex/kao*`, `tex/kaobook.cls` | kaobook class (LPPL), patched to compile with LaTeX 2025 and later |
| `chapters/`, `appendices/`, `bib/`, `figures/` | Content |
| `latexmkrc` | Tells LaTeX where `tex/` is; compiles the notes before the solutions |

## Commands

| Command | Gives |
|---|---|
| `\begin{keyresult}[subtitle] … \end{keyresult}` | Blue box for a result students should know |
| `\begin{workedexample}[label=we:…]{Title} … \solutionpart … \end{workedexample}` | Numbered worked example |
| `\begin{pitfall}[subtitle]`, `\begin{inpractice}[subtitle]` | Pink "Common pitfall", green "In practice" boxes |
| `\begin{outcomes} \item … \end{outcomes}` | "By the end of this chapter you should be able to" |
| `\begin{chaptersummary} \item … \end{chaptersummary}` | "Key points" |
| `\historynote{…}`, `\marginterm{Heading}{…}` | History note, definition, in the margin |
| `\quickcheck{question}{answer}` | Margin question, answer upside down |
| `\sidecite{key}`, `\sidecite[][p.~5]{key}` | Reference in the margin, with a page |
| `\parencite[p.~5]{key}`, `\textcite{key}` | (Author year, p. 5), Author (year) in the text |
| `\begin{marginfigure} … \end{marginfigure}` | Figure in the margin (`figure`: main text) |
| `\begin{problem}[1–3]\label{p:…} … \end{problem}` then `\begin{solution} … \end{solution}` | End-of-chapter problem; the solution goes only into the tutor solutions |
| `\begin{answerlist} \item[P\ref{p:…}] … \end{answerlist}` | Short answers (appendix) |
| `\checkref{…}` | Pink [check: …] marker for anything still to verify |
| `\cref{fig:…}` | "Figure 1.2" (also equations, tables, sections, worked examples, problems) |

Every margin command takes an optional vertical shift first, e.g. `\historynote[-1cm]{…}`
to move it up when two margin items collide. Inside boxes, captions and margin notes,
cite with `\parencite` rather than `\sidecite`. Margin figures are safest straight
after a `\section` heading.

The footer reads *Draft of (date) · not yet approved for distribution*; both parts are
set in `tex/course.sty`. Units use siunitx: `\SI{10}{kHz}`, `\num{3e8}`, `\ang{3}`.

Brand colours, for diagrams: `UofGBlue` (primary), `UofGDarkBlue`, `UofGDarkPink`,
`UofGDarkGreen`, `UofGDarkPurple`, `UofGDarkRed`, and `UofGLightBlue`, `UofGLightPink`,
`UofGLightGreen`, `UofGLightPurple`, `UofGLightYellow`.
