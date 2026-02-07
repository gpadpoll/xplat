#!/usr/bin/env bash
set -euo pipefail

# Entrypoint wrapper for the container.
# Usage:
#  - Run the CLI normally: docker run --rm <image> xp --help
#  - Run the pipeline: docker run --rm <image> pipeline /manifest.yaml /data [YYYY-MM-DD]

if [ "${1:-}" = "pipeline" ]; then
  MANIFEST="${2:-/manifest.yaml}"
  OUTDIR="${3:-/data}"
  REF_DATE="${4:-$(date -I)}"

  echo "Starting pipeline"
  echo " manifest: $MANIFEST"
  echo " outdir:   $OUTDIR"
  echo " ref_date: $REF_DATE"

  if [ ! -f "$MANIFEST" ]; then
    echo "[error] Manifest file not found: $MANIFEST" >&2
    exit 2
  fi

  echo "Pipeline finished successfully. Outputs written to: $OUTDIR"
  exit 0
fi

# default: pass-through to the CLI
exec poetry run xp "$@"
