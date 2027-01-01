#!/bin/bash
set -euo pipefail
# Structural checks only: layout exists, Containerfile sources exist,
# shell scripts parse. Does not prove an image build.
for d in system_files/shared system_files/fristad/usr/bin \
         system_files/fristad/usr/share/fristad/config \
         system_files/shared/usr/share/fristad/ujust/ujust.d; do
  [[ -d $d ]] || { echo "missing $d" >&2; exit 1; }
done
while read -r _ src _; do
  src=${src%%\**}
  [[ -e $src ]] || { echo "Containerfile source missing: $src" >&2; exit 1; }
done < <(grep -E '^COPY ' Containerfile)
bash -n test/validate.sh
echo "validate ok: $(find system_files -type f | wc -l) layer files"
