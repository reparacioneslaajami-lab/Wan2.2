#!/usr/bin/env bash
# Genera un clip publicitario con TI2V-5B (~24 GB VRAM), 720p a 24 fps.
# Uso: bash ads/generate_ad.sh "prompt" [imagen_producto.jpg] [salida.mp4]
set -euo pipefail
cd "$(dirname "$0")/.."
source .venv/bin/activate
PROMPT="${1:?Falta el prompt}"; IMG="${2:-}"; OUT="${3:-ads/output/ad_$(date +%Y%m%d_%H%M%S).mp4}"
mkdir -p "$(dirname "$OUT")"
ARGS=(--task ti2v-5B --size '1280*704' --ckpt_dir ./Wan2.2-TI2V-5B
      --offload_model True --convert_model_dtype --t5_cpu
      --prompt "$PROMPT" --save_file "$OUT")
[ -n "$IMG" ] && ARGS+=(--image "$IMG")
python generate.py "${ARGS[@]}"
echo "Vídeo guardado en $OUT"
