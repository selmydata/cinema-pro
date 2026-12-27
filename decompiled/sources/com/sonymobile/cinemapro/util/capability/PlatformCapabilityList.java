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
        CameraManager cameraManager = (CameraManager) context.getSystemService(CameraManager.class);
        String[] strArr = new String[0];
        if (cameraManager == null) {
            CamLog.m79e("Application failed to get CameraManager.");
            return ProductsSensorMap.PRODUCT_NAME_UNKNOWN;
        }
        try {
            String[] cameraIdList = cameraManager.getCameraIdList();
            ArrayList arrayList = new ArrayList();
            try {
                for (String str : cameraIdList) {
                    CameraStaticParameters cameraStaticParameters = new CameraStaticParameters(cameraManager.getCameraCharacteristics(str));
                    if (cameraStaticParameters.getLensFacing() != 2) {
                        String sensorName = cameraStaticParameters.getSensorName();
                        CamLog.m77d("sensorInfoList: sensorName " + sensorName);
                        CamLog.m77d("sensorInfoList: id " + str);
                        arrayList.add(new Pair(sensorName, str));
                    }
                }
                for (Map.Entry<String, Map<CameraInfo.CameraId, CameraInfo>> entry : ProductsSensorMap.getAll().entrySet()) {
                    if (!entry.getKey().equals(ProductsSensorMap.PRODUCT_NAME_UNKNOWN)) {
                        for (Map.Entry<CameraInfo.CameraId, CameraInfo> entry2 : entry.getValue().entrySet()) {
                            if (!arrayList.contains(new Pair(entry2.getValue().getSensorName(), entry2.getValue().getDeviceId()))) {
                            }
                        }
                        return entry.getKey();
                    }
                }
                return ProductsSensorMap.PRODUCT_NAME_UNKNOWN;
            } catch (CameraAccessException e) {
                CamLog.m78e("Fail to get characteristics for the specific camera id.", e);
                return ProductsSensorMap.PRODUCT_NAME_UNKNOWN;
            }
        } catch (CameraAccessException e2) {
            CamLog.m78e("Application failed to get Camera IDs from Manager.", e2);
            return ProductsSensorMap.PRODUCT_NAME_UNKNOWN;
        }
    }

    private boolean isExternalCameraSupported(Context context) {
        PackageManager packageManager = context.getPackageManager();
        if (packageManager != null) {
            return packageManager.hasSystemFeature("android.hardware.camera.external");
        }
        return false;
    }

    private boolean isWindNoiseReduceSupported() {
        String parameters = ((AudioManager) CinemaProApplication.getContext().getSystemService("audio")).getParameters(WIND_NR_SUPPORT_KEY);
        if (parameters == null) {
            return false;
        }
        String[] strArrSplit = parameters.split("=");
        return strArrSplit.length == 2 && strArrSplit[1].equals("1");
    }

    private boolean isRearMicSupported() {
        String parameters;
        AudioManager audioManager = (AudioManager) CinemaProApplication.getContext().getSystemService("audio");
        String parameters2 = audioManager.getParameters(THIRD_MIC_CAPABILITY_VER_KEY);
        if (parameters2 == null) {
            return false;
        }
        String[] strArrSplit = parameters2.split("=");
        if (strArrSplit.length != 2) {
            return false;
        }
        if ("1".equals(strArrSplit[1])) {
            for (AudioDeviceInfo audioDeviceInfo : audioManager.getDevices(1)) {
                if (audioDeviceInfo.getType() == 15 && REAR_MIC_ADDRESS.equals(audioDeviceInfo.getAddress())) {
                    return true;
                }
            }
            return false;
        }
        if (!"2".equals(strArrSplit[1]) || (parameters = audioManager.getParameters(THIRD_MIC_ATTACHED)) == null) {
            return false;
        }
        String[] strArrSplit2 = parameters.split("=");
        if (strArrSplit2.length != 2) {
            return false;
        }
        return strArrSplit2[1].equals("1");
    }
}
