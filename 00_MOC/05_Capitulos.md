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

## Capítulos Archivados (Sin Revisar — Pendientes de Reescritura)

Movidos fuera del manuscrito activo a `_archivo/capitulos_sin_revisar/` (`cap_04`–`cap_08` y copia íntegra de `LosCapitulos.md`). Se reescribirán alineados con el mapa actual, los refugiados del Bastión y los **Arcos II–III**.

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
