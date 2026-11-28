/*
 * SPDX-FileCopyrightText: 2026 Ahmet033
 * SPDX-License-Identifier: Apache-2.0
 */

package org.zeus.parts

import android.os.Bundle
import androidx.preference.ListPreference
import androidx.preference.Preference
import com.android.settingslib.widget.SettingsBasePreferenceFragment
import com.android.settingslib.widget.SliderPreference

class DisplayTuningFragment :
    SettingsBasePreferenceFragment(), Preference.OnPreferenceChangeListener {

    private val saturation by lazy { findPreference<SliderPreference>(KEY_SATURATION)!! }
    private val resolution by lazy { findPreference<ListPreference>(KEY_RESOLUTION)!! }

    override fun onCreatePreferences(savedInstanceState: Bundle?, rootKey: String?) {
        setPreferencesFromResource(R.xml.display_tuning, rootKey)
        saturation.onPreferenceChangeListener = this

        if (DisplayResolution.isSupported()) {
            resolution.entries = arrayOf(
                getString(R.string.display_resolution_fhd),
                getString(R.string.display_resolution_wqhd))
            resolution.entryValues = arrayOf(
                DisplayResolution.FHD_WIDTH.toString(),
                DisplayResolution.WQHD_WIDTH.toString())
            resolution.onPreferenceChangeListener = this
        } else {
            resolution.isVisible = false
            findPreference<Preference>(KEY_FOOTER)?.isVisible = false
        }
    }

    override fun onResume() {
        super.onResume()
        saturation.value = ScreenSaturation.get(requireContext())
        updateSaturationSummary(saturation.value)
        updateResolution()
    }

    override fun onPreferenceChange(preference: Preference, newValue: Any?): Boolean {
        when (preference) {
            saturation -> {
                ScreenSaturation.set(requireContext(), newValue as Int)
                updateSaturationSummary(newValue)
            }
            resolution -> {
                val width = (newValue as String).toInt()
                Thread { DisplayResolution.apply(width) }.start()
                resolution.value = newValue
                resolution.summary = resolution.entry
            }
        }
        return true
    }

    private fun updateSaturationSummary(value: Int) {
        saturation.summary = getString(R.string.screen_saturation_summary_value, value)
    }

    private fun updateResolution() {
        if (!resolution.isVisible) return
        val width = DisplayResolution.currentWidth() ?: return
        resolution.value = width.toString()
        resolution.summary = resolution.entry
    }

    companion object {
        private const val KEY_SATURATION = "screen_saturation"
        private const val KEY_RESOLUTION = "display_resolution"
        private const val KEY_FOOTER = "display_resolution_footer"
    }
}
