# CV

LaTeX CV built on the `llresume` class. Keep it to one A4 page.

## Files

- `CV.tex`: all content and layout customizations. Edit this file only.
- `CV-photo.tex`: defines `\withphoto` and inputs `CV.tex` to build the version with the profile photo.
- `versions/`: git-ignored tailored versions of the CV, one folder each (e.g. `versions/warwick/`, `versions/ineco/`), as standalone copies of `CV.tex`, alongside that application's other documents such as motivation letters. Never commit them. Build from inside the folder with `TEXINPUTS=../..:` so `llresume.cls` and `photo.jpg` resolve.
- `llresume.cls`: vendored class, left unmodified. Overrides live in the `CV.tex` preamble.
- `clean.sh`: deletes LaTeX build byproducts (`.aux`, `.log`, `.fls`, `.fdb_latexmk`, …) in the repo and `versions/`, keeping PDFs. `.githooks/post-commit` runs it after every commit; enable it in a fresh clone with `git config core.hooksPath .githooks`.
- `photo.jpg`: square crop of the original photo, used by the photo version. It is git-ignored, as are `CV-photo.pdf` and every other image: the repo is public and the photo stays private.

## Build

TeX is not installed on the host. Build with the TeX Live container:

```sh
podman run --rm -v "$PWD":/w:Z -w /w docker.io/texlive/texlive:latest \
  sh -c 'latexmk -pdf -interaction=nonstopmode CV.tex && latexmk -pdf -interaction=nonstopmode CV-photo.tex'
```

After every change, check that both PDFs are still one page (`pdfinfo CV.pdf | grep Pages`), that the log has no `Overfull \vbox`, and look at a render (`pdftoppm -png -r 100 CV.pdf out`). Watch for single words wrapping onto their own line.

## Layout

- Two fixed columns (`leftcolumn`, `rightcolumn`, `\printcolumns`) replace the class's `multicols` pane, which split the unbreakable section boxes unpredictably.
- The left column is mirrored toward the dotted divider: right-aligned text, section tags pointing right, icons on the inner edge. This is intentional design; keep it.
- Left: Work experience, Languages. Right: Education, Projects, Skills. The right column is the taller one, so new content usually has to be balanced or trimmed.
- Entries use `\job{title}{organization}{dates}{\point{...}...}`. `\point` is a plain paragraph: no bullet markers.
- `\emph` is bold accent red. Use it only on key results and technologies, at most once or twice per entry.
- The photo version shrinks `\photosize` to 1.8cm so the header doesn't push the columns onto a second page.
- Don't use `compact` mode or the class's `\boxedlabel`, which references undefined lengths and fails to compile.

## Content rules

The owner has corrected overstated claims. Keep every line exactly as strong as the reality:

- Sparsity used Bitbucket Pipelines, not Gitea; Gitea was the Computer Architecture Department internship.
- GRAPH-DECIDE: the owner worked as the link to the academic and EUROCONTROL advisors and drew on their help. They did not coordinate those partners or bring them into the project.
- UTG-CNTIC: the owner extended an existing app; they did not build it.
- Kofre (AS-Project) was a group project.
- Don't label Sparsity as part-time, and don't list tools the owner hasn't actually used.
- Ask before inventing metrics or details; ask for real numbers instead.
