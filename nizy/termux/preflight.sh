#!/data/data/com.termux/files/usr/bin/bash
set -euo pipefail

MODEL_DIR="${NIZY_MODEL_DIR:-$HOME/nizy/models}"
MODEL_FILE="${NIZY_MODEL_FILE:-$MODEL_DIR/nizy.gguf}"

echo "=== NIZY / diagnóstico Termux ==="
echo "Android: $(getprop ro.build.version.release 2>/dev/null || echo desconhecido)"
echo "ABI: $(getprop ro.product.cpu.abi 2>/dev/null || uname -m)"
echo "Dispositivo: $(getprop ro.product.model 2>/dev/null || echo desconhecido)"
echo
echo "-- Memória --"
grep -E 'MemTotal|MemAvailable' /proc/meminfo || true
echo
echo "-- Armazenamento --"
df -h "$HOME" 2>/dev/null || true
echo
echo "-- Runtime --"
if command -v llama-cli >/dev/null 2>&1; then
  command -v llama-cli
elif [ -x "$HOME/llama.cpp/build/bin/llama-cli" ]; then
  echo "$HOME/llama.cpp/build/bin/llama-cli"
else
  echo "llama-cli não encontrado"
fi
echo
echo "-- Modelo --"
if [ -f "$MODEL_FILE" ]; then
  ls -lh "$MODEL_FILE"
  if command -v sha256sum >/dev/null 2>&1; then sha256sum "$MODEL_FILE"; fi
else
  echo "Ainda não existe: $MODEL_FILE"
fi
echo
echo "Diagnóstico concluído. Este script não treina nem cria pesos."
