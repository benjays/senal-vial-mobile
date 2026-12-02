# 07 · Trazabilidad

| RF | Historia | Especificación | Código | Prueba | Commit / evidencia |
|---|---|---|---|---|---|
| RF-28 | HU-01 | 01, 03 | `auth_service.dart`, `auth_provider.dart`, `login_page.dart`, `routes.dart` (AuthGuard) | TC-01,02,03 | _(hash tras compilar)_ |
| RF-29 | HU-02 | 01, 04 | `senaletica_repository.dart`, `senaleticas_*`, `senaletica_detail_page.dart` | TC-04 | |
| RF-30 | HU-03 | 01, 04 | `senaletica_form_page.dart`, `crear()` | manual | |
| RF-31/32 | HU-06 | 04, 05 | `inspeccion_form_page.dart`, `inspeccion_repository.dart` | TC-08,09 | |
| RF-33/43 | HU-04 | 05 | `qr_scanner_page.dart`, `resolverQr()` | TC-05,06,07 | |
| RF-34 | HU-05 | 04 | `inspeccion_repository.guardar()` | TC-09,11 | |
| RF-35 | HU-05 | 04 | `estado_conservacion.dart`, transacción | TC-09 | |
| RF-37 | HU-05 | 04 | campos observacion/recomendacion | TC-09 | |
| RF-45 | HU-07 | 04 | `historial_page.dart`, `historial()` | TC-10 | |

Completar la columna de commits con `git log --oneline` real.
