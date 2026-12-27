package com.sonymobile.cinemapro.util.capability;

import java.util.ArrayList;
import java.util.List;

/* JADX INFO: loaded from: classes.dex */
public class VideoConfigurationMap {
    private static final String DELIMITER_SLASH = "/";
    public static final int INTELLIGENT_ACTIVE_MASK = 2;
    public static final int MF_HDR_MASK = 8;
    public static final int STEADY_SHOT_MASK = 1;
    public static final String TAG = "VideoConfigurationMap";
    public static final int VIDEO_HDR_MASK = 4;
    public final int fpsMax;
    public final int fpsMin;
    public final int functions;
    public final int height;
    public final int width;

    public VideoConfigurationMap(int i, int i2, int i3, int i4, int i5) {
        this.width = i;
        this.height = i2;
        this.fpsMin = i3;
        this.fpsMax = i4;
        this.functions = i5;
    }

    public static List<VideoConfigurationMap> parse(String str, String str2) {
        if (str == null || str2 == null) {
            return null;
        }
        ArrayList arrayList = new ArrayList();
        for (String str3 : str.split(str2)) {
            String[] strArrSplit = str3.split("/", 5);
            if (strArrSplit.length == 5) {
                arrayList.add(new VideoConfigurationMap(Integer.parseInt(strArrSplit[0]), Integer.parseInt(strArrSplit[1]), Integer.parseInt(strArrSplit[2]), Integer.parseInt(strArrSplit[3]), Integer.parseInt(strArrSplit[4])));
            }
        }
        return arrayList;
    }

    public String toString() {
        return String.format("(%s,%s,%s,%s,%s)", Integer.valueOf(this.width), Integer.valueOf(this.height), Integer.valueOf(this.fpsMin), Integer.valueOf(this.fpsMax), Integer.valueOf(this.functions));
    }
}
