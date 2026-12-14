#!/usr/bin/env bash
set -euo pipefail

REPO="nvidia/NVIDIA-Nemotron-3.5-Bolt-E4B-4GB"
FILE="Nemotron-3.5-Bolt-E4B-Q4_K_M.gguf"
OUT="${1:-./artifacts/teacher}"

command -v hf >/dev/null 2>&1 || {
  echo "Missing Hugging Face CLI. Install with: pip install -U huggingface_hub[cli]" >&2
  exit 1
}

mkdir -p "$OUT"
hf download "$REPO" "$FILE" --local-dir "$OUT"

MODEL="$OUT/$FILE"
test -s "$MODEL"
sha256sum "$MODEL" | tee "$MODEL.sha256"
echo
echo "Teacher checkpoint downloaded and checksum recorded:"
ls -lh "$MODEL"
echo "This is the ~6.18 GB teacher, NOT the requested 1.3–2.0 GB NIZY student."
