#!/usr/bin/env bash
set -euo pipefail

image_name="leonmeka-resume-latex"

docker build -t "$image_name" .
docker run --rm -v "$PWD":/data "$image_name" \
  sh -c 'pdflatex -interaction=nonstopmode -halt-on-error resume.tex && pdflatex -interaction=nonstopmode -halt-on-error resume.tex'
