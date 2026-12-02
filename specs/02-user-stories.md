# 02 · Historias de usuario

**HU-01 (RF-28)** Como técnico, quiero iniciar sesión con correo y contraseña, para acceder solo yo a los datos.
- *Given* credenciales válidas *When* presiono Ingresar *Then* veo el menú técnico.
- *Given* contraseña incorrecta *When* presiono Ingresar *Then* veo "Credenciales inválidas" y no entro.
- *Given* no hay sesión *When* intento abrir una pantalla privada *Then* veo el login.

**HU-02 (RF-29)** Como técnico, quiero ver el listado de señaléticas y su ficha, para conocer su estado.
- *Given* hay datos *When* abro el listado *Then* veo ID, nombre, ubicación y estado.
- *Given* no hay datos *Then* veo estado vacío. *Given* falla la red *Then* veo error con botón Reintentar.

**HU-03 (RF-30)** Como técnico, quiero crear una señalética nueva en terreno, para registrar activos no catalogados.
- *Given* campos obligatorios vacíos *When* guardo *Then* se muestran errores y no se envía.
- *Given* datos válidos *When* guardo *Then* se crea `SIG-000N` y vuelvo al listado.

**HU-04 (RF-33/43)** Como técnico, quiero escanear el QR de la señal, para abrir su ficha sin buscarla.
- *Given* QR registrado *Then* se abre la ficha correcta.
- *Given* QR desconocido *Then* veo "QR desconocido" y puedo escanear de nuevo.
- *Given* permiso de cámara denegado *Then* veo explicación y botón Abrir ajustes.

**HU-05 (RF-34/35/37)** Como técnico, quiero registrar una inspección con estado, observación y recomendación, para dejar constancia.
- *Given* formulario válido *When* guardo *Then* se crea la inspección con fecha, UID/correo y se actualiza el estado actual.
- *Given* no hay red *When* guardo *Then* veo error y no se informa éxito.

**HU-06 (RF-31/32)** Como técnico, quiero adjuntar una foto tomada con la cámara, para tener evidencia.
- *Given* permiso concedido *When* tomo la foto *Then* veo vista previa y se sube a Storage al guardar.

**HU-07 (RF-45)** Como técnico, quiero ver inspecciones anteriores de una señalética, para comparar su evolución.
- *Given* hay inspecciones *Then* aparecen de la más reciente a la más antigua con su foto.
