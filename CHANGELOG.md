# CHANGELOG — TOOL UTILITY BY DEGNANF

Formato por versiones. El menú principal y el submenú **Herramientas ADB/FASTBOOT**
(opción 14) concentran las funciones nuevas.

---

## V1.3 — 2026-12-06

### AI Box / CarPlay Android 15
- Opción **14 → F**: submenú para AI Box (CarPlay/Android Auto inalámbrico con
  Android 15, Netflix, YouTube, tienda de apps):
  - Instala por lote todas las APK de la carpeta `AIBOX_APPS\`.
  - Lista apps instaladas, info del box (Android, modelo, pantalla, DPI).
  - Cambia el DPI (con opción de restaurar) y una guía rápida de uso.
- **14 → F → 6**: diagnóstico de integración (chip, root, particiones, apps de CarPlay) a `AIBOX_INFO_*.txt`.
- Proyecto Android base en `aibox-android/` (launcher, tienda, integración priv-app en `rom/`).
- No se incluyen APK de terceros: se copian a `AIBOX_APPS\` desde fuentes oficiales.

---

## V1.2 — 2026-11-23

### Combinaciones de botones, utilidades rápidas y auto-chequeo
- Opción **14 → D**: combinaciones de botones físicos por marca para entrar a
  Recovery / Download / Fastboot / BROM (Samsung, Xiaomi, Motorola, Huawei/Honor,
  Oppo/Realme/OnePlus, Vivo, MediaTek, Pixel/LG). Útil cuando no hay ADB.
- Opción **14 → E**: utilidades rápidas ADB:
  - **ADB inalámbrico**: detecta la IP WiFi del equipo, hace `adb tcpip 5555` y
    `adb connect`, para trabajar sin cable.
  - **Captura de pantalla al PC** (`exec-out screencap`) a `CAPTURAS\`.
- **Auto-chequeo al inicio** (`:toolcheck`): avisa si falta adb, fastboot, 7za
  o scrcpy antes de usar el menú.

### Códigos de prueba / diagnóstico por marca
- Opción **14 → C**: pantalla de referencia con los códigos de diagnóstico de
  fábrica (que se marcan en el teléfono) por marca: Universal, Samsung, Xiaomi/
  Redmi/POCO, Motorola, Huawei/Honor, Oppo/Realme/OnePlus, Vivo/iQOO, MediaTek
  (Tecno/Infinix/itel) y LG. Incluye IMEI (`*#06#`), menús de test de hardware
  (ej. Samsung `*#0*#`), info de firmware, etc. Los códigos que **borran datos**
  están marcados con aviso. Se aclara que varían por modelo.

### Diagnóstico de batería
- Opción **14 → B**: lee `dumpsys battery` y, si el equipo lo expone, la
  capacidad de diseño vs actual y los ciclos (`/sys/class/power_supply`).
  Muestra nivel, estado, salud, temperatura, voltaje, tecnología y una
  **salud estimada %** (actual/diseño); avisa si baja de 80 %. Guarda
  `BATERIA_<serial>.txt`. Sin root; los datos que el equipo no exponga quedan vacíos.

### scrcpy mejorado y respaldo de datos del cliente
- Opción **7** (menú principal) ahora es un submenú de scrcpy 2.1.1: espejo
  normal, espejo optimizado (pantalla del tel. apagada + despierto), **grabar
  pantalla con audio** a `GRABACIONES\` y espejo de baja resolución.
- Opción **14 → 5 → 4**: **respaldo de fotos/datos del cliente al PC** sin root
  (`adb pull` de DCIM, Pictures, Movies, Music, Download, Documents, Recordings
  y WhatsApp) a `BACKUPS\DATOS_<serial>_<fecha>\`. Util antes de formatear.

### Enlace a Frija (alternativa gráfica)
- Opción **14 → 8 → 4**: abre la **fuente oficial de Frija** (hilo de XDA del
  autor) para descargarla aparte. No se incluye el binario (freeware de
  licencia no redistribuible); solo se enlaza. samloader sigue siendo la
  herramienta integrada (descarga + flasheo). Enlace en `config.ini`
  (`CFG_FRIJA`).

### Flasheo de firmware Samsung oficial
- Opción **14 → 8 → 3**: flashea en modo Download el firmware oficial ya
  descargado (opción 2). Extrae el `.zip` con `7za`, detecta los `.tar.md5`
  (BL/AP/CP y HOME_CSC o CSC), **prefiere HOME_CSC** (conserva datos) y usa
  `samloader flash --wait`. Avisa de hacer el backup anti-brick antes y de que
  solo-CSC borra datos. Requiere el driver USB Samsung (menú 6).

### Guía de cuenta / FRP por proceso oficial
- Opción **14 → 9**: pantalla que guía el **camino legítimo** cuando un cliente
  trae un equipo bloqueado por cuenta Google / FRP: exige prueba de propiedad,
  deriva a los canales oficiales de recuperación (Google, Samsung, Xiaomi,
  Huawei) y al operador para candado de red, y propone reinstalar firmware
  oficial como servicio cobrable. **No salta ni evade el FRP.**

### Correcciones
- Rutinas de lectura por fastboot (`:fastbootreadmiqcom`, `:fastbootreadmotoqcom`):
  eliminado un paréntesis `)` de más que dejaba los bloques `if/else`
  desbalanceados. Estas rutinas todavía **no están conectadas al menú**
  (código para una futura función de info por fastboot); además la rama `cid`
  de Motorola tiene una limitación de *delayed expansion* pendiente si se
  llegara a usar.

### Fase 6 — OTA multi-marca
- Opción **11** ampliada: además de Samsung, Xiaomi/Redmi/POCO y Oppo, ahora
  desactiva las apps de actualización OTA de **Vivo/iQOO**, **Realme**,
  **OnePlus** y **Transsion (Tecno/Infinix/itel)**.
- Usa `pm disable-user --user 0` (reversible con `pm enable`), probando una
  lista de paquetes candidatos por marca; los que no existen se omiten.

---

## V1.1 — 2026-11-17

### Correcciones de base
- Submenú de drivers, opción 5 (OPPO): `:goto:OPPO` era una etiqueta, no un salto.
- Opción 11 (OTA Xiaomi): flag inválido `-usuario` corregido a `--user`.
- Opción 1 (Visual C++): `pause >null` creaba un archivo basura `null`.
- platform-tools (adb, fastboot y DLLs) actualizadas a **37.0.1** (raíz y `scrcpy/`).

### Fase 1 — Base del submenú Herramientas
- Estado del dispositivo en el encabezado (ADB / FASTBOOT / NINGUNO).
- Soporte multi-dispositivo (`adb -s`).
- Enlaces de descarga movidos a `config.ini`.
- Opción 14: [1] Instalar APK, [2] Reiniciar a modo, [3] Reporte a `.txt`,
  [4] Estado de red y guía de desbloqueo oficial.

### Fase 2 — Backup anti-brick
- Opción 14 → 5: respaldo de particiones críticas (efs, persist, modemst, nvram,
  fsc, fsg) con root, restauración con lista blanca y confirmación, y
  `adb backup` de apps.

### Fase 3 — Debloat seguro
- Opción 14 → 6: quitar paquetes `Recommended` de UAD-ng (GPL-3.0) sin root,
  reversible; listar apps instaladas y quitar una app por nombre (manual).

### Fase 4 — Recuperación de equipo
- Opción 14 → 7: diagnóstico fastboot, ejecución del script oficial de flasheo
  de una carpeta de firmware, y guía para EDL/BROM/Download (servicio oficial).

### Fase 5 — Firmware Samsung oficial
- Opción 14 → 8: ver versión y descargar firmware oficial con **samloader**
  (Apache-2.0), binarios x64 y ARM64 incluidos con licencia y SHA-256.

---

## Fuera de alcance (por decisión de seguridad)
No se incluye ni se incluirá: bypass de FRP o cuenta Google, desbloqueo de red
por exploits/edición de NV-EFS, activadores de licencias, desactivación de
Windows Defender, ni loaders EDL/BROM de terceros.

## Nota de pruebas
Todo el trabajo está validado de forma **estática** (estructura, etiquetas,
enrutamiento, alineación del menú). Aún **no se ha ejecutado en Windows con un
dispositivo real**. Conviene probar en un equipo de prueba antes de usarlo con
clientes, sobre todo el respaldo/restauración de particiones y el flasheo.
