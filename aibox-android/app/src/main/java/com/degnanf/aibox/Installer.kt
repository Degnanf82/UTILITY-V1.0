package com.degnanf.aibox

import android.app.PendingIntent
import android.content.Context
import android.content.Intent
import android.content.pm.PackageInstaller
import java.io.File
import java.net.HttpURLConnection
import java.net.URL
import java.security.MessageDigest

object Installer {
    /** Descarga el APK, verifica SHA-256 y lo instala con PackageInstaller. Llamar fuera del hilo UI. */
    fun downloadAndInstall(ctx: Context, app: StoreApp, onStatus: (String) -> Unit) {
        require(app.apkUrl.startsWith("https://")) { "Solo se permiten descargas HTTPS" }
        val file = File(ctx.cacheDir, "${app.pkg}.apk")
        val md = MessageDigest.getInstance("SHA-256")
        onStatus("Descargando ${app.name}...")
        val c = URL(app.apkUrl).openConnection() as HttpURLConnection
        c.connectTimeout = 15000; c.readTimeout = 30000
        c.inputStream.use { i -> file.outputStream().use { o ->
            val buf = ByteArray(64 * 1024)
            while (true) { val n = i.read(buf); if (n < 0) break; md.update(buf, 0, n); o.write(buf, 0, n) }
        } }
        val got = md.digest().joinToString("") { "%02x".format(it) }
        if (got != app.sha256) { file.delete(); throw IllegalStateException("SHA-256 no coincide, APK descartado") }

        onStatus("Instalando ${app.name}...")
        val pi = ctx.packageManager.packageInstaller
        val params = PackageInstaller.SessionParams(PackageInstaller.SessionParams.MODE_FULL_INSTALL)
        params.setAppPackageName(app.pkg)
        // Con INSTALL_PACKAGES (priv-app) la instalacion es silenciosa; sin el, se pide confirmar.
        params.setRequireUserAction(PackageInstaller.SessionParams.USER_ACTION_NOT_REQUIRED)
        val id = pi.createSession(params)
        pi.openSession(id).use { s ->
            file.inputStream().use { i -> s.openWrite("base.apk", 0, file.length()).use { o -> i.copyTo(o); s.fsync(o) } }
            val intent = Intent(ctx, InstallReceiver::class.java)
            val pend = PendingIntent.getBroadcast(ctx, id, intent, PendingIntent.FLAG_MUTABLE or PendingIntent.FLAG_UPDATE_CURRENT)
            s.commit(pend.intentSender)
        }
        file.delete()
    }
}
