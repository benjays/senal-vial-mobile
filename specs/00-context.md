# 00 · Contexto

**Proyecto:** Señal Vial Mobile · **Módulo:** CS-430-0 Desarrollo de Aplicaciones Móviles · **Evaluación:** Actividad 3 (03-12-2026)

## Problema
Una empresa que fabrica e instala señaléticas viales tiene la información de inspección dispersa en formularios, fotografías y registros manuales. No hay forma rápida de identificar una señal en terreno ni de ver su historial.

## Objetivo
App Android para que un técnico autenticado consulte señaléticas, identifique una con QR, registre una inspección (estado, observación, recomendación), y adjunte fotos tomadas con la cámara, con persistencia en Firebase.

## Usuarios
- **Técnico de terreno** (actor principal): inicia sesión, escanea, inspecciona.
- **Administrador** (fuera de la app): crea cuentas en Firebase Auth y carga datos iniciales.

## Alcance (MVP)
RF-28, RF-29, RF-30, RF-31/32, RF-33/43, RF-34, RF-35, RF-37, RF-45 (ver 01-requirements.md).

## Exclusiones
RF-38 (offline), RF-39 (sincronización), RF-40 (estado de sync), RF-41/42 (generar/descargar QR), RF-46 (reemplazo/desactivación QR). Los QR se generan externamente (`tools/make_assets.py`).

## Restricciones
Flutter/Dart, Android, Firebase (Auth, Firestore, Storage), Git/GitHub, trabajo individual, SDD, sin secretos en el repositorio.

## Supuestos
- Cuentas de técnico creadas manualmente en la consola de Firebase.
- Existe conexión a internet durante el uso (sin modo offline).
- El QR contiene solo el identificador (`SV:SIG-0001`), sin datos personales.
