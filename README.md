# CV — Zhanbo Shen

LaTeX source of my CV. Every push to `main` compiles it with GitHub Actions and
publishes it at

**<https://mlevngr.github.io/cv/Zhanbo_Shen_CV.pdf>**

which is what the CV button on <https://mlevngr.github.io> links to.

## Editing

| What                       | File                         |
| -------------------------- | ---------------------------- |
| Name, headline, contacts   | `cv.tex`                     |
| Section order              | the `\input` lines in `cv.tex` |
| Profile                    | `sections/summary.tex`       |
| Experience                 | `sections/experience.tex`    |
| Education                  | `sections/education.tex`     |
| Publications               | `sections/publications.tex` (commented out until the first paper) |
| Projects                   | `sections/projects.tex`      |
| Skills                     | `sections/skills.tex`        |
| Layout, colours, macros    | `zscv.sty`                   |

Entry macros (defined in `zscv.sty`):

```latex
\cventry{dates}{role}{organisation}{location}{body}        % body: itemize or {}
\cvproject{dates}{title}{one-liner}{where}{tags}{body}
\cvpub{authors}{title}{venue}{year}{url or empty}
\cvskill{group}{items}                                       % inside \begin{cvskills}
```

Bullets inside `itemize` are drawn as small spikes; section titles carry an
action-potential glyph. Colours are Catppuccin Latte, matching the homepage.

## Building locally

Needs a TeX Live with `fira`, `fontawesome5`, `tikz`, `enumitem`, `needspace`.

```sh
make          # build/cv.pdf
make watch    # rebuild on save
```

## One-time GitHub setup

1. Create the repository `Mlevngr/cv` (public, so GitHub Pages works on a free plan).
2. *Settings → Pages → Build and deployment → Source: **GitHub Actions***.
3. Push. The *Build CV* workflow compiles the PDF and deploys it.
