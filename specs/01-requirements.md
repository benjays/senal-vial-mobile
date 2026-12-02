# 01 · Requerimientos

## Funcionales
| ID | Requerimiento | Prioridad | Criterio de aceptación verificable |
|---|---|---|---|
| RF-28 | Autenticar técnicos | Alta | Login/logout con Firebase Auth; sin sesión no se accede a pantallas privadas (AuthGuard). |
| RF-29 | Consultar señaléticas | Alta | Listado leído de Firestore con carga/vacío/error; tocar un ítem abre su ficha. |
| RF-30 | Crear señalética | Media | Formulario validado crea doc `senaleticas/SIG-000N` con ID correlativo. |
| RF-31/32 | Capturar y asociar foto | Alta | Se abre la cámara real, hay vista previa y la foto se sube a Storage asociada a la inspección. |
| RF-33/43 | Escanear QR | Alta | La cámara lee QR y abre la ficha del ID resuelto; QR desconocido muestra mensaje. |
| RF-34 | Registrar inspección | Alta | Doc en `inspecciones` con id, senaleticaId, fechaHora, tecnicoUid/Email, estado, observación. |
| RF-35 | Actualizar conservación | Alta | Selección Bueno/Regular/Malo; actualiza `estadoActual` de la señalética. |
| RF-37 | Observaciones y recomendaciones | Media | Campos guardados en la inspección. |
| RF-45 | Historial | Alta | Inspecciones de la señalética ordenadas de más reciente a más antigua. |

## No funcionales
| ID | Requisito | Verificación |
|---|---|---|
| RNF-01 | Mensajes de error comprensibles (credenciales, QR, permiso cámara, carga, red) | TC-02, 06, 07, 11 |
| RNF-02 | Sin secretos en repo; reglas Firebase no abiertas | `.gitignore`, `firestore.rules`, `storage.rules` |
| RNF-03 | Accesibilidad: áreas táctiles ≥ 48 dp, `Semantics`, contraste AA | Lista UX en 05-ui-spec.md |
| RNF-04 | Evitar envíos duplicados | Botones deshabilitados mientras `_guardando` |
| RNF-05 | Código por capas (UI / estado / datos) | `lib/features`, `lib/data`, `lib/shared` |
| RNF-06 | Adaptable a distintos tamaños sin overflow | `LayoutBuilder`, `SingleChildScrollView` |
