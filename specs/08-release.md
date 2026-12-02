# 08 · Release

- **Versión:** 1.0.0 (build 1) · **Tag:** `v1.0.0`
- **Compilación APK:** `flutter build apk --release` → `build/app/outputs/flutter-apk/app-release.apk`
- **Compilación AAB:** `flutter build appbundle --release` → `build/app/outputs/bundle/release/app-release.aab`
- **Firma:** keystore propio fuera del repositorio; configurar `android/key.properties` (ver `tools/android/`). Verificar con `keytool -printcert -jarfile app-release.aab`.
- **GitHub Release:** _(pegar enlace)_ · **APK:** _(pegar URL directa)_
- **Cambios:** ver `CHANGELOG.md`.
