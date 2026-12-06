package com.degnanf.aibox

import android.content.Context
import org.json.JSONObject
import java.net.HttpURLConnection
import java.net.URL

data class StoreApp(
    val name: String,
    val pkg: String,
    val apkUrl: String,
    val sha256: String,
    val description: String,
)

object Catalog {
    /** Cambia esto por la URL HTTPS de tu catalogo. Si falla, se usa assets/catalog.json. */
    const val REMOTE_URL = ""

    fun load(ctx: Context): List<StoreApp> {
        val text = fetchRemote() ?: ctx.assets.open("catalog.json").bufferedReader().use { it.readText() }
        val arr = JSONObject(text).getJSONArray("apps")
        return (0 until arr.length()).map {
            val o = arr.getJSONObject(it)
            StoreApp(
                o.getString("name"), o.getString("package"), o.getString("apkUrl"),
                o.getString("sha256").lowercase(), o.optString("description"),
            )
        }
    }

    private fun fetchRemote(): String? {
        if (!REMOTE_URL.startsWith("https://")) return null
        return try {
            val c = URL(REMOTE_URL).openConnection() as HttpURLConnection
            c.connectTimeout = 8000; c.readTimeout = 8000
            c.inputStream.bufferedReader().use { it.readText() }
        } catch (e: Exception) { null }
    }
}
