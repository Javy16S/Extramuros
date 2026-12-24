---
tipo: moc
estado: canon
titulo: MOC — Personajes
---

# 03 · Personajes

## Fichas Maestras

- [[contexto/personajes|Personajes (Resumen Canónico)]] — Principales, facciones y amenazas.
- [[contexto/perfiles_profundos|Perfiles Profundos]] — Dossier psicológico, físico e idiolectos.
- [[contexto/propuesta_habilidad_haimara|Propuesta: Sangre y Habilidad de Haimara]] — Documento pausado hasta Tierras Huecas (~75% del Libro 1).

> [!tip] Registros por capítulo
> Los archivos `informacion_capitulo/personajes.md` viven agrupados en `05 · Capítulos` (para no cruzar ramas en el grafo). Con Dataview activo se listan solos aquí abajo.

---

## Tabla automática de registros de personajes por capítulo (Dataview)

```dataview
TABLE capitulo AS "Cap.", titulo AS "Título", personajes AS "Personajes clave"
FROM "capitulos"
WHERE rol_meta = "personajes"
SORT capitulo ASC
```
