# 05 · Especificación de UI

## Flujo
Login → Menú técnico → (Listado → Ficha) | (Escáner QR → Ficha) | Nueva señalética → Ficha → Nueva inspección (cámara) → Historial.

| Pantalla | Archivo | Estados |
|---|---|---|
| Login | `features/auth/login_page.dart` | validación, cargando, error credenciales |
| Menú | `features/home/home_page.dart` | GridView de accesos, cerrar sesión |
| Listado | `features/senaletica/senaleticas_page.dart` | cargando, vacío, error+reintentar, lista |
| Ficha | `senaletica_detail_page.dart` | cargando, no existe, error, datos |
| Escáner | `features/qr_scanner/qr_scanner_page.dart` | cámara, procesando, QR desconocido, permiso denegado |
| Formulario inspección | `features/inspecciones/inspeccion_form_page.dart` | validación, foto, guardando, permiso denegado |
| Historial | `features/inspecciones/historial_page.dart` | cargando, vacío, error, lista con foto |

## Lista de verificación UX/UI (accesibilidad)
- [ ] Áreas táctiles ≥ 48 dp (botones 52 dp, IconButton por defecto 48).
- [ ] `Semantics`/`tooltip` en logo, accesos y botones de icono.
- [ ] Contraste: texto asfalto `#1F2933` sobre amarillo `#FFC400` ≥ 9:1; blanco sobre asfalto ≥ 14:1.
- [ ] Sin overflow en 360×640 y 412×915 (scroll + `LayoutBuilder`).
- [ ] Errores no dependen solo del color (icono + texto).

**Wireframes/capturas:** agregar en `docs/screens/` las capturas reales del paso final.
