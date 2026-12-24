---
tipo: hub
estado: canon
titulo: Extramuros — Inicio del Vault
---

# EXTRAMUROS — Índice Maestro del Vault

Punto de entrada único. Desde aquí navegas a los 6 índices temáticos (cada nota pertenece a **un solo** índice para mantener el grafo limpio en árbol).

## Mapas de Contenido (MOC)

| Área | Índice | Qué contiene |
|---|---|---|
| **Trama y Canon** | [[00_MOC/01_Trama_y_Canon\|01 · Trama y Canon]] | Roadmaps, final del Libro 1, historia, continuidad, registro de conocimiento y estilo |
| **Mundo y Mapas** | [[00_MOC/02_Mundo_y_Mapas\|02 · Mundo y Mapas]] | Biblia, atlas, sistema de poder, tecnología, materiales y mapas |
| **Personajes** | [[00_MOC/03_Personajes\|03 · Personajes]] | Fichas maestras, perfiles profundos y documento de Haimara |
| **Bestiario y Vehículos** | [[00_MOC/04_Bestiario_y_Vehiculos\|04 · Bestiario y Vehículos]] | Bestiario completo (`00`–`07`), guía del Cuaderno de Caine y vehículos |
| **Capítulos** | [[00_MOC/05_Capitulos\|05 · Capítulos]] | Manuscrito canónico, metadatos por capítulo, borradores y compilado |
| **Auditoría y Conflictos** | [[00_MOC/06_Auditoria_y_Conflictos\|06 · Auditoría y Conflictos]] | Contradicciones detectadas y documentos obsoletos |

---

## Jerarquía de Verdad del Canon

Cuando dos documentos chocan, manda el de rango superior:

1. `contexto/final_libro_1.md` — Último cuarto del Libro 1 y desenlace.
2. `contexto/sistema_poder.md` — Física y biología del Flujo, C.L.A.S.E., costes, Caine y Mason.
3. `contexto/estilo.md` — Voz narrativa, léxico, diálogos y transiciones.
4. `contexto/roadmap_detallado.md` → `contexto/roadmap.md` — Sucesos obligatorios por nodo.
5. `contexto/biblia_mundo.md`, `contexto/atlas_cartografico.md`, `contexto/tecnologia_y_transporte.md`.
6. `contexto/personajes.md`, `contexto/perfiles_profundos.md`.

> [!warning] Documento retirado
> `contexto/roadmap_extendido.md` está marcado como **no vigente**.

---

## Vista rápida de documentos pendientes (requiere Dataview)

```dataview
TABLE tipo, estado, notas
FROM "contexto"
WHERE estado = "en_debate" OR estado = "pausado" OR estado = "no_vigente"
SORT estado ASC
```
