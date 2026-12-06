package com.degnanf.aibox

import android.app.Activity
import android.os.Bundle
import android.view.Gravity
import android.widget.*

/** Tienda de aplicaciones: lista el catalogo y descarga/instala con verificacion SHA-256. */
class StoreActivity : Activity() {
    override fun onCreate(b: Bundle?) {
        super.onCreate(b)
        val list = LinearLayout(this).apply { orientation = LinearLayout.VERTICAL; setPadding(48, 32, 48, 32) }
        val status = TextView(this).apply { textSize = 16f }
        list.addView(TextView(this).apply { text = "Tienda de aplicaciones"; textSize = 28f })
        list.addView(status)
        setContentView(ScrollView(this).apply { addView(list) })

        Thread {
            try {
                val apps = Catalog.load(this)
                runOnUiThread {
                    apps.forEach { app ->
                        val row = LinearLayout(this).apply { gravity = Gravity.CENTER_VERTICAL; setPadding(0, 16, 0, 16) }
                        row.addView(TextView(this).apply {
                            text = "${app.name}\n${app.description}"; textSize = 18f
                            layoutParams = LinearLayout.LayoutParams(0, -2, 1f)
                        })
                        row.addView(Button(this).apply {
                            text = "Instalar"
                            setOnClickListener { install(app, status) }
                        })
                        list.addView(row)
                    }
                }
            } catch (e: Exception) { runOnUiThread { status.text = "Error al cargar catalogo: ${e.message}" } }
        }.start()
    }

    private fun install(app: StoreApp, status: TextView) {
        Thread {
            try {
                Installer.downloadAndInstall(this, app) { m -> runOnUiThread { status.text = m } }
            } catch (e: Exception) { runOnUiThread { status.text = "Error: ${e.message}" } }
        }.start()
    }
}
