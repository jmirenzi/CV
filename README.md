# CV

LaTeX source for my CV. Content and styling are kept separate, so trying a new template only means changing one line.

```
cv.tex                  main document: picks the template + colour
content/info.tex        name, tagline, contact rows
content/cv-body.tex     all sections (template-agnostic macros)
templates/business/     LaTeX rebuild of the "Business CV" Word template
fonts/                  Public Sans (OFL), used by the business template
```

## Build

Requires LuaLaTeX (MiKTeX or TeX Live) and latexmk.

```powershell
latexmk cv.tex
```

The PDF is written to `build/cv.pdf`.

## Publishing

Every push to `main` builds the CV with GitHub Actions ([.github/workflows/publish.yml](.github/workflows/publish.yml)) and deploys it to GitHub Pages:

- https://jmirenzi.github.io/CV/cv.pdf

One-time setup: Settings → Pages → Source: "GitHub Actions".

## Colours

`\documentclass[navy]{business}`. The options are `navy`, `blue`, `black`, `burgundy`, `green` and `orange`, matching the six Word versions.
