# Wan2.2 para vídeos de publicidad

Copia de [Wan-Video/Wan2.2](https://github.com/Wan-Video/Wan2.2) (licencia Apache 2.0, ver `LICENSE.txt`) más scripts para producir anuncios.
Commit upstream de referencia: `1ea34ff48f87168174e12956e200b1d908b1c5ff`.

## Requisitos
- Linux con GPU NVIDIA y driver CUDA 12.x.
- **TI2V-5B** (recomendado): ~24 GB de VRAM (RTX 4090/3090), 720p a 24 fps, texto→vídeo e imagen→vídeo.
- **T2V/I2V-A14B**: más calidad, pero requieren ≥80 GB de VRAM o varias GPU.
- ~30 GB de disco para TI2V-5B (los A14B ocupan bastante más).
- Si no tienes GPU: alquila una (RunPod, Vast.ai, Lambda…) y clona este repo allí.

## Instalación
```bash
git clone https://github.com/reparacioneslaajami-lab/Wan2.2 && cd Wan2.2
bash scripts/setup.sh            # instala dependencias y descarga TI2V-5B
```

## Generar un anuncio
```bash
bash ads/generate_ad.sh "Close-up of a sneaker rotating on a marble surface, soft studio light, premium commercial" examples/i2v_input.JPG
```
El resultado queda en `ads/output/`. Plantillas de prompts en `ads/PROMPTS.md`.
