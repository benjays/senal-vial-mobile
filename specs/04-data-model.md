# 04 · Modelo de datos

## `senaleticas/{id}` (id = SIG-0001, estable)
| Campo | Tipo | Nota |
|---|---|---|
| id | string | igual al ID del documento |
| codigoQR | string | `SV:SIG-0001` |
| nombre | string | tipo/nombre |
| descripcion | string | |
| ubicacionTexto | string | |
| estadoActual | string | `bueno` \| `regular` \| `malo` |
| activa | bool | QR de inactivas se rechaza |
| fechaInstalacion | timestamp | |

## `inspecciones/{autoId}`
| Campo | Tipo | Nota |
|---|---|---|
| id | string | = ID del documento |
| senaleticaId | string | referencia por ID |
| tecnicoUid / tecnicoEmail | string | usuario autenticado |
| fechaHora | timestamp | |
| estadoConservacion | string | enum controlado |
| observacion / recomendacion | string | obs. ≤ 500 |
| fotoPath / fotoUrl | string? | ruta y URL en Storage |

## `contadores/senaleticas`: `{ ultimo: int }`

## Storage
`inspecciones/{senaleticaId}/{inspeccionId}.jpg` con metadatos `senaleticaId`, `inspeccionId`, `tecnicoUid`.

## Índices
Compuesto `inspecciones`: `senaleticaId ASC, fechaHora DESC` (`firestore.indexes.json`).

## Reglas de seguridad
Ver `firestore.rules` y `storage.rules`: solo usuarios autenticados; inspecciones inmutables y con `tecnicoUid == auth.uid`; senaléticas sin borrado y solo `estadoActual` editable; fotos < 5 MB y tipo imagen.
