/*
 * SPDX-FileCopyrightText: 2026 Ahmet033
 * SPDX-License-Identifier: Apache-2.0
 */

package org.zeus.parts

import android.content.BroadcastReceiver
import android.content.Context
import android.content.Intent
import android.os.Handler
import android.os.Looper

class BootCompletedReceiver : BroadcastReceiver() {
    override fun onReceive(context: Context, intent: Intent) {
        when (intent.action) {
            Intent.ACTION_LOCKED_BOOT_COMPLETED, Intent.ACTION_BOOT_COMPLETED -> {
                DisplayResolution.applyDefaultOnce(context)
                ScreenSaturation.restore(context)
                // ColorDisplayService applies the color mode after unlock, which resets the
                // SurfaceFlinger saturation to 1.0: apply it again a few seconds later.
                val app = context.applicationContext
                val handler = Handler(Looper.getMainLooper())
                val pending = goAsync()
                REAPPLY_DELAYS_MS.forEach { handler.postDelayed({ ScreenSaturation.restore(app) }, it) }
                handler.postDelayed({ pending.finish() }, REAPPLY_DELAYS_MS.last() + 100)
            }
        }
    }

    private companion object {
        val REAPPLY_DELAYS_MS = longArrayOf(2000, 5000, 9000)
    }
}
