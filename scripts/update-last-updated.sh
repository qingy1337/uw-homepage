#!/bin/sh

# Sets the "last updated" month in index.html and the CV footer in cv.tex
# to the current month.

set -eu

repo_root=$(git rev-parse --show-toplevel)
page="$repo_root/index.html"
cv="$repo_root/cv.tex"
UPDATED_MONTH_YEAR=$(LC_ALL=C date "+%B %Y")
export UPDATED_MONTH_YEAR

if ! grep -Eq 'Last updated [A-Za-z]+ [0-9]{4}\.' "$page"; then
    echo "Could not find the Last updated date in index.html." >&2
    exit 1
fi

if ! perl -0ne 'exit(/\\makecvfooter\s*\{[A-Za-z]+ [0-9]{4}\}/ ? 0 : 1)' "$cv"; then
    echo "Could not find the \\makecvfooter date in cv.tex." >&2
    exit 1
fi

perl -0pi -e 's/(Last updated )[A-Za-z]+ [0-9]{4}\./$1$ENV{UPDATED_MONTH_YEAR}./g' "$page"
perl -0pi -e 's/(\\makecvfooter\s*\{)[A-Za-z]+ [0-9]{4}\}/$1$ENV{UPDATED_MONTH_YEAR}}/' "$cv"
