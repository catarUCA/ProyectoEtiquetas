# Resumen de cambios — Corrección de funciones (proyecto etiquetas)

- **Backend (motor FastAPI):** `src/Sistema-de-catalogacion-de-imagenes`
- **Frontend (web):** `frontend/Oderismo`

---

## Punto 1 — Comprobación de duplicados tras el recorte

**Problema:** la detección de duplicados se ejecutaba al final (durante el indexado, tras el
OCR y la descripción), por lo que se gastaba trabajo caro en duplicados y el aviso podía no
llegar a la web (p. ej. si `compare_image` no podía abrir el fichero existente, la excepción se
tragaba y la imagen se indexaba como nueva).

**Solución:** reordenación **completa** del pipeline. No había motivo técnico para hacer el OCR
primero (solo alimenta a la descripción), así que el OCR pasa a ejecutarse sobre la etiqueta ya
recortada (además, más limpio).

**Nuevo orden:** `subir → recortar → dedup → OCR → describir → indexar`

Backend (`api/routes_upload.py`):
- `/batch/upload`: ahora solo ingiere las imágenes (ya no hace OCR).
- `/batch/crop`: sin cambios (recorta → `image_bytes`).
- `/batch/dedup` (**nuevo**): CLIP (>0.95) + SSIM (>0.9) sobre la etiqueta recortada, **antes**
  del OCR/descripción; marca duplicados y guarda el `clip_vector` para reutilizarlo al indexar.
- `/batch/ocr` (**nuevo**): OCR sobre la imagen recortada.
- `/batch/describe`: acepta la lista `accepted` (solo describe lo seleccionado).
- `/batch/index`: se le quitó el bloque de dedup; reutiliza el `clip_vector`.
- Pesos de progreso al nuevo orden (`_phase_range`, `calibration.json`, defaults de
  `api_server.py`, y `calibrate.py`).

Frontend (`js/upload.js`, `js/api.js`, `css/style.css`):
- Fase 1: subir → recortar → **comprobar duplicados automáticamente**. Los duplicados se marcan
  en su tarjeta (borde ámbar + "⚠ Ya existe") y se **desmarcan por defecto**; el usuario puede
  volver a marcarlos para añadirlos igualmente. Aviso `toast` con el recuento.
- Al continuar: OCR → describir → indexar solo sobre lo seleccionado.
- `api.js`: `uploadBatch` (antes `uploadAndOCR`), `dedupBatch` (nuevo), `ocrBatch` corregido al
  motor, `describeBatch` pasa `accepted`.

---

## Punto 2 — Fusión RRF con el vector denso dominante

**Problema:** la fusión RRF daba peso igual a denso y sparse; el sparse introducía ruido léxico
y el `score` mostrado (suma RRF, máx ≈ 0.033 → "3%") no era una similitud real.

**Solución (mantiene RRF, como se pidió):** RRF **ponderado** con el denso dominante, y el
`score` expuesto pasa a ser la **similitud coseno densa** (0–1) del mejor segmento.

`retrieval_system.py`:
- `_fuse_label_rankings`: `w_denso/(k+rango) + w_sparse/(k+rango)`, con pesos configurables por
  variable de entorno `RRF_DENSE_WEIGHT=1.0` / `RRF_SPARSE_WEIGHT=0.1` (≈10× a favor del denso).
- El orden lo decide el RRF ponderado; la similitud coseno desempata y se expone como `score`
  (recortada a [0,1]), lo que da un porcentaje interpretable y sirve de base al umbral (Punto 4).
- Aplica a `search_by_text` y `search_by_tags`.

Efecto colateral positivo: la galería muestra porcentajes reales (p. ej. 85%).

---

## Punto 3 — Sistema de tags en Qdrant (backend + web)

**Estado previo:** las funciones existían en `retrieval_system.py` (`add/remove/set_tags`,
`get_all_tags`, `search_by_tags_direct`, `search_by_tags`) y el endpoint `/search/tags`, pero
faltaban endpoints de asignación y toda la interfaz web.

Backend (`api/routes_images.py`), en paralelo al sistema relacional de labels/marcas:
- `GET /images/tags` → todos los tags existentes.
- `GET /images/{id}/tags` → tags de una imagen.
- `PUT /images/{id}/tags` → reemplaza los tags (protegido con `require_admin_or_uploader`;
  normaliza y deduplica).
- `tags` incluido en la respuesta de `GET /images`.

Frontend:
- **Gestión (asignar/quitar):** editor de etiquetas en el panel **"Descripción en Qdrant"**
  (`js/admin-image-description.js`), junto a la edición de descripción — sitio de curación natural
  para ADMIN/UPLOADER, con autocompletado desde los tags existentes.
- **Búsqueda/filtrado:** fila de **chips "Filtrar por etiquetas"** bajo el buscador
  (`js/gallery.js`), combinable con la consulta de texto (`searchImagesByTags`).
- `js/api.js`: `getAllImageTags`, `getImageTags`, `setImageTags`, `searchImagesByTags`.

> Decisión: el editor no se puso dentro del modal de imagen de la galería porque su
> `.shot-modal-main` ocupa el 100% de la altura y la región quedaba recortada; llevarlo al panel
> admin evita tocar el layout del modal (más estable) y mantiene el rol correcto.

---

## Punto 4 — Búsqueda por umbral de similitud

**Problema:** se mostraban los X mejores resultados (top-X) según un selector de la web.

**Solución:** mostrar **todos** los resultados por encima de un umbral de similitud configurable.

Backend (`retrieval_system.py`):
- `search_by_text` y `search_by_tags` filtran por `score >= umbral` (coseno denso 0–1 del Punto 2),
  en lugar de un top-K fijo (antes recibían el parámetro pero lo ignoraban).

Frontend (`js/gallery.js`, `js/api.js`, `css/style.css`):
- Se sustituye el selector "Mostrar [10/20/50/100] resultados" por un **slider "Similitud mínima"
  (0–100%)** con etiqueta en vivo; por defecto **40%**.
- El slider **no relanza** la búsqueda (solo actualiza el valor); la búsqueda se ejecuta
  **únicamente** al pulsar el icono de búsqueda o Enter, para evitar llamadas innecesarias.
- `api.searchImages(query, limit, scoreThreshold)`: `limit = 0` (galería) devuelve todos los
  resultados sobre el umbral; `limit > 0` conserva el recorte que sigue usando el panel admin.

---

## Punto 5 — Paginación en resultados de búsqueda

**Problema:** la galería mostraba una cantidad fija + botón "Ver más".

**Solución (solo en búsquedas):** dividir los resultados en **grupos de 20** con un selector
inferior para navegar sin restricciones. "Explorar todo" conserva "Ver más".

Frontend (`js/gallery.js`, `css/style.css`):
- La búsqueda guarda **todos** los resultados en `images` y los pagina en grupos de 20 (`PAGE_SIZE`).
- **Paginador inferior** (`#pager`): **‹ anterior / siguiente ›** + números de página con ventana
  (primera, última, actual ±1) y elipsis; página activa resaltada; scroll suave al cambiar.
- Flag `paginated`; funciones `renderSearchResults()` / `renderPager()`.
- "Explorar todo" (`loadImages`) desactiva la paginación y oculta el pager (sigue con "Ver más").
- El borrado re-renderiza la página actual (y ajusta el número de páginas si la última queda vacía).

---

## Punto 6 — Mensaje de total de imágenes

**Solución:** mensaje `#gallery-count` justo debajo de la barra de búsqueda (`js/gallery.js`,
`css/style.css`):
- **Sin búsqueda:** "N imágenes en la colección" (usa el `total` que devuelve `GET /images`, o una
  consulta ligera para usuarios que no exploran).
- **Con búsqueda:** "N resultados" (total devuelto por la consulta).
- `updateCountMessage()` según el flag `paginated`; se refresca al buscar, explorar y limpiar.

---

## Archivos modificados

**Backend** (`src/Sistema-de-catalogacion-de-imagenes`):
- `api/routes_upload.py` — reorden del pipeline; endpoints `/batch/dedup` y `/batch/ocr`.
- `api/routes_images.py` — endpoints de tags de Qdrant; `tags` en el listado.
- `retrieval_system.py` — RRF ponderado + `score` coseno; filtrado por umbral.
- `api_server.py` — pesos de progreso por defecto al nuevo orden.
- `calibration.json` — pesos/ratios del nuevo orden (con fase `dedup`).
- `calibrate.py` — mide el nuevo orden de fases.

**Frontend** (`frontend/Oderismo`):
- `js/api.js` — endpoints de subida reordenados; tags de Qdrant; umbral en `searchImages`.
- `js/gallery.js` — filtro por tags; slider de umbral; paginación; contador de total.
- `js/upload.js` — asistente de subida con el nuevo orden y dedup temprano.
- `js/admin-image-description.js` — editor de tags de Qdrant.
- `css/style.css` — estilos de filtro de tags, slider de umbral, paginador y contador.

## Configuración nueva (variables de entorno del motor)

- `RRF_DENSE_WEIGHT` (por defecto `1.0`) — peso de la rama densa en la fusión RRF.
- `RRF_SPARSE_WEIGHT` (por defecto `0.1`) — peso de la rama dispersa (sparse).
