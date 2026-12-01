# MNU Final Year Project — LaTeX Report Template

An **unofficial** LaTeX template for the Bachelor of Computer Science Final Year
Project (FYP) report at The Maldives National University. It implements the
handbook formatting rules so you can focus on writing:

- A4, 1-inch margins, 12 pt Times New Roman, 1.5 line spacing
- Official cover page and title page, generated from one details file
- Centred, uppercase, numbered chapter titles (`1. INTRODUCTION`)
- Faculty name and page number in the footer; roman numerals for the front matter
- APA 7 references (biblatex + biber)
- Lists of contents, tables, figures, abbreviations **and appendices**
- Signed PDF forms (declaration, proposal, log sheets) inserted as pages, with
  placeholders until you have them
- Syntax-highlighted code listings (minted) in JetBrains Mono

---

## 1. Folder layout

```
MNU_FYP_LaTeX_Template/
├── main.tex                  ← master file: compile THIS one
├── config/
│   ├── details.tex           ← ✏️  your title, name, ID, supervisor, date
│   └── preamble.tex          ← packages & formatting (normally leave alone)
├── preliminary/
│   ├── cover.tex             ← official cover page (auto-filled)
│   ├── titlepage.tex         ← title page (auto-filled)
│   ├── acknowledgements.tex  ← ✏️
│   ├── abstract.tex          ← ✏️
│   └── abbreviations.tex     ← ✏️
├── chapters/                 ← ✏️  one file per chapter
│   ├── 1_introduction.tex
│   ├── 2_literature_review.tex
│   ├── 3_methodology.tex
│   ├── 4_design.tex
│   ├── 5_implementation_results.tex
│   └── 6_conclusion.tex
├── appendices/
│   ├── a_example.tex         ← example appendix written in LaTeX
│   └── logsheets/            ← put Log_Sheet_01.pdf, 02, ... here
├── media/
│   ├── images/               ← your figures (logo.jpg already included)
│   ├── pdfs/                 ← Project_Declaration_Form.pdf, Project_Proposal_Submission_Form.pdf
│   └── fonts/                ← JetBrains Mono, bundled
├── references.bib            ← ✏️  your BibTeX references
├── .latexmkrc                ← build settings (LuaLaTeX + shell-escape + biber)
└── .github/workflows/build_pdf.yml   ← optional automatic PDF build on GitHub
```

## 2. Getting started

1. **Fill in `config/details.tex`.** Your title, name, student ID, supervisor and
   submission date go here, and they are used on the cover page, title page and PDF
   metadata.
2. **Write your chapters** in `chapters/`. Each file has guidance comments
   (`% GUIDANCE: ...`) and working examples of figures, tables, code, equations and
   citations. Delete the placeholder text as you go.
3. **Add references** to `references.bib`, and cite with `\parencite{key}` →
   (Author, 2024) or `\textcite{key}` → Author (2024). Only cited entries appear in
   the References list.
4. **Add your signed forms** to `media/pdfs/` and `appendices/`, using the file
   names in `main.tex`. A boxed **PLACEHOLDER** page appears until each file exists,
   so the report always compiles.
5. **Compile** (see below).

> ⚠️ **Three requirements catch most people out:**
> 1. The engine must be **LuaLaTeX**. pdfLaTeX will fail, and XeLaTeX is untested.
> 2. **`-shell-escape`** must be enabled, because minted calls Python to colour code.
> 3. The bibliography is built by **biber**, not BibTeX.
>
> The included `.latexmkrc` sets all three. If you use `latexmk`, it is handled for you.

---

## 3. How to compile

### Option A — Overleaf (easiest, nothing to install)

1. Zip the whole template folder. Then, on Overleaf, choose **New Project → Upload Project** and select the zip.
2. Open **Menu** (top left) and set:
   - **Compiler:** `LuaLaTeX`
   - **Main document:** `main.tex`
   - **TeX Live version:** the latest available
3. Click **Recompile**.

Overleaf already enables shell-escape and has Pygments, so minted works out of
the box. Overleaf does not have Times New Roman, so the template falls back to
*TeX Gyre Termes*, which has identical metrics and therefore the same page breaks.

### Option B — On your own computer

**1. Install a TeX distribution**

| OS      | Install |
|---------|---------|
| Windows | [TeX Live](https://tug.org/texlive/windows.html) (recommended, choose the *full* scheme) or [MiKTeX](https://miktex.org/download) |
| macOS   | [MacTeX](https://tug.org/mactex/) |
| Linux   | `sudo apt install texlive-full` (Debian/Ubuntu) or TeX Live from tug.org |

MiKTeX users: enable *"Install missing packages on-the-fly"*, and install a Perl
(e.g. Strawberry Perl), because `latexmk` needs it.

**2. Install Python 3** (needed for minted's syntax highlighting)

Install Python 3 from [python.org](https://www.python.org/downloads/). On Windows,
tick *"Add python.exe to PATH"* during setup. TeX Live 2024 and later ship minted's
Python helper (`latexminted`) with Pygments included, so you usually don't need any
`pip install`. On older distributions, also run:

```bash
pip install Pygments
```

**3. Build**

Open a terminal **in the template folder** and run:

```bash
latexmk main.tex
```

That's it: `latexmk` reads `.latexmkrc`, runs LuaLaTeX, then biber, then LuaLaTeX
again until all references settle, and writes **`main.pdf`**.

Other useful commands:

```bash
latexmk -pvc main.tex   # watch mode: rebuild on every save and refresh the viewer
latexmk -c              # delete auxiliary files (keeps main.pdf)
latexmk -C              # delete auxiliary files AND main.pdf
```

**Without latexmk (manual sequence)**, run these four commands in order:

```bash
lualatex -shell-escape main.tex
biber main
lualatex -shell-escape main.tex
lualatex -shell-escape main.tex
```

Run all four again after you add new citations, figures or chapters.

### Option C — VS Code + LaTeX Workshop

1. Install the **LaTeX Workshop** extension.
2. Add this to your VS Code `settings.json` so it uses the template's `.latexmkrc`:

```json
"latex-workshop.latex.recipes": [
  { "name": "latexmk (.latexmkrc)", "tools": ["latexmk-rc"] }
],
"latex-workshop.latex.tools": [
  { "name": "latexmk-rc", "command": "latexmk", "args": ["%DOC%"] }
]
```

3. Open `main.tex` and press **Ctrl+Alt+B** to build, or just save. Use **Ctrl+Alt+V** to preview.
   Ctrl+click in the PDF jumps to the source (SyncTeX is enabled).

### Option D — Automatic builds on GitHub

If you keep the report in a GitHub repository, `.github/workflows/build_pdf.yml`
compiles it on every push. Download the PDF from the run's **Artifacts** section.
When you push a git tag (e.g. `v1.0`), the PDF is also attached to a GitHub Release.

---

## 4. Writing cheat-sheet

| Task | How |
|------|-----|
| Figure | Put `diagram.png` in `media/images/`, then `\includegraphics[width=0.8\linewidth]{diagram.png}` inside a `figure` environment (see Chapter 3) |
| Table | `table` + `tabular`/`tabularx` with `\toprule`, `\midrule`, `\bottomrule` (see Chapter 2) |
| Wide table | Wrap it in `\begin{landscape} ... \end{landscape}` (see Chapter 4) |
| Code listing | `listing` + `minted` (see Chapter 5); a whole file: `\inputminted{python}{src/app.py}` |
| Inline code | `\texttt{name}` or `\mintinline{python}\|x = 1\|` |
| Cross-reference | `\label{fig:x}` after `\caption`, then `Figure~\ref{fig:x}` |
| Citation | `\parencite{key}`, `\textcite{key}`, `\parencite[p.~5]{key}` |
| New chapter | Create `chapters/7_x.tex` with `\chapter{Title}\label{ch:x}`, then `\input{chapters/7_x}` in `main.tex` |
| New LaTeX appendix | Copy `appendices/a_example.tex`, then `\input` it after `\appendix` |
| New PDF appendix | `\pdfappendixhead{app:label}{Title}` then `\includepdfsafe{path.pdf}`, or `\includepdfsafe[1-6]{path.pdf}` for selected pages |
| Abbreviation | Add a row `ABBR & Meaning \\` in `preliminary/abbreviations.tex` |
| List of Listings | Uncomment the `\listoflistings` block in `main.tex` |

Appendices are lettered **A, B, C, …** in the order they appear in `main.tex`.

---

## 5. Troubleshooting

| Symptom | Fix |
|---------|-----|
| `fontspec requires either XeTeX or LuaTeX` | You compiled with pdfLaTeX. Switch the compiler to **LuaLaTeX**. |
| `Package minted Error: You must invoke LaTeX with the -shell-escape flag` | Use `latexmk` (which reads `.latexmkrc`), or add `-shell-escape` to your lualatex command / editor recipe. |
| `minted Python executable requires minted.sty >= 3.8.0` | Your `latexminted` helper is newer than `minted.sty`. Update TeX Live: `tlmgr update --self --all` (on MiKTeX, use the Console's *Updates* tab). If you once ran `pip install latexminted`, remove it with `pip uninstall latexminted` so the TeX-bundled copy is used. |
| Code appears without colours | minted couldn't run Python. Check that `python --version` works in a terminal, and see the two rows above. |
| References show as **bold keys** / `[?]` | biber hasn't run. Use `latexmk`, or run `biber main` then LuaLaTeX twice. |
| `??` instead of figure/section numbers | Compile once more, because cross-references need two passes. |
| Strange errors after a big change | `latexmk -C`, delete any `_minted*` folder, and rebuild. |
| A PLACEHOLDER page appears | The PDF named on that page is missing. Check the path and the file name's capitalisation. |
| Image not found | Put it in `media/images/` and check the extension (`.png` vs `.PNG`). |
| First build is slow | LuaLaTeX caches fonts on the first run. Later builds are faster. |

---

## 6. Credits & licences

- Template structure derived from a completed MNU FYP report.
- JetBrains Mono: SIL Open Font License 1.1.
- The university logo belongs to The Maldives National University. Use it only
  for official university submissions.

This template is not an official MNU document. Always check the latest FYP
handbook and your supervisor's instructions, which take precedence.
