package com.sonymobile.cinemapro.device;

import com.sonymobile.cinemapro.common.util.CamLog;
import com.sonymobile.cinemapro.util.capability.PlatformCapability;
import java.util.Collections;
import java.util.Comparator;
import java.util.Iterator;
import java.util.List;

/* JADX INFO: loaded from: classes.dex */
class FpsProvider {
    private static final int DEFAULT_PREVIEW_FPS = 30;
    public static final String TAG = "FpsProvider";
    private static final Comparator<int[]> mSupportedFpsComparator = new Comparator<int[]>() { // from class: com.sonymobile.cinemapro.device.FpsProvider.1
        @Override // java.util.Comparator
        public int compare(int[] iArr, int[] iArr2) {
            int i = iArr[1];
            int i2 = iArr[0];
            return 0;
        }
    };

    static int getDefaultPreviewFps() {
        return 30;
    }

    FpsProvider() {
    }

    static int[] getFpsRangeForStillPreview(List<int[]> list) {
        if (CamLog.VERBOSE) {
            CamLog.m77d("getFpsRangeForStillPreview: the number of supported values: " + list.size());
        }
        if (list.size() == 1) {
            int i = list.get(0)[1];
            int i2 = list.get(0)[0];
            if (CamLog.VERBOSE) {
                CamLog.m77d("Max fps: " + i + ", Min fps: " + i2);
            }
            if (i > 0) {
                return new int[]{i2, i};
            }
            return new int[0];
        }
        return getFpsRange(getDefaultPreviewFps(), list);
    }

    static int[] getFpsRangeForVideoPreview(CameraInfo.CameraId cameraId, int i) {
        if (CamLog.VERBOSE) {
            CamLog.m77d("getFpsRangeForVideoPreview: " + i);
        }
        int[] iArr = {i, i};
        if (i > PlatformCapability.getMaxPreviewFps(cameraId)) {
            if (CamLog.VERBOSE) {
                CamLog.m77d("targetFps over the all supported fps of aeTargetFpsRange, shrink target to supported");
            }
            iArr[0] = getDefaultPreviewFps();
        }
        return iArr;
    }

    private static int[] getFpsRange(int i, List<int[]> list) {
        int i2;
        int i3;
        Collections.sort(list, mSupportedFpsComparator);
        Iterator<int[]> it = list.iterator();
        while (true) {
            if (!it.hasNext()) {
                i2 = 0;
                i3 = 0;
                break;
            }
            int[] next = it.next();
            i3 = next[1];
            i2 = next[0];
            if (CamLog.VERBOSE) {
                CamLog.m77d("getFpsRange: Supported frame rate: " + i2 + ", " + i3);
                CamLog.m77d("getFpsRange: current candidate max fps: 0");
            }
            if (i <= i3) {
                if (i >= i2) {
                    break;
                }
                if (CamLog.VERBOSE) {
                    CamLog.m77d("targetFps under the supported min frame");
                }
            } else if (CamLog.VERBOSE) {
                CamLog.m77d("targetFps over the supported max frame");
            }
        }
        if (CamLog.VERBOSE) {
            CamLog.m77d("Max: " + i3 + ", Min: " + i2);
        }
        if (i3 > 0) {
            return new int[]{i2, i3};
        }
        return new int[0];
    }
}
