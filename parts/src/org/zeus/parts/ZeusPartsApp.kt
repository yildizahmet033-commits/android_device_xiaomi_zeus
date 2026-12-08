/*
 * SPDX-FileCopyrightText: 2026 Ahmet033
 * SPDX-License-Identifier: Apache-2.0
 */

package org.zeus.parts

import android.app.Application
import android.database.ContentObserver
import android.os.Handler
import android.os.Looper
import android.provider.Settings

class ZeusPartsApp : Application() {
    private val handler = Handler(Looper.getMainLooper())
    private val reapply = Runnable { ScreenSaturation.reapply(this) }

    override fun onCreate() {
        super.onCreate()
        DisplayResolution.applyDefaultOnce(this)
        ScreenSaturation.restore(this)
        // Changing the color mode resets the SurfaceFlinger saturation, apply it again
        val observer = object : ContentObserver(handler) {
            override fun onChange(selfChange: Boolean) {
                handler.removeCallbacks(reapply)
                handler.postDelayed(reapply, 500)
            }
        }
        contentResolver.registerContentObserver(
            Settings.System.getUriFor(Settings.System.DISPLAY_COLOR_MODE), false, observer)
    }
}
