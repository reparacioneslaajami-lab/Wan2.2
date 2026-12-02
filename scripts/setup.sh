#!/usr/bin/env bash
# Instalación de Wan2.2 en una máquina Linux con GPU NVIDIA.
# Uso: bash scripts/setup.sh [ti2v-5B|t2v-A14B|i2v-A14B]
set -euo pipefail
cd "$(dirname "$0")/.."
MODEL="${1:-ti2v-5B}"

command -v nvidia-smi >/dev/null || { echo "ERROR: no se detecta GPU NVIDIA (nvidia-smi)."; exit 1; }

python3 -m venv .venv
source .venv/bin/activate
pip install --upgrade pip setuptools wheel

# PyTorch con CUDA 12.4 (cambia el índice si tu driver requiere otro)
pip install "torch>=2.4.0" torchvision torchaudio --index-url https://download.pytorch.org/whl/cu124

# flash_attn necesita torch ya instalado; si falla, se continúa sin él (más lento)
grep -v '^flash_attn' requirements.txt | pip install -r /dev/stdin
pip install flash_attn --no-build-isolation || echo "AVISO: flash_attn no se pudo instalar; se continúa sin él."
pip install "huggingface_hub[cli]"

case "$MODEL" in
  ti2v-5B)  REPO=Wan-AI/Wan2.2-TI2V-5B ;;
  t2v-A14B) REPO=Wan-AI/Wan2.2-T2V-A14B ;;
  i2v-A14B) REPO=Wan-AI/Wan2.2-I2V-A14B ;;
  *) echo "Modelo desconocido: $MODEL"; exit 1 ;;
esac
huggingface-cli download "$REPO" --local-dir "./$(basename "$REPO")"
echo "Listo. Activa el entorno con: source .venv/bin/activate"
