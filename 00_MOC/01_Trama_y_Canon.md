---
tipo: moc
estado: canon
titulo: MOC — Trama y Canon
---

# 01 · Trama y Canon

## Planificación y Arquitectura (Canon Vigente)

- [[contexto/historia|Historia y Premisa]] — Sinopsis general y cronología previa al Capítulo 1.
- [[contexto/roadmap|Roadmap Maestro]] — Visión global e hitos dramáticos del Libro 1.
- [[contexto/roadmap_detallado|Roadmap Detallado]] — Cadena de sucesos por nodo dramático.
- [[contexto/final_libro_1|Final del Libro 1]] — Rango 1 de canon.

## Registros Vivos de Continuidad

- [[contexto/continuidad|Continuidad]] — Heridas, inventario, clima, hora y promesas (hasta Cap. 3).
- [[contexto/registro_conocimiento|Registro de Conocimiento de Leo]] — Control estricto de la Ley 6 (hasta Cap. 3).

## Documentos de Trabajo y Debate

- [[contexto/debate_arquitectura_post_puerto_raiz|Debate: Arquitectura Post-Puerto Raíz]] — Propuestas pendientes de consolidar en el roadmap.
- [[contexto/arco_02_fuerte_keraunos|Arco II: El Fuerte y el Keraunos]] — Borrador acordado tras la fuga de Puerto Raíz (infiltración, *Keraunos*, robo de cápsula y huida a pie).
- [[contexto/arco_03_dacorpa|Arco III: Dacorpa (La Ciudad de los Anillos)]] — Borrador acordado tras el Fuerte (montaña milenaria tallada en cilindros, favelas excavadas en roca, cambio día/noche y túneles interiores).

## Estilo y Calidad Editorial

- [[contexto/estilo|Manual de Estilo]] — Tono, diccionario, idiolectos y transiciones.
- [[contexto/investigacion_calidad_bestseller|Investigación Calidad Best-Seller]] — Dossier de estilometría y legibilidad.

## No Vigente / Retirado

- [[contexto/roadmap_extendido|Roadmap Extendido (NO VIGENTE)]]

---

## Tabla automática de documentos de canon (Dataview)

```dataview
TABLE tipo, estado, canon_rango AS "Rango"
FROM "contexto"
WHERE !contains(file.folder, "bestiario") AND !contains(file.folder, "vehiculos")
SORT canon_rango ASC, file.name ASC
```
