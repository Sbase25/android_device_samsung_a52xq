/*
 * SPDX-FileCopyrightText: The LineageOS Project
 * SPDX-License-Identifier: Apache-2.0
 */

package org.lineageos.camera64;

import android.os.SystemProperties;
import android.service.quicksettings.Tile;
import android.service.quicksettings.TileService;

/**
 * Switches the main camera between its binned 16 MP mode and the full 64 MP
 * sensor mode. The IMX682 remosaics in the sensor, so the full mode gives real
 * 64 MP pictures, but it runs at 15 fps. Vendor init applies the setting and
 * restarts the camera provider.
 */
public class FullResTileService extends TileService {
    private static final String PROP = "persist.sys.camera.64mp";

    @Override
    public void onStartListening() {
        super.onStartListening();
        update();
    }

    @Override
    public void onClick() {
        super.onClick();
        boolean enable = !SystemProperties.getBoolean(PROP, false);
        SystemProperties.set(PROP, enable ? "1" : "0");
        update();
    }

    private void update() {
        Tile tile = getQsTile();
        if (tile == null) return;
        boolean on = SystemProperties.getBoolean(PROP, false);
        tile.setState(on ? Tile.STATE_ACTIVE : Tile.STATE_INACTIVE);
        tile.setSubtitle(getString(on ? R.string.tile_on : R.string.tile_off));
        tile.updateTile();
    }
}
