# Prime-exponent losses along aliquot sequences

**Omar Ismail** (OpenAI) and **Erik Kalviainen** (independent researcher, Waterloo, Ontario, Canada).

[Read the PDF](prime-exponent-losses.pdf) · [Download the arXiv source archive](arxiv-source.tar.gz) · [Edit the single LaTeX source](main.tex)

This is one number-theory paper, not two submissions. Its density and weighted LCM estimates share a two-step record lemma; infinitely many distinct losing primes is a corollary of density. The paper gives the short unit-equation proof, credits [Omar Ismail's original statements and argument](https://github.com/q5m-ai/aliquot/issues/41), and links the [independently checked orbit theorems](https://github.com/q5m-ai/aliquot/tree/c768cd687230d8ae0c9f2b628d485d2c1498f9ac/formal). It does not assert that an escaping orbit exists.

## Rebuild

From this directory, using standard **pdfLaTeX** (tested with TeX Live 2025):

```sh
build=$(mktemp -d)
pdflatex -no-shell-escape -interaction=nonstopmode -halt-on-error -output-directory="$build" main.tex
pdflatex -no-shell-escape -interaction=nonstopmode -halt-on-error -output-directory="$build" main.tex
cp "$build/main.pdf" prime-exponent-losses.pdf
tar -czf arxiv-source.tar.gz main.tex
```

The bibliography is in the source. No figures, custom classes, BibTeX, Lean installation, shell escape, or network access are needed to compile the paper with the TeX packages installed. The archive contains **only** `main.tex`, not the preview PDF.

## Before submitting

- This is a joint author-review draft, not an arXiv submission. The **Attribution and AI disclosure** paragraph identifies Ismail's use of an internal OpenAI model for the original argument and Kalviainen's use of GPT Astra for the Lean formalization and exposition. Both authors should review the final text and disclosure before submitting.
- Suggested primary category: **math.NT**. Use the title and abstract from `main.tex`, list Omar Ismail and Erik Kalviainen in byline order, and select the license agreed by the authors. Rebuild both artifacts if the manuscript changes.
- Upload the revised **source archive**, select `main.tex` and pdfLaTeX if prompted, and check arXiv's generated preview. [arXiv's TeX submission instructions](https://info.arxiv.org/help/submit_tex.html).
