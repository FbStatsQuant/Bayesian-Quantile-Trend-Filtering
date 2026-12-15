# Bayesian Quantile Trend Filtering via Proximal Mappings

Felipe Bedoya · Eric C. Chi · Meng Li

[Read the manuscript](main.pdf) · [Section sources](sections/) · [Figures](figures/) · [Reproduction guide](../REPRODUCING.md) · [Formal proofs](../lean/)

The authors reserve rights to the manuscript. The software license is in [LICENSE](../LICENSE).

## Build

```sh
cd paper
latexmk -pdf main.tex        # uses ./latexmkrc;  or compile.bat on Windows (pdflatex, bibtex, pdflatex x2)
```

Needs `algpseudocode` (algorithmicx), `bbm`, `bbold` (a user texmf install is enough). `main.pdf` is tracked as the current build; the other LaTeX artifacts are git-ignored.

**MiKTeX.** The build uses `bbold` at 10.95 pt and 14.4 pt (`bbold11`, `bbold14`). MiKTeX ships no METAFONT driver for those sizes, so the first build stops with "Font U/bbold/m/n/10.95=bbold11 ... not loadable". To fix it once per machine:
1. Install the MiKTeX package `sauter`.
2. In the MiKTeX user font tree, add `fonts/source/jknappen/sauter/b-bbold.mf`. Use the same lines as `bbold10.mf`, with `input cmr10;` replaced by `input b-cmr;`.
3. Run `initexmf --user --update-fndb`, then `miktex-maketfm bbold11` and `miktex-maketfm bbold14`.

TeX Live needs none of this.

The [main file](main.tex) loads the section sources and [references](references.bib). The [numerical section](sections/numerical.tex) includes the simulation, timing and peak-detection studies. The [applications](sections/data_application.tex) follow in Section 5.
