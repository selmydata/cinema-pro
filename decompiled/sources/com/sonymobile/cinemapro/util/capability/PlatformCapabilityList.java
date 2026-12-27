package com.sonymobile.cinemapro.util.capability;

import android.content.Context;
import android.content.SharedPreferences;
import android.content.pm.PackageManager;
import android.hardware.camera2.CameraAccessException;
import android.hardware.camera2.CameraManager;
import android.media.AudioDeviceInfo;
import android.media.AudioManager;
import android.util.Pair;
import com.sonymobile.cinemapro.CinemaProApplication;
import com.sonymobile.cinemapro.common.util.CamLog;
import com.sonymobile.cinemapro.device.CameraInfo;
import java.util.ArrayList;
import java.util.List;
import java.util.Map;

/* JADX INFO: loaded from: classes.dex */
public class PlatformCapabilityList {
    private static final String KEY_EXTERNAL_CAMERA = "external_camera";
    private static final String KEY_PRODUCT_NAME = "product_name";
    private static final String KEY_REAR_MIC = "rear_mic";
    private static final String KEY_WIND_NOISE_REDUCTION = "wind_noise_reduction";
    private static final String REAR_MIC_ADDRESS = "back";
    private static final String THIRD_MIC_ATTACHED = "3rd_mic_attached";
    private static final String THIRD_MIC_CAPABILITY_VER_1 = "1";
    private static final String THIRD_MIC_CAPABILITY_VER_2 = "2";
    private static final String THIRD_MIC_CAPABILITY_VER_KEY = "3rd_mic_capable_pf";
    private static final String WIND_NR_SUPPORT_KEY = "wind_nr_supported";
    public final CapabilityItem<Boolean> EXTERNAL_CAMERA;
    public final CapabilityItem<String> PRODUCT_NAME;
    public final CapabilityItem<Boolean> REAR_MIC;
    public final CapabilityItem<Boolean> WIND_NOISE_REDUCTION;
    private final List<CapabilityItem<?>> mValues;

    public PlatformCapabilityList(Context context, SharedPreferences sharedPreferences) {
        if (CamLog.VERBOSE) {
            CamLog.m77d("loadPlatformCapabilityFromSharedPreferences");
        }
        this.PRODUCT_NAME = new StringCapabilityItem(KEY_PRODUCT_NAME, sharedPreferences);
        this.EXTERNAL_CAMERA = new BooleanCapabilityItem(KEY_EXTERNAL_CAMERA, sharedPreferences);
        this.WIND_NOISE_REDUCTION = new BooleanCapabilityItem(KEY_WIND_NOISE_REDUCTION, sharedPreferences);
        this.REAR_MIC = new BooleanCapabilityItem(KEY_REAR_MIC, sharedPreferences);
        this.mValues = createList();
    }

    public PlatformCapabilityList(Context context) {
        if (CamLog.VERBOSE) {
            CamLog.m77d("loadPlatformCapabilityFromDevice");
        }
        this.PRODUCT_NAME = new StringCapabilityItem(KEY_PRODUCT_NAME, getProductName(context));
        this.EXTERNAL_CAMERA = new BooleanCapabilityItem(KEY_EXTERNAL_CAMERA, Boolean.valueOf(isExternalCameraSupported(context)));
        this.WIND_NOISE_REDUCTION = new BooleanCapabilityItem(KEY_WIND_NOISE_REDUCTION, Boolean.valueOf(isWindNoiseReduceSupported()));
        this.REAR_MIC = new BooleanCapabilityItem(KEY_REAR_MIC, Boolean.valueOf(isRearMicSupported()));
        this.mValues = createList();
    }

    private List<CapabilityItem<?>> createList() {
        ArrayList arrayList = new ArrayList();
        arrayList.add(this.PRODUCT_NAME);
        arrayList.add(this.EXTERNAL_CAMERA);
        arrayList.add(this.WIND_NOISE_REDUCTION);
        arrayList.add(this.REAR_MIC);
        return arrayList;
    }

    public List<CapabilityItem<?>> values() {
        return this.mValues;
    }

    private String getProductName(Context context) {
        return "Generic Camera2";
    }

    private boolean isExternalCameraSupported(Context context) {
        PackageManager packageManager = context.getPackageManager();
        if (packageManager != null) {
            return packageManager.hasSystemFeature("android.hardware.camera.external");
        }
        return false;
    }

    private boolean isWindNoiseReduceSupported() {
        return false;
    }

    private boolean isRearMicSupported() {
        return false;
    }
}
