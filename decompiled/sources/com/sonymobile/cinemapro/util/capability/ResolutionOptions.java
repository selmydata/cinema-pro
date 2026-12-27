package com.sonymobile.cinemapro.util.capability;

import android.content.Context;
import com.sonymobile.cinemapro.C1007R;

/* JADX INFO: loaded from: classes.dex */
public class ResolutionOptions {
    public static final String TAG = "ResolutionOptions";
    private final String mDefaultVideoSize;
    private final String[] mVideoSizeOptions;

    public ResolutionOptions() {
        this.mVideoSizeOptions = new String[0];
        this.mDefaultVideoSize = "";
    }

    public ResolutionOptions(Context context, String str) {
        int i;
        int i2;
        str.hashCode();
        switch (str) {
            case "SUN13BS1":
            case "SEM12BS1":
            case "SEM12BS2":
            case "SEM12BW0":
                i = C1007R.array.ux_recommended_video_size_array_milvus;
                i2 = C1007R.string.ux_recommended_default_video_size_milvus;
                break;
            case "LGI12BC0":
            case "LGI12BS0":
            case "SIP12BG0":
            case "SEM12BC0":
            case "SEM12BC1":
            case "SEM12BC2":
            case "SEM12BC4":
            case "SEM12BC5":
            case "SEM12BC6":
            case "SEM12BC7":
            case "SEM12BC8":
            case "SEM12BC9":
            case "SEM12BS5":
            case "SEM12BS6":
            case "SEM12BS7":
            case "SEM12BS8":
            case "SEM12BS9":
            case "SEM20BS0":
            case "SEM20BS1":
            case "SEM52BC0":
                i = C1007R.array.ux_recommended_video_size_array_eiger;
                i2 = C1007R.string.ux_recommended_default_video_size_eiger;
                break;
            case "SEM12BC3":
            case "SEM12BS4":
            case "SEM12BW1":
                i = C1007R.array.ux_recommended_video_size_array_vulture;
                i2 = C1007R.string.ux_recommended_default_video_size_vulture;
                break;
            default:
                i = C1007R.array.ux_recommended_video_size_array_default;
                i2 = C1007R.string.ux_recommended_default_video_size_default;
                break;
        }
        this.mVideoSizeOptions = context.getResources().getStringArray(i);
        this.mDefaultVideoSize = context.getResources().getString(i2);
    }

    public String[] getVideoSizeOptions() {
        return (String[]) this.mVideoSizeOptions.clone();
    }

    public String getDefaultVideoSize() {
        return this.mDefaultVideoSize;
    }
}
