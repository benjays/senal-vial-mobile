# 06 · Plan de pruebas

Datos de prueba: `tools/seed/senaleticas.json`; QR en `assets/qr_test/` (SIG-0001..0005; SIG-9999 inexistente; `https_example_com` ajeno). SIG-0005 está inactiva.
Cuenta de prueba: crear `tecnico1@senalvial.test` en Firebase Auth (no versionar contraseñas).

| ID | Escenario | Pasos | Resultado esperado | Estado / evidencia |
|---|---|---|---|---|
| TC-01 | Login válido | Ingresar credenciales correctas | Menú técnico | ☐ pendiente (captura) |
| TC-02 | Contraseña incorrecta | Ingresar clave errónea | "Credenciales inválidas", sin sesión | ☐ |
| TC-03 | Pantalla privada sin sesión | Cerrar sesión desde el listado | Login, sin pantallas privadas | ☐ |
| TC-04 | Consultar señaléticas | Abrir listado | Documentos reales de Firestore | ☐ |
| TC-05 | QR registrado | Escanear SIG-0001 | Ficha de SIG-0001 | ☐ |
| TC-06 | QR desconocido | Escanear SIG-9999, SIG-0005 y example.com | "QR desconocido" | ☐ |
| TC-07 | Permiso de cámara denegado | Denegar y reintentar | Explicación + Abrir ajustes, sin bloqueo | ☐ |
| TC-08 | Capturar foto | Tomar foto en inspección | Vista previa de imagen real | ☐ |
| TC-09 | Guardar inspección + foto | Guardar | Doc en Firestore y archivo en Storage | ☐ |
| TC-10 | Historial | Abrir historial | Inspecciones del activo, recientes primero | ☐ |
| TC-11 | Falla de red al guardar | Modo avión y guardar | Error; no se informa éxito | ☐ |
| TC-12 | Instalar APK release | `adb install` / instalar archivo | Instala, inicia y completa el flujo | ☐ |

Pruebas automáticas: `flutter test` (`test/validators_test.dart`). **Este documento se completa con resultados reales del dispositivo.**
