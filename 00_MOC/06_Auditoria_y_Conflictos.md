---
tipo: auditoria
estado: en_revision
titulo: Auditoría de Contradicciones y Documentos
---

# 06 · Auditoría de Contradicciones y Documentos

Listado verificado sobre los archivos reales del Vault para decidir el enfoque definitivo de la trama antes de seguir escribiendo. *(Se usan rutas en texto plano para no cruzar líneas entre ramas del grafo).*

## Decisiones de Base Ya Fijadas (Canon Actualizado)

- **Mundo propio:** sin países, continentes ni calendario de la Tierra real (pendiente elegir nombre de moneda propia para sustituir `euros` en `cap_01.md`).
- **Tecnología analógica pre-digital:** metalurgia, buques de acero, radio, teléfono fijo, fotografía/cinta analógica; **cero** internet, móviles, GPS civil, satélites globales ni IA.
- **Horizonte Oscuro = *terra incognita*:** rumores y expediciones fallidas en Libro 1 (sin tormentas perpetuas obligatorias); mapa conocido del Libro 1 acotado a **Isla I**.
- **Demografía orientativa:** ~40.000–80.000 bajo órbita del Gobierno (sobre todo Isla I) + tribus/culturas locales sin censar (a quienes no afecta el 1 %).
- **Corregido:** `contexto/registro_conocimiento.md` sincronizado con `cap_03.md` (Mason sí nombra **Puerto Raíz** en línea 143).

---

## A. Choques de trama abiertos (`roadmap.md` vs `debate_arquitectura_post_puerto_raiz.md`)

| Tema | `contexto/roadmap.md` | `contexto/debate_arquitectura_post_puerto_raiz.md` | Acción sugerida |
|---|---|---|---|
| **Refugiados en el Bastión Móvil** | Incluye ~30 civiles refugiados y desvío a un enclave libre seguro. | Los **elimina**: el trío viaja en solitario (olla a presión + tono thriller). | Decidir una opción y unificar `roadmap.md` y `roadmap_detallado.md`. |
| **Arranque del Bastión Móvil** | **Leo** prensa el pedal canalizando Caudal por encima de Makusi. | Rechaza el tropo de «elegido»; propone desgarro de Makusi o cooperación mecánica Makusi + Leo. | Decidir una opción y actualizar `roadmap.md` y `roadmap_detallado.md`. |
| **Tiempo con Mason** | No especifica duración exacta. | Fija **3–4 semanas** sincronizadas con la travesía antártica de Elena. | Confirmar y sincronizar con `roadmap_detallado.md`. |
| **Fosas de Tigmo vs Quietud** | — | Propone combinar la **Quietud** aprendida con Mason para el campo de fosas de Tigmo. | Choca con `contexto/bestiario/07_tigmo/ficha_tecnica.md`, que establece que el techo responde a **peso** y **la Quietud no sirve**. |

---

## B. Contradicciones internas y erratas verificadas

1. **Fauna etiquetada con «Clase» humana:**
   - `contexto/sistema_poder.md` y `extramuros-canon` fijan que **la fauna no usa la C.L.A.S.E. humana**.
   - Aun así, usan «Clase» directamente: `contexto/atlas_cartografico.md` («bestias Clase S»), `04_kolmor/ficha_tecnica.md` («Clase D»), `05_chusa_wayra/ficha_tecnica.md` («Clase B-alta») y `06_keraunos/ficha_tecnica.md` («CLASE A»).
   - Solo `07_tigmo/ficha_tecnica.md` lo formula bien («equivalente ecológico a Clase C/B»).
2. **Medidas contradictorias entre `contexto/bestiario/README.md` y las fichas técnicas:**
   - **Gólem de Resonancia (`03`):** el README indica `25–35 cm / 5 kg`; la ficha indica `450 a 650 kg`.
   - **Ch'usa Wayra (`05`):** el README indica `9 m / 7 t`; la ficha indica `7,5–8,2 m / 3,8–4,5 t`.
3. **Omisión corregida:** `06_keraunos` faltaba en `contexto/bestiario/README.md` (ya añadido con los datos de su ficha).
4. **Título inconsistente en Capítulo 2:** `capitulos/cap_02/cap_02.md` se titula **«La Brecha de Basalto»**, pero `resumen.md`, `continuidad.md` y `registro_conocimiento.md` lo llaman **«La Cueva de los Huesos»**.
5. **Encabezado duplicado:** `contexto/roadmap_detallado.md` repite `### Nodo 1.1: El Despertar y el Gasto Biológico`.
6. **Errata menor en `contexto/propuesta_habilidad_haimara.md`:** dice «Las 4 vías exploradas» y lista **5** (Vía 1–5). *(Nota: al sincronizar con `origin/main`, ya existen capítulos `cap_01` a `cap_08` redactados; falta actualizar `continuidad.md` y `registro_conocimiento.md` más allá del Cap. 3 y armonizar `cap_04`–`cap_08` con la escena del `Wayra` en la cabaña si procede).*
7. **Desajuste menor en `capitulos/cap_03/informacion_capitulo/personajes.md`:** indica que Leo ignora que Elena procede del exterior, mientras `registro_conocimiento.md` (Cap. 3) ya registra el clic de las dos voces y el comentario del ermitaño («una cría de la selva»).

---

## C. Documentos obsoletos, duplicados o fuera de uso

| Archivo | Estado | Recomendación |
|---|---|---|
| `contexto/roadmap_extendido.md` | Declarado **no vigente** (5 líneas). | Puede moverse a `_archivo/` o borrarse si no quieres conservar el aviso. |
| `capitulos/cap_01/CAPITULO JAVIER.md` y `capitulos/cap_02/CAPITULO 2 JAVIER.md` | Borradores alternativos junto a los `cap_XX.md` canónicos. | Conservar como referencia o mover a `_archivo/borradores_javier/`. |
| `contexto/bestiario/06_keraunos/cuaderno_caine_intimidante_original.jpg` | Versión alternativa de la lámina de Keraunos. | Decidir si se archiva para no confundirla con `cuaderno_caine.jpg`. |
| `compile_book.py` (script en raíz) | Apunta a rutas antiguas (`c:\Users\javie\Desktop\Automatizar_Historias\...`). | Actualizar rutas para compilar a `LosCapitulos.md`. |
