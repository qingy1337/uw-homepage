# uw-homepage

Before each commit, a hook refreshes the “Last updated” month in `index.html` and the CV footer in `cv.tex`.
It also rebuilds and stages `cv.pdf` (needs `latexmk`) when the CV month changes or CV sources are staged.
After cloning, enable the repository's tracked hooks once:

```sh
git config core.hooksPath .githooks
```
