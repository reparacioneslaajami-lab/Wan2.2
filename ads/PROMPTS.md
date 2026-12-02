# Plantillas de prompts para publicidad

Estructura: **sujeto/producto + acción + escenario + iluminación + cámara + estilo**.

- Producto (con imagen): "Close-up of the product rotating slowly on a marble surface, soft studio lighting, shallow depth of field, slow dolly-in, premium commercial style."
- Lifestyle: "A woman enjoys a coffee on a sunny terrace in the morning, warm golden light, handheld camera, natural colors, cinematic commercial."
- Vertical para redes: usa `--size '704*1280'`.

Consejos: usa una foto del producto (`--image`) para mantener el diseño real; genera clips de ~5 s y únelos con ffmpeg; añade logo y texto en edición (los modelos de vídeo generan mal el texto).
