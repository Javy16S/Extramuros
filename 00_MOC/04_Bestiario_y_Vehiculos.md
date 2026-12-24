---
tipo: moc
estado: canon
titulo: MOC — Bestiario y Vehículos
---

# 04 · Bestiario y Vehículos

- [[contexto/bestiario/README|Bestiario de Extramuros (00–07)]] — Índice maestro que enlaza las 8 fichas técnicas de fauna.
- [[contexto/guia_cuaderno_caine|Guía del Cuaderno de Caine]] — Estándar visual de las láminas de campo.

## Vehículos Tácticos

- [[contexto/vehiculos/bastion_movil/ficha_tecnica|Vehículo · Bastión Móvil]] — Transporte blindado de convoy.
- [[contexto/vehiculos/wayra/ficha_tecnica|Vehículo · Interceptor Wayra]] — Vehículo rápido de vanguardia.

---

## Tabla automática de Bestiario y Vehículos (Dataview)

```dataview
TABLE codigo AS "Nº", nombre AS "Nombre", lengua_vieja AS "Lengua Vieja", longitud_m AS "Longitud", masa AS "Masa", clasificacion_ficha AS "Clasificación (ficha)"
FROM "contexto/bestiario" OR "contexto/vehiculos"
WHERE tipo = "criatura" OR tipo = "vehiculo"
SORT tipo ASC, codigo ASC
```
