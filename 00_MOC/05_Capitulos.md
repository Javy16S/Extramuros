---
tipo: moc
estado: canon
titulo: MOC — Capítulos y Metadatos
---

# 05 · Capítulos y Metadatos

Manuscrito acumulado: [[LosCapitulos|LosCapitulos.md]].

> [!note] Formalismo preservado
> Cada carpeta `capitulos/cap_XX/informacion_capitulo/` conserva sus nombres estándar (`resumen`, `sucesos`, `tramas`, `personajes`, `contexto_importante_previo`). Desde este índice se enlazan con etiquetas claras para no confundir nodos en el grafo.

## Capítulos Canónicos

### Capítulo 1 — La Fractura
- **Prosa:** [[capitulos/cap_01/cap_01|Cap 01 · La Fractura]]
- **Metadatos:** [[capitulos/cap_01/informacion_capitulo/resumen|Resumen]] · [[capitulos/cap_01/informacion_capitulo/sucesos|Sucesos]] · [[capitulos/cap_01/informacion_capitulo/tramas|Tramas]] · [[capitulos/cap_01/informacion_capitulo/personajes|Personajes]] · [[capitulos/cap_01/informacion_capitulo/contexto_importante_previo|Contexto Previo]]

### Capítulo 2 — La Brecha de Basalto
- **Prosa:** [[capitulos/cap_02/cap_02|Cap 02 · La Brecha de Basalto]]
- **Metadatos:** [[capitulos/cap_02/informacion_capitulo/resumen|Resumen]] · [[capitulos/cap_02/informacion_capitulo/sucesos|Sucesos]] · [[capitulos/cap_02/informacion_capitulo/tramas|Tramas]] · [[capitulos/cap_02/informacion_capitulo/personajes|Personajes]] · [[capitulos/cap_02/informacion_capitulo/contexto_importante_previo|Contexto Previo]]
- *(Nota: los metadatos y `continuidad.md` aún usan el título antiguo «La Cueva de los Huesos» — ver `06_Auditoria_y_Conflictos.md`).*

### Capítulo 3 — El Peso de la Ladera
- **Prosa:** [[capitulos/cap_03/cap_03|Cap 03 · El Peso de la Ladera]]
- **Metadatos:** [[capitulos/cap_03/informacion_capitulo/resumen|Resumen]] · [[capitulos/cap_03/informacion_capitulo/sucesos|Sucesos]] · [[capitulos/cap_03/informacion_capitulo/tramas|Tramas]] · [[capitulos/cap_03/informacion_capitulo/personajes|Personajes]]

### Capítulo 4 — La Corriente Roja
- **Prosa:** [[capitulos/cap_04/cap_04|Cap 04 · La Corriente Roja]]
- **Metadatos:** [[capitulos/cap_04/informacion_capitulo/resumen|Resumen]] · [[capitulos/cap_04/informacion_capitulo/sucesos|Sucesos]] · [[capitulos/cap_04/informacion_capitulo/tramas|Tramas]] · [[capitulos/cap_04/informacion_capitulo/personajes|Personajes]]

### Capítulo 5 — La Sombra del Costillar
- **Prosa:** [[capitulos/cap_05/cap_05|Cap 05 · La Sombra del Costillar]]
- **Metadatos:** [[capitulos/cap_05/informacion_capitulo/resumen|Resumen]] · [[capitulos/cap_05/informacion_capitulo/sucesos|Sucesos]] · [[capitulos/cap_05/informacion_capitulo/tramas|Tramas]] · [[capitulos/cap_05/informacion_capitulo/personajes|Personajes]]

### Capítulo 6 — La Marea Baja
- **Prosa:** [[capitulos/cap_06/cap_06|Cap 06 · La Marea Baja]]
- **Metadatos:** [[capitulos/cap_06/informacion_capitulo/resumen|Resumen]] · [[capitulos/cap_06/informacion_capitulo/sucesos|Sucesos]] · [[capitulos/cap_06/informacion_capitulo/tramas|Tramas]] · [[capitulos/cap_06/informacion_capitulo/personajes|Personajes]]

### Capítulo 7 — El Hundimiento
- **Prosa:** [[capitulos/cap_07/cap_07|Cap 07 · El Hundimiento]]
- **Metadatos:** [[capitulos/cap_07/informacion_capitulo/resumen|Resumen]] · [[capitulos/cap_07/informacion_capitulo/sucesos|Sucesos]] · [[capitulos/cap_07/informacion_capitulo/tramas|Tramas]] · [[capitulos/cap_07/informacion_capitulo/personajes|Personajes]]

### Capítulo 8 — La Brecha
- **Prosa:** [[capitulos/cap_08/cap_08|Cap 08 · La Brecha]]
- **Metadatos:** [[capitulos/cap_08/informacion_capitulo/resumen|Resumen]] · [[capitulos/cap_08/informacion_capitulo/sucesos|Sucesos]] · [[capitulos/cap_08/informacion_capitulo/tramas|Tramas]] · [[capitulos/cap_08/informacion_capitulo/personajes|Personajes]]

## Borradores Alternativos de Autor (No Canónicos)

- [[capitulos/cap_01/CAPITULO JAVIER|Cap 01 · Borrador Javier]]
- [[capitulos/cap_02/CAPITULO 2 JAVIER|Cap 02 · Borrador Javier]]

---

## Tabla automática de capítulos (Dataview)

```dataview
TABLE capitulo AS "Nº", titulo AS "Título", estado AS "Estado", personajes AS "Personajes"
FROM "capitulos"
WHERE rol_meta = "resumen"
SORT capitulo ASC
```
