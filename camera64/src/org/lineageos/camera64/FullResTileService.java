/*
 * SPDX-FileCopyrightText: The LineageOS Project
 * SPDX-License-Identifier: Apache-2.0
 */

package org.lineageos.camera64;

import android.app.ActivityManager;
import android.hardware.camera2.CameraAccessException;
import android.hardware.camera2.CameraManager;
import android.os.Handler;
import android.os.Looper;
import android.os.SystemProperties;
import android.service.quicksettings.Tile;
import android.service.quicksettings.TileService;

import java.util.Arrays;

/**
 * Switches the main camera between its binned 16 MP mode and the full 64 MP
 * sensor mode. The IMX682 remosaics in the sensor, so the full mode gives real
 * 64 MP pictures, but it runs at 15 fps. Vendor init applies the setting and
 * restarts the camera provider, which takes about 12 seconds. The tile is
 * unavailable until the main camera is back.
 */
public class FullResTileService extends TileService {
    private static final String PROP = "persist.sys.camera.64mp";
    private static final String MAIN_CAMERA_ID = "0";
    private static final String CAMERA_APP = "org.lineageos.aperture";
    // Leaves init enough time to stop the old camera provider.
    private static final long FIRST_CHECK_MS = 3000;
    private static final long CHECK_INTERVAL_MS = 1000;

    private static boolean sSwitching;

    private final Handler mHandler = new Handler(Looper.getMainLooper());
    private final Runnable mCheckCamera = this::checkCamera;

    @Override
    public void onStartListening() {
        super.onStartListening();
        update();
        if (!isCameraReady()) scheduleCheck(CHECK_INTERVAL_MS);
    }

    @Override
    public void onClick() {
        super.onClick();
        boolean enable = !SystemProperties.getBoolean(PROP, false);
        // A running camera app keeps using the picture sizes of the old mode.
        getSystemService(ActivityManager.class).forceStopPackage(CAMERA_APP);
        SystemProperties.set(PROP, enable ? "1" : "0");
        sSwitching = true;
        update();
        scheduleCheck(FIRST_CHECK_MS);
    }

    private void scheduleCheck(long delayMs) {
        mHandler.removeCallbacks(mCheckCamera);
        mHandler.postDelayed(mCheckCamera, delayMs);
    }

    private void checkCamera() {
        sSwitching = false;
        if (!isCameraReady()) scheduleCheck(CHECK_INTERVAL_MS);
        update();
    }

    private boolean isCameraReady() {
        if (sSwitching) return false;
        try {
            CameraManager cameraManager = getSystemService(CameraManager.class);
            return Arrays.asList(cameraManager.getCameraIdList()).contains(MAIN_CAMERA_ID);
        } catch (CameraAccessException e) {
            return false;
        }
    }

    private void update() {
        Tile tile = getQsTile();
        if (tile == null) return;
        if (isCameraReady()) {
            boolean on = SystemProperties.getBoolean(PROP, false);
            tile.setState(on ? Tile.STATE_ACTIVE : Tile.STATE_INACTIVE);
            tile.setSubtitle(getString(on ? R.string.tile_on : R.string.tile_off));
        } else {
            tile.setState(Tile.STATE_UNAVAILABLE);
            tile.setSubtitle(getString(R.string.tile_switching));
        }
        tile.updateTile();
    }
}
