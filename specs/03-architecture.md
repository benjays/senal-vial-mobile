# 03 · Arquitectura

```
UI (features/*_page.dart)  →  Estado (Provider: AuthProvider, SenaleticasProvider)  →  Datos (data/services/*)  →  Firebase
```
- **Navegación:** rutas nombradas (`app/routes.dart`); toda ruta se envuelve en `AuthGuard` (RF-28). Los IDs se pasan como argumentos de ruta.
- **Estado:** `provider` + `ChangeNotifier` para sesión y listado; las pantallas de detalle/historial usan `FutureBuilder` sobre repositorios.
- **Capas:** `data/models` (clases tipadas y null-safe, validación de ID), `data/services` (Auth, Firestore, Storage), `features` (pantallas), `shared` (widgets de estado, validadores), `app` (tema, rutas).
- **Firebase:** Auth (correo/contraseña), Firestore (`senaleticas`, `inspecciones`, `contadores`), Storage (`inspecciones/{senaleticaId}/{inspeccionId}.jpg`).

## Decisiones técnicas
| Decisión | Justificación |
|---|---|
| `provider` | Simple, requerido por la rúbrica (Provider/Riverpod), suficiente para el MVP. |
| `mobile_scanner` | Mantenido, usa la cámara real y controla lecturas duplicadas (`noDuplicates`). |
| `image_picker` (ImageSource.camera) | Captura real con la cámara del sistema y manejo de permiso denegado. |
| `permission_handler` | Abrir ajustes cuando el permiso fue denegado. |
| Persistencia offline desactivada | RF-38/39/40 excluidos; evita "éxito falso" sin red (TC-11). |
| Transacción para guardar inspección + estado | Atomicidad y falla explícita sin conexión. |
| ID correlativo con transacción sobre `contadores/senaleticas` | ID estable y único (SIG-0001). |
