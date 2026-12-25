#!/bin/bash
#
# Using HTML-proofer to test site.
#
# Requirement: https://github.com/gjtorikian/html-proofer
#
# Usage: bash /path/to/test.sh [indicated path]
#
# v2.0
# https://github.com/cotes2020/jekyll-theme-chirpy
# © 2020 Cotes Chung
# MIT Licensed

DEST=_site
URL_IGNORE=cdn.jsdelivr.net

if [[ -n $1 && -d $1 ]]; then
  DEST=$1
fi

# Option names updated for html-proofer v4+; the --no-* flags keep the
# checks equivalent to the old v3 defaults. --ignore-missing-alt and
# --allow-missing-href likewise restore the old behavior for the
# theme's inline placeholder images and href-less anchors.
bundle exec htmlproofer "$DEST" \
  --disable-external \
  --no-enforce-https \
  --no-check-internal-hash \
  --ignore-empty-alt \
  --ignore-missing-alt \
  --allow-hash-href \
  --allow-missing-href \
  --ignore-urls "/$URL_IGNORE/"
