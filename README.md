# CV — Zhanbo Shen

LaTeX source of my CV. Every push to `main` compiles it with GitHub Actions and
publishes it at

**<https://mlevngr.github.io/cv/Zhanbo_Shen_CV.pdf>**

which is what the CV button on <https://mlevngr.github.io> links to.

## Editing

| What                       | File                         |
| -------------------------- | ---------------------------- |
| Name, tagline, contacts    | `cv.tex`                     |
| Section order              | the `\input` lines in `cv.tex` |
| Research statement         | `sections/summary.tex`       |
| Positions (incl. teaching) | `sections/experience.tex`    |
| Publications               | `sections/publications.tex`  |
| Education                  | `sections/education.tex`     |
| Projects                   | `sections/projects.tex`      |
| Skills                     | `sections/skills.tex`        |
| Layout, colours, macros    | `zscv.sty`                   |

Macros (defined in `zscv.sty`):

```latex
\cvsection{Title}                                          % red title + hairline
\cvtext{paragraph}                                         % free text in a section
\cventry{dates}{role}{organisation}{detail line}{body}     % body: itemize or {}
\cvproject{dates}{title}{one-liner}{where}{tools}{body}
\cvpub[label]{authors}{title}{venue}{year}{url or empty}  % numbered [1], [2], ...
\cite{label}                                               % -> [n] of that publication
\cvskill{group}{items}
```

## Design

- One accent colour, TU/e red (RGB 200,25,25, as in the TU/e Beamer theme), only
  on the section titles and the spike under the header; everything else is
  black and neutral grey.
- One signature element: a single biphasic, point-symmetric spike on the red
  rule under the name (`\cvspikerule` in `zscv.sty`). `\cvspikeat`,
  `\cvspikeh`, `\cvspikes` and `\cvspikep` set its position, height, width and
  lobe shape; `\cvspikec` sharpens the tips without changing the return to rest.
- Full-width layout, section titles above their content.
- XCharter for reading; IBM Plex Sans for the name, titles and dates.

## Building locally

Needs a TeX Live with `xcharter`, `plex`, `tikz`, `enumitem`, `needspace`.

```sh
make          # build/cv.pdf
make watch    # rebuild on save
```

## One-time GitHub setup

1. Create the repository `Mlevngr/cv` (public, so GitHub Pages works on a free plan).
2. *Settings → Pages → Build and deployment → Source: **GitHub Actions***.
3. Push. The *Build CV* workflow compiles the PDF and deploys it.
