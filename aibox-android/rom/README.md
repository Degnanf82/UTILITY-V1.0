# Integracion como app de sistema (priv-app)

Resultado: AI Box queda en `/product/priv-app/AiBox`, recibe `INSTALL_PACKAGES`
y la tienda instala APK **sin pedir confirmacion**.

## Pasos (arbol AOSP / ROM del fabricante)
1. Compilar: `gradle :app:assembleRelease` y firmar con la clave `platform` de la ROM
   (o dejar `certificate: "PRESIGNED"` si ya esta firmado).
2. Copiar `rom/*` a `vendor/degnanf/aibox/` y poner el APK como `AiBox.apk`.
3. Agregar `aibox.mk` al producto del box; quitar Launcher3.
4. Compilar la imagen y flashear `product.img`.

## Notas
- **El XML de privapp-permissions es obligatorio**: desde Android 9, un priv-app con un
  permiso privilegiado no listado ahi hace que el sistema no arranque (bootloop).
- Probar sin reflashear (solo en un box con root / userdebug):
  `adb root && adb remount && adb push AiBox.apk /product/priv-app/AiBox/AiBox.apk`
  y copiar el XML a `/product/etc/permissions/`; luego `adb reboot`.
- Si el fabricante del box no da la fuente de la ROM, esto no se puede hacer: sin
  acceso al sistema el APK solo se instala como app normal (pide confirmar).
- Compilado y probado: **no**; son plantillas validas segun la estructura de Soong/AOSP
  pero deben ajustarse al arbol concreto del box.
