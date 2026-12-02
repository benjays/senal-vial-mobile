# Señal Vial Mobile

App Android (Flutter) para que técnicos autenticados consulten señaléticas, escaneen su QR, registren inspecciones con foto y consulten el historial. Persistencia en Firebase (Auth, Firestore, Storage). Módulo CS-430-0.

## Alcance
**Implementado:** RF-28, 29, 30, 31/32, 33/43, 34, 35, 37, 45. **No implementado (excluido):** RF-38, 39, 40, 41/42, 46 (offline, sincronización, generación de QR, reemplazo de QR).

## Tecnologías
Flutter ≥ 3.22 / Dart ≥ 3.4, Android minSdk 23. Dependencias (justificación en `specs/03-architecture.md`): `firebase_core/auth/cloud_firestore/firebase_storage`, `provider`, `mobile_scanner`, `image_picker`, `permission_handler`, `intl`. Verifica compatibilidad con `flutter pub get` y tu versión de Flutter.

## Configuración
1. `git clone <repo> && cd senal-vial-mobile`
2. Esta carpeta contiene `lib/` y `pubspec.yaml`; genera la plataforma Android: `flutter create . --platforms=android --org cl.senalvial --project-name senal_vial`. Luego restaura tus fuentes por si se sobrescribieron (`git checkout -- lib pubspec.yaml test`) y **borra** `test/widget_test.dart` si se generó (referencia a `MyApp`).
3. Crea un proyecto en Firebase; habilita **Authentication (correo/contraseña)**, **Firestore** y **Storage**.
4. `dart pub global activate flutterfire_cli && flutterfire configure` (genera `lib/firebase_options.dart` y `google-services.json`, ambos ignorados por git).
5. Agrega permisos al manifest (`tools/android/AndroidManifest.snippet.xml`) y fija `minSdk = 23`.
6. Publica reglas e índices: `firebase deploy --only firestore:rules,firestore:indexes,storage` (o pégalos en la consola).
7. Crea un usuario en Authentication y carga datos de prueba (`tools/seed/seed.js`, ver cabecera, o créalos desde la app).
8. `flutter pub get && flutter run`

## Firestore y Storage
Ver `specs/04-data-model.md`. Storage: `inspecciones/{senaleticaId}/{inspeccionId}.jpg`.

## Seguridad
Reglas en `firestore.rules` y `storage.rules`. Permisos Android: `CAMERA`, `INTERNET`. No se versionan `google-services.json`, `firebase_options.dart`, keystore ni `key.properties`.

## Compilación (sin exponer secretos)
```
keytool -genkey -v -keystore ~/senalvial-release.jks -keyalg RSA -keysize 2048 -validity 10000 -alias senalvial
# copiar tools/android/key.properties.example a android/key.properties y completar; configurar firma (tools/android/build.gradle.kts.snippet)
flutter build apk --release
flutter build appbundle --release
```
## Release
Enlace al GitHub Release: _(completar)_ · Notas: `CHANGELOG.md`

## Pruebas
`flutter test` y matriz manual en `specs/06-test-plan.md`.

## IA y recursos externos
Ver `docs/AI-USAGE.md`. Identidad visual propia (`docs/brand-guide.md`).
