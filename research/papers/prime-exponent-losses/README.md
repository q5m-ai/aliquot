# Prime-exponent losses along aliquot sequences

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

- This is an **unsigned author-review draft**, not an arXiv submission. Agree the human byline and permission to submit with the contributors, including Omar Ismail; his citation is not a claim that he approved this draft. Fill in `\paperauthors` in `main.tex` and rebuild **both** files above.
- Suggested primary category: **math.NT**. Use the title and abstract from `main.tex`, the agreed authors, and a license chosen by the submitting authors. The manuscript discloses AI assistance. Have a human author check the final proofs, references, and metadata.
- Upload the revised **source archive**, select `main.tex` and pdfLaTeX if prompted, and check arXiv's generated preview. [arXiv's TeX submission instructions](https://info.arxiv.org/help/submit_tex.html).
