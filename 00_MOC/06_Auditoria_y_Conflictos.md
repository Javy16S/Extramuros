---
tipo: auditoria
estado: en_revision
titulo: Auditoría de Contradicciones y Documentos
---

# 06 · Auditoría de Contradicciones y Documentos

Listado verificado sobre los archivos reales del Vault para decidir el enfoque definitivo de la trama antes de seguir escribiendo. *(Se usan rutas en texto plano para no cruzar líneas entre ramas del grafo).*

## Decisiones de Base Ya Fijadas (Canon Actualizado)

- **El Archipiélago = Tierra real (`12.742 km`):** *(corregido)* los continentes conocidos por la humanidad (Europa, Asia, América, África…) son el Archipiélago rodeado por las 4 grandes islas de Extramuros. El mapa visual actual es solo referencia provisional de silueta/proporciones.
- **Tecnología analógica pre-digital:** metalurgia, buques de acero, radio, teléfono fijo, fotografía/cinta analógica; **cero** internet, móviles, GPS civil, satélites globales ni IA.
- **Horizonte Oscuro = *terra incognita*:** rumores y expediciones fallidas en Libro 1 (sin tormentas perpetuas obligatorias); mapa conocido del Libro 1 acotado a **Isla I**.
- **Demografía orientativa:** ~40.000–80.000 bajo órbita del Gobierno (sobre todo Isla I) + tribus/culturas locales sin censar (a quienes no afecta el 1 %).
- **Corregido:** `contexto/registro_conocimiento.md` sincronizado con `cap_03.md` (Mason sí nombra **Puerto Raíz** en línea 143).

---

## A. Choques de trama abiertos (`roadmap.md` vs `debate_arquitectura_post_puerto_raiz.md`)

| Tema | `contexto/roadmap.md` | `contexto/debate_arquitectura_post_puerto_raiz.md` | Acción sugerida |
|---|---|---|---|
| **~~Refugiados en el Bastión Móvil~~ *(Resuelto)*** | Incluye **15–30 civiles refugiados** hasta el **Fuerte (`Arco II`)**, lo que da sentido a que la guarnición les abra paso (sospechando después de cómo movieron un Bastión Móvil). Quedan a salvo en el refugio subterráneo durante el *Keraunos*. | Desde la fuga del Fuerte hacia **Dacorpa (`Arco III`)**, el trío sí viaja **en solitario**. | Actualizado en `arco_02_fuerte_keraunos.md` y `arco_03_dacorpa.md`. |
| **Arranque del Bastión Móvil** | **Leo** prensa el pedal canalizando Caudal por encima de Makusi. | Rechaza el tropo de «elegido»; propone desgarro de Makusi o cooperación mecánica Makusi + Leo. | Decidir una opción y actualizar `roadmap.md` y `roadmap_detallado.md`. |
| **Tiempo con Mason** | No especifica duración exacta. | Fija **3–4 semanas** sincronizadas con la travesía antártica de Elena. | Confirmar y sincronizar con `roadmap_detallado.md`. |
| **Fosas de Tigmo vs Quietud** | — | Propone combinar la **Quietud** aprendida con Mason para el campo de fosas de Tigmo. | Choca con `contexto/bestiario/07_tigmo/ficha_tecnica.md`, que establece que el techo responde a **peso** y **la Quietud no sirve**. |

---

## B. Contradicciones internas y erratas verificadas

1. **~~Fauna etiquetada con «Clase» humana~~ *(Resuelto)*:**
   - `contexto/sistema_poder.md` (Sección VIII) ya formaliza la **escala C.L.A.S.E. propia de la fauna** como un sistema paralelo y **asimétrico** respecto al humano (un Clase A humano no puede derrotar en solitario a una bestia Clase A como el *Keraunos*).
   - `07_tigmo/ficha_tecnica.md` y `bestiario/README.md` quedan unificados bajo esta misma nomenclatura.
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

---

## D. Capítulos `cap_04`–`cap_08` archivados (pendientes de reescritura)

`cap_04`–`cap_08` se han **movido a `_archivo/capitulos_sin_revisar/`** (junto con copia íntegra de `LosCapitulos.md`) para dejar el manuscrito activo limpio en **`cap_01`–`cap_03`**. Al reescribirlos se alinearán con:

- **Dirección invertida (`cap_06` y `cap_08`):** indican que Elena huye al «canal sur» y el Bastión escapa hacia «el sur profundo», pero en el mapa real **Puerto Raíz** está en la punta sur de Isla I. Corregir rumbo a **norte / noreste** (`→ El Fuerte`).
- **Refugiados en el Bastión (`cap_07`–`cap_08`):** incluir a los **15–30 civiles** en la bodega trasera para dar coherencia al ingreso en **El Fuerte (`Arco II`)**.
- **Escena del *Wayra* en Mason (`cap_04`):** armonizar si entra la visita del piloto Clase B y el cartel de *Haimara* prevista en `roadmap.md`.
- **Nombres/detalles no validados por el autor:** revisar elementos introducidos en aquellos borradores (como el buque *Cormorán III* o redacción de «bando de tinta fresca de 72 h» / tapadera de cantero de Leo en `cap_08`).
- **Continuidad de voz y ritmo:** alinear con el estilo actual y las reglas de `ingenieria-inversa-anti-ia-narrativa.md` y `reglas-dialogo-y-estilo.md`.
