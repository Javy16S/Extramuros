---
tipo: moc
estado: canon
titulo: MOC — Mundo y Mapas
---

# 02 · Mundo y Mapas

## Documentos de Worldbuilding

- [[contexto/biblia_mundo|Biblia de Mundo]] — Escenario, fisiología, facciones y reglas globales.
- [[contexto/sistema_poder|Sistema de Poder: El Flujo y la Quietud]] — Rango 2 de canon. Reglas biológicas, costes, C.L.A.S.E., Caine y Mason.
- [[contexto/tecnologia_y_transporte|Tecnología y Transporte]] — Ingeniería extrema y vehículos terrestres del Gobierno.
- [[contexto/materiales_y_minerales|Materiales y Minerales]] — Recursos minerales y biotecnología de Extramuros.
- [[contexto/atlas_cartografico|Atlas Cartográfico]] — Las 4 islas continentales, el Horizonte Oscuro y el Archipiélago.
- [[contexto/distrito_siete_cartografia|Cartografía del Distrito Siete]] — Urbanismo bloque a bloque de la ciudad de Leo.

## Mapas Oficiales en el Vault

- [[Mapa_Extramuros_Horizonte_Integrado.jpg|Mapa de Extramuros (Horizonte Integrado — Estándar)]]
- [[Mapa_Extramuros_Horizonte_Integrado_UHD.png|Mapa de Extramuros (UHD 4800×3584)]]
- [[Mapa_Extramuros_Base_Limpia.jpg|Mapa de Extramuros (Silueta Base Limpia)]]
- [[contexto/Mapa_Aereo_Zona1_Recorrido_Leo.jpg|Mapa Aéreo Zona 1 — Recorrido de Leo]]
- [[contexto/distrito_siete_plano.jpg|Plano Distrito Siete (JPG)]]
- [[contexto/plano_distrito_siete.svg|Plano Distrito Siete (SVG)]]

## Preparación para Obsidian Leaflet (Mapa interactivo con pines)

Cuando instales y actives el plugin **Obsidian Leaflet**, puedes descomentar el bloque siguiente (quita el prefijo `> ` o copia el bloque como código `leaflet`) y ajustar las coordenadas `lat`/`long` en el mapa real:

````markdown
```leaflet
id: mapa-extramuros
image: [[Mapa_Extramuros_Horizonte_Integrado.jpg]]
height: 550px
minZoom: -3
maxZoom: 2
defaultZoom: -1
zoomDelta: 0.5
marker: default, 0, 0, [[contexto/atlas_cartografico|Isla I — Puerto Raíz (ajustar posición)]]
```
````
