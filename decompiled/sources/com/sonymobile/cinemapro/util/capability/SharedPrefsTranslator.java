package com.sonymobile.cinemapro.util.capability;

import android.graphics.Rect;
import android.util.Range;
import com.sonymobile.cinemapro.common.util.CamLog;
import java.util.ArrayList;
import java.util.Iterator;
import java.util.List;

/* JADX INFO: loaded from: classes.dex */
class SharedPrefsTranslator {
    public static final String CONNECTOR_AT = "@";
    public static final String CONNECTOR_CROSS = "x";
    public static final String CONNECTOR_SLASH = "/";
    public static final String DELIMITER = ";";
    public static final String TAG = "SharedPrefsTranslator";

    SharedPrefsTranslator() {
    }

    public static final String fromRect(Rect rect) {
        if (rect == null) {
            return "";
        }
        StringBuilder sb = new StringBuilder();
        sb.append(rect.width()).append(CONNECTOR_CROSS).append(rect.height());
        return sb.toString();
    }

    public static final String fromStringList(List<String> list) {
        if (list != null && !list.isEmpty()) {
            StringBuilder sb = new StringBuilder();
            sb.append(list.size());
            Iterator<String> it = list.iterator();
            while (it.hasNext()) {
                sb.append(DELIMITER).append(it.next());
            }
            return sb.toString();
        }
        return "";
    }

    public static final String fromRectList(List<Rect> list) {
        if (list != null && !list.isEmpty()) {
            StringBuilder sb = new StringBuilder();
            sb.append(list.size());
            for (Rect rect : list) {
                sb.append(DELIMITER);
                sb.append(rect.width()).append(CONNECTOR_CROSS).append(rect.height());
            }
            return sb.toString();
        }
        return "";
    }

    public static final String fromVideoConfigurationList(List<VideoConfiguration> list) {
        if (list != null && !list.isEmpty()) {
            StringBuilder sb = new StringBuilder();
            sb.append(list.size());
            for (VideoConfiguration videoConfiguration : list) {
                sb.append(DELIMITER);
                sb.append(videoConfiguration.mWidth).append(CONNECTOR_CROSS).append(videoConfiguration.mHeight);
                if (videoConfiguration.mFrameNum != 0) {
                    sb.append("@").append(videoConfiguration.mFrameNum);
                }
                sb.append(CONNECTOR_SLASH).append(videoConfiguration.mFps);
            }
            return sb.toString();
        }
        return "";
    }

    public static final String fromVideoConfigurationMapList(List<VideoConfigurationMap> list) {
        String string;
        if (list != null && !list.isEmpty()) {
            StringBuilder sb = new StringBuilder();
            sb.append(list.size());
            for (VideoConfigurationMap videoConfigurationMap : list) {
                sb.append(DELIMITER);
                sb.append(videoConfigurationMap.width);
                sb.append(CONNECTOR_SLASH).append(videoConfigurationMap.height);
                sb.append(CONNECTOR_SLASH).append(videoConfigurationMap.fpsMin);
                sb.append(CONNECTOR_SLASH).append(videoConfigurationMap.fpsMax);
                sb.append(CONNECTOR_SLASH).append(videoConfigurationMap.functions);
            }
            string = sb.toString();
        } else {
            string = "";
        }
        if (CamLog.DEBUG) {
            CamLog.m77d("fromVideoConfigurationMapList value:" + string);
        }
        return string;
    }

    public static final String fromFloatList(List<Float> list) {
        if (list != null && !list.isEmpty()) {
            StringBuilder sb = new StringBuilder();
            sb.append(list.size());
            for (Float f : list) {
                sb.append(DELIMITER);
                sb.append(f);
            }
            return sb.toString();
        }
        return "";
    }

    public static final String fromIntegerRange(Range<Integer> range) {
        if (range == null) {
            return "";
        }
        StringBuilder sb = new StringBuilder();
        String strValueOf = String.valueOf(range.getLower());
        sb.append(strValueOf).append(CONNECTOR_CROSS).append(String.valueOf(range.getUpper()));
        return sb.toString();
    }

    public static final String fromFloatRange(Range<Float> range) {
        if (range == null) {
            return "";
        }
        StringBuilder sb = new StringBuilder();
        String strValueOf = String.valueOf(range.getLower());
        sb.append(strValueOf).append(CONNECTOR_CROSS).append(String.valueOf(range.getUpper()));
        return sb.toString();
    }

    public static final String fromIntArrayList(List<int[]> list) {
        if (list != null && !list.isEmpty()) {
            StringBuilder sb = new StringBuilder();
            sb.append(list.size());
            for (int[] iArr : list) {
                if (iArr.length == 2) {
                    sb.append(DELIMITER);
                    String strValueOf = String.valueOf(iArr[0]);
                    sb.append(strValueOf).append(CONNECTOR_CROSS).append(String.valueOf(iArr[1]));
                }
            }
            return sb.toString();
        }
        return "";
    }

    public static final Rect getRect(String str) {
        Rect rect = new Rect();
        if (str != null) {
            String[] strArrSplit = str.split(CONNECTOR_CROSS);
            if (strArrSplit.length == 2) {
                try {
                    rect.right = Integer.parseInt(strArrSplit[0]);
                    rect.bottom = Integer.parseInt(strArrSplit[1]);
                } catch (NumberFormatException e) {
                    if (CamLog.VERBOSE) {
                        CamLog.m84w("getRect failed: " + str, e);
                    }
                    rect.setEmpty();
                }
            }
        }
        return rect;
    }

    public static final List<String> getStringList(String str) {
        ArrayList arrayList = new ArrayList();
        if (str != null && !str.isEmpty()) {
            String[] strArrSplit = str.split(DELIMITER);
            try {
                if (Integer.parseInt(strArrSplit[0]) > 0) {
                    for (String str2 : strArrSplit) {
                        arrayList.add(str2);
                    }
                }
            } catch (NumberFormatException e) {
                if (CamLog.VERBOSE) {
                    CamLog.m84w("getStringList failed: " + str, e);
                }
                arrayList.clear();
            }
        }
        return arrayList;
    }

    public static final List<Rect> getRectList(String str) {
        ArrayList arrayList = new ArrayList();
        if (str != null && !str.isEmpty()) {
            String[] strArrSplit = str.split(DELIMITER);
            try {
                if (Integer.parseInt(strArrSplit[0]) > 0) {
                    for (String str2 : strArrSplit) {
                        arrayList.add(getRect(str2));
                    }
                }
            } catch (NumberFormatException e) {
                if (CamLog.VERBOSE) {
                    CamLog.m84w("getRectList failed: " + str, e);
                }
                arrayList.clear();
            }
        }
        return arrayList;
    }

    public static final List<VideoConfiguration> getVideoConfigurationList(String str) {
        ArrayList arrayList = new ArrayList();
        if (str == null || str.isEmpty()) {
            return arrayList;
        }
        String[] strArrSplit = str.split(DELIMITER, 2);
        return strArrSplit.length == 2 ? VideoConfiguration.parse(strArrSplit[1], DELIMITER) : arrayList;
    }

    public static final List<VideoConfigurationMap> getVideoConfigurationMapList(String str) {
        return VideoConfigurationMap.parse(str, DELIMITER);
    }

    public static final List<Float> getFloatList(String str) {
        ArrayList arrayList = new ArrayList();
        if (str != null && !str.isEmpty()) {
            String[] strArrSplit = str.split(DELIMITER);
            if (strArrSplit.length >= 2) {
                for (int i = 1; i < strArrSplit.length; i++) {
                    arrayList.add(Float.valueOf(Float.parseFloat(strArrSplit[i])));
                }
            }
        }
        return arrayList;
    }

    public static final List<HighSpeedVideoConfiguration> getHighSpeedVideoConfigurationList(String str) {
        return HighSpeedVideoConfiguration.parse(str, DELIMITER);
    }

    public static final String fromHighSpeedVideoConfigurationList(List<HighSpeedVideoConfiguration> list) {
        if (list != null && !list.isEmpty()) {
            StringBuilder sb = new StringBuilder();
            sb.append(list.size());
            for (HighSpeedVideoConfiguration highSpeedVideoConfiguration : list) {
                sb.append(DELIMITER);
                sb.append(highSpeedVideoConfiguration.width);
                sb.append(CONNECTOR_SLASH).append(highSpeedVideoConfiguration.height);
                sb.append(CONNECTOR_SLASH).append(highSpeedVideoConfiguration.fpsMin);
                sb.append(CONNECTOR_SLASH).append(highSpeedVideoConfiguration.fpsMax);
            }
            return sb.toString();
        }
        return "";
    }

    public static final int[] getIntArray(String str) {
        int[] iArr = new int[2];
        if (str == null) {
            return iArr;
        }
        String[] strArrSplit = str.split(CONNECTOR_CROSS);
        if (strArrSplit.length != 2) {
            return iArr;
        }
        try {
            iArr[0] = Integer.parseInt(strArrSplit[0]);
            iArr[1] = Integer.parseInt(strArrSplit[1]);
            return iArr;
        } catch (NumberFormatException e) {
            if (CamLog.VERBOSE) {
                CamLog.m84w("getIntArray failed: " + str, e);
            }
            return new int[0];
        }
    }

    public static final List<int[]> getIntArrayList(String str) {
        ArrayList arrayList = new ArrayList();
        if (str != null && !str.isEmpty()) {
            String[] strArrSplit = str.split(DELIMITER);
            try {
                if (Integer.parseInt(strArrSplit[0]) > 0) {
                    for (String str2 : strArrSplit) {
                        arrayList.add(getIntArray(str2));
                    }
                }
            } catch (NumberFormatException e) {
                if (CamLog.VERBOSE) {
                    CamLog.m84w("getIntArrayList failed: " + str, e);
                }
                arrayList.clear();
            }
        }
        return arrayList;
    }

    public static final Range<Integer> getIntegerRange(String str) {
        Range<Integer> range = new Range<>(0, 0);
        if (str == null) {
            return range;
        }
        String[] strArrSplit = str.split(CONNECTOR_CROSS);
        if (strArrSplit.length != 2) {
            return range;
        }
        try {
            return new Range<>(Integer.valueOf(Integer.parseInt(strArrSplit[0])), Integer.valueOf(Integer.parseInt(strArrSplit[1])));
        } catch (NumberFormatException e) {
            if (CamLog.VERBOSE) {
                CamLog.m84w("getIntArray failed: " + str, e);
            }
            return new Range<>(0, 0);
        }
    }

    public static final Range<Float> getFloatRange(String str) {
        Float fValueOf = Float.valueOf(0.0f);
        Range<Float> range = new Range<>(fValueOf, fValueOf);
        if (str == null) {
            return range;
        }
        String[] strArrSplit = str.split(CONNECTOR_CROSS);
        if (strArrSplit.length != 2) {
            return range;
        }
        try {
            return new Range<>(Float.valueOf(Float.parseFloat(strArrSplit[0])), Float.valueOf(Float.parseFloat(strArrSplit[1])));
        } catch (NumberFormatException e) {
            if (CamLog.VERBOSE) {
                CamLog.m84w("getFloat failed: " + str, e);
            }
            return new Range<>(fValueOf, fValueOf);
        }
    }

    public static final List<MinimumDurationConfiguration> getMinimumDurationConfigurationList(String str) {
        return MinimumDurationConfiguration.parse(str, DELIMITER);
    }

    public static final String fromMinimumDurationConfigurationList(List<MinimumDurationConfiguration> list) {
        if (list != null && !list.isEmpty()) {
            StringBuilder sb = new StringBuilder();
            sb.append(list.size());
            for (MinimumDurationConfiguration minimumDurationConfiguration : list) {
                sb.append(DELIMITER);
                sb.append(minimumDurationConfiguration.width);
                sb.append(CONNECTOR_SLASH).append(minimumDurationConfiguration.height);
                sb.append(CONNECTOR_SLASH).append(minimumDurationConfiguration.minDuration);
            }
            return sb.toString();
        }
        return "";
    }
}
