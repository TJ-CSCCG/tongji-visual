#!/usr/bin/env bash
# Build pdf/<name>.pdf and svg/<name>.svg from every eps/<name>.eps.
#
# Each PDF page is the ink's own bounding box, measured by Ghostscript's bbox
# device, so the figure has no margin: the integer %%BoundingBox of an EPS
# leaves up to 1 bp of white on a side. The SVG is drawn from that PDF.
#
# Needs Ghostscript (gs) and poppler (pdftocairo). The committed files come
# from Ubuntu 24.04's packages on amd64, the environment of .github/workflows/
# ci.yml, which rebuilds them and fails when they differ; run the script there
# to update them:
#
#   docker run --rm --platform linux/amd64 -v "$PWD":/work -w /work ubuntu:24.04 \
#     sh -c 'apt-get update && apt-get install -y --no-install-recommends ghostscript poppler-utils && scripts/build.sh'
#
# Other versions of the two tools draw the same figures in different bytes.
set -euo pipefail
# awk prints the page size with a decimal point whatever the user's locale.
export LC_ALL=C

cd "$(dirname "$0")/.."

for tool in gs pdftocairo; do
  command -v "$tool" >/dev/null 2>&1 || {
    echo "Error: $tool not found; install Ghostscript and poppler-utils." >&2
    exit 1
  }
done

# Start empty, so a file whose EPS was removed or renamed does not linger.
mkdir -p pdf svg
rm -f pdf/*.pdf svg/*.svg

for eps in eps/*.eps; do
  name=$(basename "$eps" .eps)

  bbox=$(gs -q -dNOPAUSE -dBATCH -dSAFER -sDEVICE=bbox "$eps" 2>&1 |
    sed -n 's/^%%HiResBoundingBox: *//p')
  [ -n "$bbox" ] || { echo "Error: no bounding box for $eps" >&2; exit 1; }
  set -- $bbox
  dx=$(awk -v a="$1" 'BEGIN { printf "%.3f", -a }')
  dy=$(awk -v a="$2" 'BEGIN { printf "%.3f", -a }')
  width=$(awk -v a="$1" -v b="$3" 'BEGIN { printf "%.3f", b - a }')
  height=$(awk -v a="$2" -v b="$4" 'BEGIN { printf "%.3f", b - a }')

  # The Omit* switches leave out the creation date, the document ID and the
  # XMP packet, the parts of a PDF that change on every run.
  gs -q -dNOPAUSE -dBATCH -dSAFER -sDEVICE=pdfwrite \
    -dDEVICEWIDTHPOINTS="$width" -dDEVICEHEIGHTPOINTS="$height" -dFIXEDMEDIA \
    -dAutoRotatePages=/None -dOmitInfoDate -dOmitID -dOmitXMP \
    -o "pdf/$name.pdf" \
    -c "<< /PageOffset [$dx $dy] >> setpagedevice" -f "$eps"

  pdftocairo -svg -noshrink -nocenter "pdf/$name.pdf" "svg/$name.svg"

  echo "$eps -> pdf/$name.pdf, svg/$name.svg (${width} x ${height} bp)"
done
