package com.degnanf.aibox

import android.app.Activity
import android.content.Intent
import android.os.Bundle
import android.view.Gravity
import android.widget.*

/** Launcher del AI Box: accesos a Netflix, YouTube, Android Auto/CarPlay, tienda y todas las apps. */
class MainActivity : Activity() {
    private data class Tile(val label: String, val pkg: String?)

    private val tiles = listOf(
        Tile("Netflix", "com.netflix.mediaclient"),
        Tile("YouTube", "com.google.android.youtube"),
        Tile("Android Auto", "com.google.android.projection.gearhead"),
        Tile("Tienda de apps", null),
    )

    override fun onCreate(b: Bundle?) {
        super.onCreate(b)
        val grid = GridLayout(this).apply { columnCount = 4; setPadding(48, 48, 48, 48) }
        tiles.forEach { t ->
            grid.addView(Button(this).apply {
                text = t.label; textSize = 20f
                layoutParams = GridLayout.LayoutParams().apply { width = 0; height = 280; setMargins(16, 16, 16, 16)
                    columnSpec = GridLayout.spec(GridLayout.UNDEFINED, 1f) }
                setOnClickListener { open(t) }
            })
        }
        setContentView(FrameLayout(this).apply { addView(grid, FrameLayout.LayoutParams(-1, -2, Gravity.CENTER)) })
    }

    private fun open(t: Tile) {
        val launch = t.pkg?.let { packageManager.getLaunchIntentForPackage(it) }
        when {
            t.pkg == null -> startActivity(Intent(this, StoreActivity::class.java))
            launch != null -> startActivity(launch)
            else -> { // no instalada: abrir tienda
                Toast.makeText(this, "${t.label} no esta instalada", Toast.LENGTH_SHORT).show()
                startActivity(Intent(this, StoreActivity::class.java))
            }
        }
    }
}
