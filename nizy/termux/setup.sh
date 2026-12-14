#!/data/data/com.termux/files/usr/bin/bash
set -euo pipefail
ROOT="$HOME/nizy"
mkdir -p "$ROOT"/{models,voice,data,logs,bin}
echo "NIZY Termux setup"
case "$(uname -m)" in aarch64|arm64) echo "ARM64 detectado";; *) echo "Aviso: arquitetura $(uname -m)";; esac
command -v pkg >/dev/null || { echo "Execute este script no Termux."; exit 1; }
pkg update -y
pkg install -y git cmake clang make ninja curl wget python
if [ -d "$HOME/llama.cpp/.git" ]; then
  git -C "$HOME/llama.cpp" pull --ff-only
else
  git clone --depth 1 https://github.com/ggml-org/llama.cpp.git "$HOME/llama.cpp"
fi
cmake -S "$HOME/llama.cpp" -B "$HOME/llama.cpp/build" -DGGML_NATIVE=OFF -DGGML_OPENMP=ON
cmake --build "$HOME/llama.cpp/build" --config Release -j2 --target llama-cli
cp "$HOME/llama.cpp/build/bin/llama-cli" "$ROOT/bin/"
echo
echo "Ambiente preparado em $ROOT"
echo "ATENÇÃO: nenhum peso NIZY foi treinado ou baixado por este script."
