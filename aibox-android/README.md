# AI Box (Android 15) — Launcher + Tienda de aplicaciones

Proyecto base para el sistema del adaptador inalambrico CarPlay / Android Auto.

- `MainActivity`: launcher (HOME). Tiles: Netflix, YouTube, Android Auto, Tienda.
- `StoreActivity`: tienda propia. Lee `assets/catalog.json` (o `Catalog.REMOTE_URL`),
  descarga por HTTPS, **verifica SHA-256** e instala con `PackageInstaller`.
- Para instalar sin confirmacion del usuario la app debe ser app de sistema/privilegiada
  (integrarla en la ROM del box); en Android normal se pide confirmar.

## Compilar
Abrir `aibox-android/` en Android Studio, o `gradle :app:assembleDebug`.
(Estado: codigo sin compilar todavia; falta el wrapper de Gradle.)

## Pendiente (no incluido)
- Stack CarPlay/Android Auto inalambrico: depende del hardware/SoC y de licencias de
  Apple (MFi) y Google; no se implementa en esta app.
- Catalogo real, firma de APK propia, iconos y UI definitiva.
