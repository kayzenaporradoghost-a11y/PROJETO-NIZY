#!/data/data/com.termux/files/usr/bin/bash
set -euo pipefail
MODEL="${1:-$HOME/nizy/models/nizy.gguf}"
CLI="$HOME/nizy/bin/llama-cli"
[ -x "$CLI" ] || { echo "Execute setup.sh primeiro."; exit 1; }
[ -f "$MODEL" ] || { echo "Modelo não encontrado: $MODEL"; exit 1; }
exec "$CLI" -m "$MODEL" -cnv -c 2048 -t 4 --temp 0.7 --top-p 0.9
