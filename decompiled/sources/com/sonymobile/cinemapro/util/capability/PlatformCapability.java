package com.sonymobile.cinemapro.util.capability;

import android.content.Context;
import android.content.SharedPreferences;
import android.graphics.Rect;
import android.hardware.camera2.CameraAccessException;
import android.hardware.camera2.CameraManager;
import android.os.Build;
import android.util.Range;
import com.sonyericsson.cameracommon.constants.CommonConstants;
import com.sonymobile.cinemapro.CinemaProApplication;
import com.sonymobile.cinemapro.common.util.CamLog;
import com.sonymobile.cinemapro.common.util.PerfLog;
import com.sonymobile.cinemapro.common.util.ThreadUtil;
import com.sonymobile.cinemapro.configuration.parameters.Iso;
import com.sonymobile.cinemapro.configuration.parameters.MfHdrMode;
import com.sonymobile.cinemapro.configuration.parameters.VideoHdr;
import com.sonymobile.cinemapro.configuration.parameters.VideoSize;
import com.sonymobile.cinemapro.device.CameraInfo;
import com.sonymobile.cinemapro.device.CameraParameters;
import com.sonymobile.cinemapro.setting.SharedPreferencesAccessor;
import com.sonymobile.cinemapro.util.FpsUtil;
import java.util.ArrayList;
import java.util.Collections;
import java.util.HashMap;
import java.util.Iterator;
import java.util.List;
import java.util.Map;
import java.util.concurrent.Callable;
import java.util.concurrent.ConcurrentHashMap;
import java.util.concurrent.CountDownLatch;
import java.util.concurrent.ExecutionException;
import java.util.concurrent.Future;
import java.util.concurrent.ScheduledExecutorService;
import java.util.concurrent.TimeUnit;
import java.util.concurrent.TimeoutException;

/* JADX INFO: loaded from: classes.dex */
public class PlatformCapability {
    static final String CAMERA_ID_MAIN_BACK = "0";
    static final String CAMERA_ID_MAIN_FRONT = "1";
    private static int CAPABILITY_VERSION = 1;
    private static final String FILE_NAME = "com.sonymobile.cinemapro.supported_values.";
    private static final String KEY_VERSION = "capability-version";
    private static final String NAGARA = "taro";
    private static final String PLATFORM_NAME = "platform";
    private static final long PREPARING_START_DELAY = 2000;
    private static final long PREPARING_TIMEOUT = 1000;
    private static final String SAGAMI = "lahaina";
    public static final String TAG = "PlatformCapability";
    private static final String YODO = "kalama";
    private static boolean mHasDeviceError;
    private static Map<CameraInfo.CameraId, CameraCapabilityList> sCameraCapabilityListMap;
    private static CameraManager sCameraManager;
    private static PlatformCapabilityList sPlatformCapabilityList;
    private static Future<Map<HolderType, ParameterHolder>> sPreparingTaskFuture;
    private static final Map<CameraInfo.CameraId, String> sAvailableCameraIdsMap = new ConcurrentHashMap();
    private static Map<HolderType, ParameterHolder> sParameterHolderMap = new HashMap();
    private static ScheduledExecutorService sPrepareTaskExecutor = null;
    private static CountDownLatch sPrepareLatch = null;
    private static PrepareState sPrepareState = PrepareState.IDLE;
    private static Object sPrepareStateLock = new Object();

    private enum HolderType {
        MEDIA_CODEC
    }

    public interface OnPlatformCapabilityPreparedCallback {
        void onPrepared();
    }

    enum PrepareState {
        IDLE,
        RUNNING,
        TIMED_OUT
    }

    public static String getFileNameForCameraCapability(CameraInfo.CameraId cameraId) {
        return FILE_NAME + cameraId.getCameraDeviceId();
    }

    public static String getFileNameForPlatformCapability() {
        return "com.sonymobile.cinemapro.supported_values.platform";
    }

    private static class PrepareParametersTask implements Callable<Map<HolderType, ParameterHolder>> {
        private PrepareParametersTask() {
        }

        @Override // java.util.concurrent.Callable
        public Map<HolderType, ParameterHolder> call() throws Exception {
            if (CamLog.DEBUG) {
                CamLog.m77d("PrepareParametersTask: E");
            }
            HashMap map = new HashMap();
            map.put(HolderType.MEDIA_CODEC, new MediaCodecParametersHolder());
            Iterator it = map.values().iterator();
            while (it.hasNext()) {
                ((ParameterHolder) it.next()).prepare();
            }
            if (CamLog.DEBUG) {
                CamLog.m77d("PrepareParametersTask: X");
            }
            return map;
        }
    }

    public static void prepareAsync(OnPlatformCapabilityPreparedCallback onPlatformCapabilityPreparedCallback) {
        boolean zHasDeviceError = hasDeviceError();
        setDeviceError(false);
        synchronized (sPrepareStateLock) {
            if (CamLog.DEBUG) {
                CamLog.m77d("Invoked state:" + sPrepareState);
            }
            if (zHasDeviceError) {
                sPrepareState = PrepareState.IDLE;
                if (sPlatformCapabilityList != null) {
                    sPlatformCapabilityList = null;
                }
                Map<CameraInfo.CameraId, CameraCapabilityList> map = sCameraCapabilityListMap;
                if (map != null) {
                    map.clear();
                    sCameraCapabilityListMap = null;
                }
            }
            if (C11681.f289x9cf9d79[sPrepareState.ordinal()] != 1) {
                ScheduledExecutorService scheduledExecutorService = sPrepareTaskExecutor;
                if (scheduledExecutorService != null && !scheduledExecutorService.isShutdown()) {
                    sPrepareTaskExecutor.shutdown();
                }
                sPrepareTaskExecutor = ThreadUtil.buildScheduledExecutor(TAG, 10);
                sPrepareState = PrepareState.RUNNING;
                sPrepareLatch = new CountDownLatch(1);
                sPrepareTaskExecutor.execute(new PrepareTask(sPrepareLatch, onPlatformCapabilityPreparedCallback));
            }
        }
    }

    /* JADX INFO: renamed from: com.sonymobile.cinemapro.util.capability.PlatformCapability$1 */
    static /* synthetic */ class C11681 {

        /* JADX INFO: renamed from: $SwitchMap$com$sonymobile$cinemapro$util$capability$PlatformCapability$PrepareState */
        static final /* synthetic */ int[] f289x9cf9d79;

        static {
            int[] iArr = new int[PrepareState.values().length];
            f289x9cf9d79 = iArr;
            try {
                iArr[PrepareState.RUNNING.ordinal()] = 1;
            } catch (NoSuchFieldError unused) {
            }
            try {
                f289x9cf9d79[PrepareState.TIMED_OUT.ordinal()] = 2;
            } catch (NoSuchFieldError unused2) {
            }
            try {
                f289x9cf9d79[PrepareState.IDLE.ordinal()] = 3;
            } catch (NoSuchFieldError unused3) {
            }
        }
    }

    private static class PrepareTask implements Runnable {
        private OnPlatformCapabilityPreparedCallback mCallback;
        private final CountDownLatch mLatch;

        private PrepareTask(CountDownLatch countDownLatch, OnPlatformCapabilityPreparedCallback onPlatformCapabilityPreparedCallback) {
            this.mLatch = countDownLatch;
            this.mCallback = onPlatformCapabilityPreparedCallback;
        }

        @Override // java.lang.Runnable
        public void run() {
            PlatformCapability.prepareInternal(this.mLatch, this.mCallback);
        }
    }

    public static boolean awaitPrepare() {
        return awaitPrepare(0L, TimeUnit.MILLISECONDS);
    }

    public static boolean awaitPrepare(long j, TimeUnit timeUnit) {
        synchronized (sPrepareStateLock) {
            if (CamLog.DEBUG) {
                CamLog.m77d("Invoked state:" + sPrepareState);
            }
            int i = C11681.f289x9cf9d79[sPrepareState.ordinal()];
            if (i == 2 || i == 3) {
                return true;
            }
            CountDownLatch countDownLatch = sPrepareLatch;
            if (countDownLatch == null) {
                CamLog.m79e("Latch object for preparation of platform capability doesn't exist.");
                return true;
            }
            try {
                if (j > 0) {
                    if (!countDownLatch.await(j, timeUnit)) {
                        CamLog.m79e("Preparation of platform capability is timed-out.");
                    }
                } else {
                    countDownLatch.await();
                }
            } catch (InterruptedException unused) {
                CamLog.m79e("Preparation of platform capability is interrupted.");
            }
            synchronized (sPrepareStateLock) {
                if (C11681.f289x9cf9d79[sPrepareState.ordinal()] == 3) {
                    return true;
                }
                if (CamLog.DEBUG) {
                    CamLog.m77d("Fail state:" + sPrepareState);
                }
                if (countDownLatch == sPrepareLatch) {
                    sPrepareState = PrepareState.TIMED_OUT;
                }
                return false;
            }
        }
    }

    /* JADX INFO: Access modifiers changed from: private */
    public static void prepareInternal(CountDownLatch countDownLatch, OnPlatformCapabilityPreparedCallback onPlatformCapabilityPreparedCallback) {
        boolean z;
        PerfLog.PLATFORM_CAPABILITY_PREPARE.begin();
        Context context = CinemaProApplication.getContext();
        CameraManager cameraManager = (CameraManager) context.getSystemService(CameraManager.class);
        HashMap map = new HashMap();
        try {
            PlatformCapabilityList platformCapabilityListLoadPlatformCapabilityFromPreferences = loadPlatformCapabilityFromPreferences(context);
            if (platformCapabilityListLoadPlatformCapabilityFromPreferences == null) {
                platformCapabilityListLoadPlatformCapabilityFromPreferences = loadPlatformCapabilityFromDevice(context);
                z = true;
            } else {
                z = false;
            }
            if (platformCapabilityListLoadPlatformCapabilityFromPreferences == null) {
                synchronized (sPrepareStateLock) {
                    int i = C11681.f289x9cf9d79[sPrepareState.ordinal()];
                    if (i != 1) {
                        if (i == 2 || i == 3) {
                            CamLog.m85w("Preparation of platform capability is finished with Illegal state. state:" + sPrepareState);
                        }
                    } else if (countDownLatch == sPrepareLatch) {
                        sPrepareState = PrepareState.IDLE;
                    }
                    countDownLatch.countDown();
                    onPlatformCapabilityPreparedCallback.onPrepared();
                    if (CamLog.DEBUG) {
                        CamLog.m77d("prepare: request preparing parameters");
                    }
                    sPreparingTaskFuture = sPrepareTaskExecutor.schedule(new PrepareParametersTask(), PREPARING_START_DELAY, TimeUnit.MILLISECONDS);
                }
                return;
            }
            String str = platformCapabilityListLoadPlatformCapabilityFromPreferences.PRODUCT_NAME.get();
            if (str == null) {
                CamLog.m79e("Product name can't be determined!");
                synchronized (sPrepareStateLock) {
                    int i2 = C11681.f289x9cf9d79[sPrepareState.ordinal()];
                    if (i2 != 1) {
                        if (i2 == 2 || i2 == 3) {
                            CamLog.m85w("Preparation of platform capability is finished with Illegal state. state:" + sPrepareState);
                        }
                    } else if (countDownLatch == sPrepareLatch) {
                        sPrepareState = PrepareState.IDLE;
                    }
                    countDownLatch.countDown();
                    onPlatformCapabilityPreparedCallback.onPrepared();
                    if (CamLog.DEBUG) {
                        CamLog.m77d("prepare: request preparing parameters");
                    }
                    sPreparingTaskFuture = sPrepareTaskExecutor.schedule(new PrepareParametersTask(), PREPARING_START_DELAY, TimeUnit.MILLISECONDS);
                }
                return;
            }
            if (ProductsSensorMap.PRODUCT_NAME_UNKNOWN.equals(str)) {
                CamLog.m79e("Product name: Unknown");
            }
            for (Map.Entry<CameraInfo.CameraId, CameraInfo> entry : ProductsSensorMap.get(str).entrySet()) {
                sAvailableCameraIdsMap.put(entry.getKey(), entry.getValue().getDeviceId());
            }
            Map<CameraInfo.CameraId, String> map2 = sAvailableCameraIdsMap;
            if (map2.isEmpty()) {
                CamLog.m79e("Camera list could not be retrieved from camera device.");
                synchronized (sPrepareStateLock) {
                    int i3 = C11681.f289x9cf9d79[sPrepareState.ordinal()];
                    if (i3 != 1) {
                        if (i3 == 2 || i3 == 3) {
                            CamLog.m85w("Preparation of platform capability is finished with Illegal state. state:" + sPrepareState);
                        }
                    } else if (countDownLatch == sPrepareLatch) {
                        sPrepareState = PrepareState.IDLE;
                    }
                    countDownLatch.countDown();
                    onPlatformCapabilityPreparedCallback.onPrepared();
                    if (CamLog.DEBUG) {
                        CamLog.m77d("prepare: request preparing parameters");
                    }
                    sPreparingTaskFuture = sPrepareTaskExecutor.schedule(new PrepareParametersTask(), PREPARING_START_DELAY, TimeUnit.MILLISECONDS);
                }
                return;
            }
            boolean z2 = false;
            for (CameraInfo.CameraId cameraId : map2.keySet()) {
                CameraCapabilityList cameraCapabilityListLoadCameraCapabilityFromPreferences = loadCameraCapabilityFromPreferences(context, cameraId);
                if (cameraCapabilityListLoadCameraCapabilityFromPreferences == null) {
                    cameraCapabilityListLoadCameraCapabilityFromPreferences = loadCameraCapabilityFromDevice(context, cameraManager, cameraId);
                    z2 = true;
                }
                if (cameraCapabilityListLoadCameraCapabilityFromPreferences == null) {
                    CamLog.m79e("Platform capability could not load cameraCapabilityList for camera:" + cameraId.name());
                    synchronized (sPrepareStateLock) {
                        int i4 = C11681.f289x9cf9d79[sPrepareState.ordinal()];
                        if (i4 != 1) {
                            if (i4 == 2 || i4 == 3) {
                                CamLog.m85w("Preparation of platform capability is finished with Illegal state. state:" + sPrepareState);
                            }
                        } else if (countDownLatch == sPrepareLatch) {
                            sPrepareState = PrepareState.IDLE;
                        }
                        countDownLatch.countDown();
                        onPlatformCapabilityPreparedCallback.onPrepared();
                        if (CamLog.DEBUG) {
                            CamLog.m77d("prepare: request preparing parameters");
                        }
                        sPreparingTaskFuture = sPrepareTaskExecutor.schedule(new PrepareParametersTask(), PREPARING_START_DELAY, TimeUnit.MILLISECONDS);
                    }
                    return;
                }
                map.put(cameraId, cameraCapabilityListLoadCameraCapabilityFromPreferences);
            }
            synchronized (sPrepareStateLock) {
                int i5 = C11681.f289x9cf9d79[sPrepareState.ordinal()];
                if (i5 != 1) {
                    if (i5 == 2 || i5 == 3) {
                        CamLog.m85w("Preparation of platform capability is finished with Illegal state. state:" + sPrepareState);
                    }
                } else if (countDownLatch == sPrepareLatch) {
                    sPrepareState = PrepareState.IDLE;
                    sCameraManager = cameraManager;
                    sCameraCapabilityListMap = map;
                    sPlatformCapabilityList = platformCapabilityListLoadPlatformCapabilityFromPreferences;
                    if (z2) {
                        for (CameraInfo.CameraId cameraId2 : map.keySet()) {
                            if (cameraId2 != CameraInfo.CameraId.EXTERNAL) {
                                store(context, getFileNameForCameraCapability(cameraId2), sCameraCapabilityListMap.get(cameraId2).values());
                            }
                        }
                    }
                    if (z && sPlatformCapabilityList != null) {
                        store(context, getFileNameForPlatformCapability(), sPlatformCapabilityList.values());
                    }
                }
                countDownLatch.countDown();
                onPlatformCapabilityPreparedCallback.onPrepared();
                if (CamLog.DEBUG) {
                    CamLog.m77d("prepare: request preparing parameters");
                }
                sPreparingTaskFuture = sPrepareTaskExecutor.schedule(new PrepareParametersTask(), PREPARING_START_DELAY, TimeUnit.MILLISECONDS);
            }
            PerfLog.PLATFORM_CAPABILITY_PREPARE.end();
        } catch (Throwable th) {
            synchronized (sPrepareStateLock) {
                int i6 = C11681.f289x9cf9d79[sPrepareState.ordinal()];
                if (i6 != 1) {
                    if (i6 == 2 || i6 == 3) {
                        CamLog.m85w("Preparation of platform capability is finished with Illegal state. state:" + sPrepareState);
                    }
                } else if (countDownLatch == sPrepareLatch) {
                    sPrepareState = PrepareState.IDLE;
                }
                countDownLatch.countDown();
                onPlatformCapabilityPreparedCallback.onPrepared();
                if (CamLog.DEBUG) {
                    CamLog.m77d("prepare: request preparing parameters");
                }
                sPreparingTaskFuture = sPrepareTaskExecutor.schedule(new PrepareParametersTask(), PREPARING_START_DELAY, TimeUnit.MILLISECONDS);
                throw th;
            }
        }
    }

    public static boolean isPrepared() {
        synchronized (sPrepareStateLock) {
            int i = C11681.f289x9cf9d79[sPrepareState.ordinal()];
            boolean z = false;
            if (i == 2) {
                return false;
            }
            if (i != 3) {
                return false;
            }
            if (sCameraCapabilityListMap != null && sPlatformCapabilityList != null) {
                z = true;
            }
            return z;
        }
    }

    public static Map<CameraInfo.CameraId, String> getAvailableCameraIdsMap() {
        return sAvailableCameraIdsMap;
    }

    public static CameraCapabilityList getCameraCapability(CameraInfo.CameraId cameraId) {
        return getList(cameraId);
    }

    public static String getSensorName(CameraInfo.CameraId cameraId) {
        return getList(cameraId).SENSOR_NAME.get();
    }

    private static CameraCapabilityList getList(CameraInfo.CameraId cameraId) {
        if (!isPrepared()) {
            throw new IllegalArgumentException("PlatformCapability is not prepared.");
        }
        if (cameraId == null) {
            throw new IllegalArgumentException("CameraId is null");
        }
        synchronized (sPrepareStateLock) {
            if (sCameraCapabilityListMap.containsKey(cameraId)) {
                return sCameraCapabilityListMap.get(cameraId);
            }
            throw new IllegalArgumentException("Capabilities are not cached for camera:" + cameraId.name());
        }
    }

    private static CameraCapabilityList loadCameraCapabilityFromPreferences(Context context, CameraInfo.CameraId cameraId) {
        CamLog.m77d("invoked cameraId:" + cameraId.name());
        SharedPreferences sharedPreferencesLoadPreferences = loadPreferences(context, getFileNameForCameraCapability(cameraId));
        if (sharedPreferencesLoadPreferences == null) {
            return null;
        }
        return new CameraCapabilityList(context, sharedPreferencesLoadPreferences);
    }

    private static PlatformCapabilityList loadPlatformCapabilityFromPreferences(Context context) {
        SharedPreferences sharedPreferencesLoadPreferences = loadPreferences(context, getFileNameForPlatformCapability());
        if (sharedPreferencesLoadPreferences == null) {
            return null;
        }
        return new PlatformCapabilityList(context, sharedPreferencesLoadPreferences);
    }

    private static SharedPreferences loadPreferences(Context context, String str) {
        SharedPreferences sharedPreferences = SharedPreferencesAccessor.getSharedPreferences(context, str, 0);
        if (sharedPreferences == null) {
            CamLog.m77d("shared-preferences is not valid: name = " + str);
            return null;
        }
        if (isSharedPreferencesValid(sharedPreferences)) {
            CamLog.m77d("loaded from shared-preferences: name = " + str);
            return sharedPreferences;
        }
        CamLog.m81i("shared-preferences is not valid: name = " + str);
        sharedPreferences.edit().clear().commit();
        return null;
    }

    private static CameraCapabilityList loadCameraCapabilityFromDevice(Context context, CameraManager cameraManager, CameraInfo.CameraId cameraId) {
        CamLog.m77d("invoked cameraId:" + cameraId.name());
        try {
            CameraCapabilityList cameraCapabilityList = new CameraCapabilityList(context, new CameraStaticParameters(cameraManager.getCameraCharacteristics(cameraId.getCameraDeviceId())));
            boolean zIsEmpty = cameraCapabilityList.FPS_RANGE.get().isEmpty();
            boolean zIsEmpty2 = cameraCapabilityList.PREVIEW_SIZE.get().isEmpty();
            if (!zIsEmpty && !zIsEmpty2) {
                CamLog.m77d("CameraCapabilities are loadded from device.");
                return cameraCapabilityList;
            }
            CamLog.m79e("Mandatory capabilities could not be retrieved. fps-range is empty:" + zIsEmpty + " preview-size is empty:" + zIsEmpty2);
            return null;
        } catch (CameraAccessException e) {
            CamLog.m78e("Fail to load capabilities from device.", e);
            return null;
        }
    }

    private static PlatformCapabilityList loadPlatformCapabilityFromDevice(Context context) {
        try {
            PlatformCapabilityList platformCapabilityList = new PlatformCapabilityList(context);
            CamLog.m77d("PlatformCapabilities are loaded from device.");
            return platformCapabilityList;
        } catch (Exception e) {
            CamLog.m78e("Fail to load PlatformCapabilities from device.", e);
            return null;
        }
    }

    private static boolean isSharedPreferencesValid(SharedPreferences sharedPreferences) {
        if (!isBuildFingerprintModified(sharedPreferences) && !isVersionModified(sharedPreferences)) {
            return true;
        }
        if (!CamLog.VERBOSE) {
            return false;
        }
        CamLog.m77d("prefs is invalid.");
        return false;
    }

    private static boolean isBuildFingerprintModified(SharedPreferences sharedPreferences) {
        if (!sharedPreferences.contains(CommonConstants.FINGERPRINT)) {
            return true;
        }
        String string = sharedPreferences.getString(CommonConstants.FINGERPRINT, "");
        String str = Build.FINGERPRINT;
        if (string.equals(str)) {
            return false;
        }
        if (CamLog.VERBOSE) {
            CamLog.m77d("version mismatch: cached: " + string + ", current : " + str);
        }
        return true;
    }

    private static boolean isVersionModified(SharedPreferences sharedPreferences) {
        if (!sharedPreferences.contains(KEY_VERSION)) {
            return true;
        }
        int i = sharedPreferences.getInt(KEY_VERSION, 0);
        if (i == CAPABILITY_VERSION) {
            return false;
        }
        if (CamLog.VERBOSE) {
            CamLog.m77d("version mismatch: cached: " + i + ", current : " + CAPABILITY_VERSION);
        }
        return true;
    }

    static boolean store(Context context, String str, List<CapabilityItem<?>> list) {
        if (CamLog.VERBOSE) {
            CamLog.m77d("store: " + list);
        }
        SharedPreferences sharedPreferences = SharedPreferencesAccessor.getSharedPreferences(context, str, 0);
        if (sharedPreferences == null) {
            if (CamLog.VERBOSE) {
                CamLog.m77d("Failed to obtain shared prefs.");
            }
            return false;
        }
        SharedPreferences.Editor editorEdit = sharedPreferences.edit();
        String str2 = Build.FINGERPRINT;
        editorEdit.putString(CommonConstants.FINGERPRINT, str2);
        if (CamLog.VERBOSE) {
            CamLog.m77d("android.os.Build.FINGERPRINT: " + str2);
        }
        int i = CAPABILITY_VERSION;
        editorEdit.putInt(KEY_VERSION, i);
        if (CamLog.VERBOSE) {
            CamLog.m77d("KEY_VERSION: " + i);
        }
        Iterator<CapabilityItem<?>> it = list.iterator();
        while (it.hasNext()) {
            it.next().write(editorEdit);
        }
        editorEdit.apply();
        if (!CamLog.VERBOSE) {
            return true;
        }
        CamLog.m77d("store: success.");
        return true;
    }

    public static boolean isAwbAbCompensationSupported(CameraInfo.CameraId cameraId) {
        Integer num = getList(cameraId).MAX_AWB_AB.get();
        Integer num2 = getList(cameraId).MIN_AWB_AB.get();
        return (num == null || num2 == null || num.intValue() <= num2.intValue()) ? false : true;
    }

    public static boolean isAwbGmCompensationSupported(CameraInfo.CameraId cameraId) {
        Integer num = getList(cameraId).MAX_AWB_GM.get();
        Integer num2 = getList(cameraId).MIN_AWB_GM.get();
        return (num == null || num2 == null || num.intValue() <= num2.intValue()) ? false : true;
    }

    public static boolean isAwbAbGmCompensationFloatSupported(CameraInfo.CameraId cameraId) {
        return ((Float) getList(cameraId).AWB_AB_FLOAT_RANGE.get().getUpper()).floatValue() > ((Float) getList(cameraId).AWB_AB_FLOAT_RANGE.get().getLower()).floatValue() && ((Float) getList(cameraId).AWB_GM_FLOAT_RANGE.get().getUpper()).floatValue() > ((Float) getList(cameraId).AWB_GM_FLOAT_RANGE.get().getLower()).floatValue();
    }

    public static boolean isWbTemperatureSupported(CameraInfo.CameraId cameraId) {
        return getList(cameraId).WHITE_BALANCE.get().contains(CameraParameters.WHITE_BALANCE_TEMPERATURE1) || getList(cameraId).WHITE_BALANCE.get().contains(CameraParameters.WHITE_BALANCE_TEMPERATURE2) || getList(cameraId).WHITE_BALANCE.get().contains(CameraParameters.WHITE_BALANCE_TEMPERATURE3);
    }

    public static Range<Float> getSupportedWbTemperatureRange(CameraInfo.CameraId cameraId) {
        return getList(cameraId).WB_TEMPERATURE_RANGE.get();
    }

    public static int[] getSupportedAbRange(CameraInfo.CameraId cameraId) {
        return new int[]{getMinAwbColorCompensationAb(cameraId).intValue(), getMaxAwbColorCompensationAb(cameraId).intValue()};
    }

    public static int[] getSupportedGmRange(CameraInfo.CameraId cameraId) {
        return new int[]{getMinAwbColorCompensationGm(cameraId).intValue(), getMaxAwbColorCompensationGm(cameraId).intValue()};
    }

    public static boolean isAwbLockSupported(CameraInfo.CameraId cameraId) {
        Boolean bool = getList(cameraId).AWB_LOCK.get();
        return bool != null && bool.booleanValue();
    }

    public static boolean isManualFocusSupported(CameraInfo.CameraId cameraId) {
        Boolean bool = getList(cameraId).MANUAL_FOCUS.get();
        return bool != null && bool.booleanValue();
    }

    public static boolean isObjectTrackingSupported(CameraInfo.CameraId cameraId) {
        return getList(cameraId).OBJECT_TRACKING.get().booleanValue();
    }

    public static boolean isTrackingFocusDuringLockSupported(CameraInfo.CameraId cameraId) {
        return getList(cameraId).TRACKING_FOCUS_DURING_LOCK.get().booleanValue();
    }

    public static boolean isFocusSupported(CameraInfo.CameraId cameraId) {
        return !getList(cameraId).FOCUS_MODE.get().contains(CameraParameters.FOCUS_MODE_FIXED);
    }

    public static boolean isSuperWideSupported(CameraInfo.CameraId cameraId) {
        if (getList(cameraId).WIDE_ZOOM_TARGET_RATIO.get().floatValue() > 1.01d) {
            if (!CamLog.VERBOSE) {
                return true;
            }
            CamLog.m77d("isSuperWideSupported() SUPPORT");
            return true;
        }
        if (!CamLog.VERBOSE) {
            return false;
        }
        CamLog.m77d("isSuperWideSupported() NOT SUPPORT");
        return false;
    }

    public static List<String> getSupportedFocusModes(CameraInfo.CameraId cameraId) {
        return getList(cameraId).FOCUS_MODE.get();
    }

    public static boolean isAndroidFocalLengthSupported(CameraInfo.CameraId cameraId) {
        return !getList(cameraId).ANDROID_FOCAL_LENGTH.get().isEmpty();
    }

    public static boolean isSonyFocalLengthSupported(CameraInfo.CameraId cameraId) {
        return !getList(cameraId).SONY_FOCAL_LENGTH.get().isEmpty();
    }

    public static List<Float> getSupportedFocalLength(CameraInfo.CameraId cameraId) {
        if (isSonyFocalLengthSupported(cameraId)) {
            return getList(cameraId).SONY_FOCAL_LENGTH.get();
        }
        return getList(cameraId).ANDROID_FOCAL_LENGTH.get();
    }

    public static int getMaxNumFocusAreas(CameraInfo.CameraId cameraId) {
        return getList(cameraId).MAX_NUM_FOCUS_AREA.get().intValue();
    }

    public static boolean isTouchFocusSupported(CameraInfo.CameraId cameraId) {
        return getMaxNumFocusAreas(cameraId) >= 1;
    }

    public static boolean isMultiAutoFocusSupported(CameraInfo.CameraId cameraId) {
        List<String> supportedFocusAreaModes = getSupportedFocusAreaModes(cameraId);
        if (supportedFocusAreaModes != null) {
            return supportedFocusAreaModes.contains("multi");
        }
        return false;
    }

    public static List<String> getSupportedFocusAreaModes(CameraInfo.CameraId cameraId) {
        return getList(cameraId).FOCUS_AREA.get();
    }

    public static int getMaxExposureCompensation(CameraInfo.CameraId cameraId) {
        return getList(cameraId).EV_MAX.get().intValue();
    }

    public static int getMinExposureCompensation(CameraInfo.CameraId cameraId) {
        return getList(cameraId).EV_MIN.get().intValue();
    }

    public static float getExposureCompensationStep(CameraInfo.CameraId cameraId) {
        return getList(cameraId).EV_STEP.get().floatValue();
    }

    public static List<String> getSupportedAeModes(CameraInfo.CameraId cameraId) {
        return getList(cameraId).f288AE.get();
    }

    public static List<String> getSupportedWhiteBalance(CameraInfo.CameraId cameraId) {
        return getList(cameraId).WHITE_BALANCE.get();
    }

    public static long getMaxShutterSpeed(CameraInfo.CameraId cameraId) {
        return getList(cameraId).MAX_SHUTTER_SPEED.get().longValue();
    }

    public static long getMinShutterSpeed(CameraInfo.CameraId cameraId) {
        return getList(cameraId).MIN_SHUTTER_SPEED.get().longValue();
    }

    public static long getMaxHdrShutterSpeed(CameraInfo.CameraId cameraId) {
        return getList(cameraId).MAX_HDR_SHUTTER_SPEED.get().longValue();
    }

    public static long getMinHdrShutterSpeed(CameraInfo.CameraId cameraId) {
        return getList(cameraId).MIN_HDR_SHUTTER_SPEED.get().longValue();
    }

    public static Range<Integer> getSupportedIsoRange(CameraInfo.CameraId cameraId, Boolean bool) {
        Range<Integer> range;
        if (bool.booleanValue()) {
            range = getList(cameraId).HDR_HYBRID_ZOOM_ISO_RANGE.get();
        } else {
            range = getList(cameraId).HDR_ISO_RANGE.get();
        }
        if (!range.equals(getList(cameraId).ISO_RANGE.get())) {
            return range;
        }
        if (((Integer) getList(cameraId).ISO_RANGE.get().getUpper()).intValue() > Iso.ISO_800.getIsoValue()) {
            return new Range<>((Integer) getList(cameraId).ISO_RANGE.get().getLower(), Integer.valueOf(Iso.ISO_800.getIsoValue()));
        }
        return getList(cameraId).ISO_RANGE.get();
    }

    public static Integer getMaxAwbColorCompensationAb(CameraInfo.CameraId cameraId) {
        return getList(cameraId).MAX_AWB_AB.get();
    }

    public static Integer getMinAwbColorCompensationAb(CameraInfo.CameraId cameraId) {
        return getList(cameraId).MIN_AWB_AB.get();
    }

    public static Integer getMaxAwbColorCompensationGm(CameraInfo.CameraId cameraId) {
        return getList(cameraId).MAX_AWB_GM.get();
    }

    public static Integer getMinAwbColorCompensationGm(CameraInfo.CameraId cameraId) {
        return getList(cameraId).MIN_AWB_GM.get();
    }

    public static Range<Float> getAwbColorCompensationAbFloat(CameraInfo.CameraId cameraId) {
        return getList(cameraId).AWB_AB_FLOAT_RANGE.get();
    }

    public static Range<Float> getAwbColorCompensationGmFloat(CameraInfo.CameraId cameraId) {
        return getList(cameraId).AWB_GM_FLOAT_RANGE.get();
    }

    public static boolean isSceneRecognitionSupported(CameraInfo.CameraId cameraId) {
        return getList(cameraId).SCENE_RECOGNITION.get().booleanValue();
    }

    public static int getMaxNumDetectedFaces(CameraInfo.CameraId cameraId) {
        return getList(cameraId).MAX_NUM_FACE.get().intValue();
    }

    public static boolean isFaceDetectionAvailable(CameraInfo.CameraId cameraId) {
        return isSmileDetectionAvailable(cameraId);
    }

    public static boolean isSmileDetectionAvailable(CameraInfo.CameraId cameraId) {
        return getList(cameraId).SMILE_DETECTION.get().booleanValue();
    }

    public static List<Rect> getSupportedPreviewSizes(CameraInfo.CameraId cameraId) {
        return getList(cameraId).PREVIEW_SIZE.get();
    }

    public static List<int[]> getSupportedPreviewFpsRange(CameraInfo.CameraId cameraId) {
        return getList(cameraId).FPS_RANGE.get();
    }

    public static int getMaxPreviewFps(CameraInfo.CameraId cameraId) {
        int i;
        List<int[]> supportedPreviewFpsRange = getSupportedPreviewFpsRange(cameraId);
        int i2 = 0;
        if (supportedPreviewFpsRange != null) {
            for (int[] iArr : supportedPreviewFpsRange) {
                if (iArr != null && iArr.length == 2 && i2 < (i = iArr[1])) {
                    i2 = i;
                }
            }
        }
        return i2;
    }

    public static Rect getActiveArraySize(CameraInfo.CameraId cameraId) {
        return getList(cameraId).ACTIVE_ARRAY_SIZE.get();
    }

    public static int getLensFacing(CameraInfo.CameraId cameraId) {
        return getList(cameraId).LENS_FACING.get().intValue();
    }

    public static float getMaxZoomRatio(CameraInfo.CameraId cameraId) {
        return getList(cameraId).MAX_ZOOM_RATIO.get().floatValue();
    }

    public static float getWideZoomTargetRatio(CameraInfo.CameraId cameraId) {
        return getList(cameraId).WIDE_ZOOM_TARGET_RATIO.get().floatValue();
    }

    public static List<String> getSupportedLooks(CameraInfo.CameraId cameraId) {
        return getList(cameraId).LOOK.get();
    }

    public static List<Integer> getZoomRatios(CameraInfo.CameraId cameraId) {
        float maxZoomRatio = getMaxZoomRatio(cameraId);
        ArrayList arrayList = new ArrayList();
        for (int i = 0; i <= 120; i++) {
            arrayList.add(Integer.valueOf(Math.round(((((maxZoomRatio - 1.0f) * i) / 120.0f) + 1.0f) * 100.0f)));
        }
        if (CamLog.VERBOSE) {
            CamLog.m77d("getZoomRatios() : " + arrayList);
        }
        return arrayList;
    }

    public static boolean isPowerSavingSupported(CameraInfo.CameraId cameraId) {
        List<String> list = getList(cameraId).POWER_SAVING_MODE.get();
        return (list.size() == 0 || (list.size() == 1 && list.contains("off"))) ? false : true;
    }

    public static long getMinExposureTimeLimit(CameraInfo.CameraId cameraId) {
        return getList(cameraId).MIN_SHUTTER_SPEED_LIMIT.get().longValue();
    }

    public static boolean isVideoHdrSupported(CameraInfo.CameraId cameraId) {
        return getList(cameraId).HDR_VIDEO_SUPPORTED.get().booleanValue();
    }

    public static int getVideoHdrRecordingProfile() {
        MediaCodecParametersHolder mediaCodecParametersHolder = (MediaCodecParametersHolder) getHolder(HolderType.MEDIA_CODEC);
        if (mediaCodecParametersHolder == null) {
            CamLog.m79e("parameter is not prepared");
            return 0;
        }
        return mediaCodecParametersHolder.getVideoHdrProfile();
    }

    public static int getCameraOrientation(CameraInfo.CameraId cameraId) {
        return getList(cameraId).SENSOR_ORIENTATION.get().intValue();
    }

    public static boolean isOpticalStabilizationSupported(CameraInfo.CameraId cameraId) {
        List<String> list = getList(cameraId).OPTICAL_STABILIZATION.get();
        return list != null && list.contains("on");
    }

    public static boolean isOisEisSyncSupported(CameraInfo.CameraId cameraId) {
        return getList(cameraId).OIS_EIS_SYNC.get().booleanValue();
    }

    public static boolean isUsecaseAvailable(CameraInfo.CameraId cameraId) {
        return getList(cameraId).USECASE.get().contains(CameraParameters.USECASE_VIDEO);
    }

    public static boolean isVagueControlModeAvailable(CameraInfo.CameraId cameraId) {
        return getList(cameraId).VAGUE_CONTROL_MODE.get().booleanValue();
    }

    public static boolean isHighQualitySnapshotModeAvailable(CameraInfo.CameraId cameraId) {
        return getList(cameraId).HIGH_QUALITY_SNAPSHOT_MODE.get().booleanValue();
    }

    public static boolean isVideoStabilizationModeAvailable(CameraInfo.CameraId cameraId) {
        List<String> list = getList(cameraId).VIDEO_STABILIZATION_MODE.get();
        return list != null && list.contains("on");
    }

    private static ParameterHolder getHolder(HolderType holderType) {
        if (sParameterHolderMap.isEmpty()) {
            try {
                if (sPreparingTaskFuture.isDone()) {
                    try {
                        if (CamLog.DEBUG) {
                            CamLog.m77d("getHolder: get holders: E");
                        }
                        sParameterHolderMap.putAll(sPreparingTaskFuture.get(1000L, TimeUnit.MILLISECONDS));
                        if (CamLog.DEBUG) {
                            CamLog.m77d("getHolder: get holders: X");
                        }
                        synchronized (sPrepareStateLock) {
                            sPrepareTaskExecutor.shutdown();
                        }
                    } catch (InterruptedException e) {
                        CamLog.m78e("Preparing interrupted", e);
                        synchronized (sPrepareStateLock) {
                            sPrepareTaskExecutor.shutdown();
                        }
                    } catch (ExecutionException e2) {
                        CamLog.m78e("Preparing failed", e2);
                        synchronized (sPrepareStateLock) {
                            sPrepareTaskExecutor.shutdown();
                        }
                    } catch (TimeoutException e3) {
                        CamLog.m78e("Preparing timed out", e3);
                        synchronized (sPrepareStateLock) {
                            sPrepareTaskExecutor.shutdown();
                        }
                    }
                } else {
                    sPreparingTaskFuture.cancel(false);
                    synchronized (sPrepareStateLock) {
                        sPrepareTaskExecutor.shutdown();
                    }
                    try {
                        if (CamLog.DEBUG) {
                            CamLog.m77d("getHolder: call directly: E");
                        }
                        sParameterHolderMap.putAll(new PrepareParametersTask().call());
                        if (CamLog.DEBUG) {
                            CamLog.m77d("getHolder: call directly: X");
                        }
                    } catch (Exception e4) {
                        CamLog.m78e("Failed to call directly", e4);
                    }
                }
            } catch (Throwable th) {
                synchronized (sPrepareStateLock) {
                    sPrepareTaskExecutor.shutdown();
                    throw th;
                }
            }
        }
        return sParameterHolderMap.get(holderType);
    }

    public static boolean isLogicalMultiCameraOpticalZoomSupported(CameraInfo.CameraId cameraId) {
        return getList(cameraId).LOGICAL_MULTI_CAMERA_OPTICAL_ZOOM.get().booleanValue();
    }

    public static int getDefaultLogicalMultiCameraMode(CameraInfo.CameraId cameraId) {
        return isLogicalMultiCameraOpticalZoomSupported(cameraId) ? 1 : 0;
    }

    public static void setDeviceError(boolean z) {
        mHasDeviceError = z;
    }

    public static boolean hasDeviceError() {
        return mHasDeviceError;
    }

    public static boolean isVideoStabilizerSupported(CameraInfo.CameraId cameraId, VideoSize videoSize, VideoHdr videoHdr, int i, MfHdrMode mfHdrMode) {
        return isSteadyShotSupported(cameraId, videoSize, videoHdr, i, mfHdrMode) || isIntelligentActiveSupported(cameraId, videoSize, videoHdr, i, mfHdrMode);
    }

    public static boolean isSteadyShotSupported(CameraInfo.CameraId cameraId, VideoSize videoSize, VideoHdr videoHdr, int i, MfHdrMode mfHdrMode) {
        List<VideoConfiguration> list;
        if (mfHdrMode == MfHdrMode.ON) {
            if (videoHdr.getBooleanValue()) {
                list = getList(cameraId).STEADY_SHOT_HDR_MFHDR_CONFIGURATION.get();
            } else {
                list = getList(cameraId).STEADY_SHOT_MFHDR_CONFIGURATION.get();
            }
        } else if (videoHdr.getBooleanValue()) {
            list = getList(cameraId).STEADY_SHOT_HDR_CONFIGURATION.get();
        } else {
            list = getList(cameraId).STEADY_SHOT_CONFIGURATION.get();
        }
        for (VideoConfiguration videoConfiguration : list) {
            if (videoSize.getVideoRect().width() == videoConfiguration.mWidth && videoSize.getVideoRect().height() == videoConfiguration.mHeight && i <= videoConfiguration.mFps) {
                return true;
            }
        }
        return false;
    }

    public static boolean isIntelligentActiveSupported(CameraInfo.CameraId cameraId, VideoSize videoSize, VideoHdr videoHdr, int i, MfHdrMode mfHdrMode) {
        List<VideoConfiguration> list;
        if (mfHdrMode == MfHdrMode.ON) {
            if (videoHdr.getBooleanValue()) {
                list = getList(cameraId).INTELLIGENT_ACTIVE_HDR_MFHDR_CONFIGURATION.get();
            } else {
                list = getList(cameraId).INTELLIGENT_ACTIVE_MFHDR_CONFIGURATION.get();
            }
        } else if (videoHdr.getBooleanValue()) {
            list = getList(cameraId).INTELLIGENT_ACTIVE_HDR_CONFIGURATION.get();
        } else {
            list = getList(cameraId).INTELLIGENT_ACTIVE_CONFIGURATION.get();
        }
        for (VideoConfiguration videoConfiguration : list) {
            if (videoSize.getVideoRect().width() == videoConfiguration.mWidth && videoSize.getVideoRect().height() == videoConfiguration.mHeight && i <= videoConfiguration.mFps) {
                return true;
            }
        }
        return false;
    }

    public static long getSupportedHighSpeedMinFrameDuration(CameraInfo.CameraId cameraId, VideoSize videoSize) {
        for (MinimumDurationConfiguration minimumDurationConfiguration : getList(cameraId).HIGH_SPEED_MIN_FRAME_DURATION.get()) {
            if (videoSize.getVideoRect().width() == minimumDurationConfiguration.width && videoSize.getVideoRect().height() == minimumDurationConfiguration.height) {
                return minimumDurationConfiguration.minDuration;
            }
        }
        return -1L;
    }

    public static long getSupportedMinFrameDuration(CameraInfo.CameraId cameraId, VideoSize videoSize) {
        for (MinimumDurationConfiguration minimumDurationConfiguration : getList(cameraId).MIN_FRAME_DURATION.get()) {
            if (videoSize.getVideoRect().width() == minimumDurationConfiguration.width && videoSize.getVideoRect().height() == minimumDurationConfiguration.height) {
                return minimumDurationConfiguration.minDuration;
            }
        }
        return 0L;
    }

    public static long getSupportedMaxFrameDuration(CameraInfo.CameraId cameraId) {
        return getList(cameraId).MAX_FRAME_DURATION.get().longValue();
    }

    public static long getHybridZoomMinFrameDuration(CameraInfo.CameraId cameraId) {
        return getList(cameraId).HYBRID_ZOOM_MIN_FRAME_DURATION.get().longValue();
    }

    public static List<int[]> getSupportedHighSpeedVideoFpsRange(CameraInfo.CameraId cameraId, VideoSize videoSize) {
        ArrayList arrayList = new ArrayList();
        for (HighSpeedVideoConfiguration highSpeedVideoConfiguration : getList(cameraId).HIGH_SPEED_VIDEO_CONFIGURATION.get()) {
            if (highSpeedVideoConfiguration.width == videoSize.getVideoRect().width() && highSpeedVideoConfiguration.height == videoSize.getVideoRect().height()) {
                arrayList.add(new int[]{highSpeedVideoConfiguration.fpsMin, highSpeedVideoConfiguration.fpsMax});
            }
        }
        return arrayList;
    }

    public static boolean isFrameDurationSupported(CameraInfo.CameraId cameraId, int i, VideoSize[] videoSizeArr) {
        Iterator<int[]> it = getSupportedPreviewFpsRange(cameraId).iterator();
        while (it.hasNext()) {
            if (i == it.next()[1]) {
                long supportedMaxFrameDuration = getSupportedMaxFrameDuration(cameraId);
                long frameDuration = FpsUtil.INSTANCE.getFrameDuration(i);
                for (VideoSize videoSize : videoSizeArr) {
                    if (frameDuration < getSupportedMinFrameDuration(cameraId, videoSize) || frameDuration > supportedMaxFrameDuration) {
                        return false;
                    }
                }
                return true;
            }
        }
        return false;
    }

    public static boolean isHighSpeedFrameDurationSupported(CameraInfo.CameraId cameraId, float f, VideoSize[] videoSizeArr) {
        long frameDuration = FpsUtil.INSTANCE.getFrameDuration(f);
        for (VideoSize videoSize : videoSizeArr) {
            long supportedHighSpeedMinFrameDuration = getSupportedHighSpeedMinFrameDuration(cameraId, videoSize);
            if (supportedHighSpeedMinFrameDuration != -1 && frameDuration >= supportedHighSpeedMinFrameDuration) {
                return true;
            }
        }
        return false;
    }

    public static boolean isHighSpeedFpsSupported(CameraInfo.CameraId cameraId, int i, VideoSize[] videoSizeArr) {
        for (VideoSize videoSize : videoSizeArr) {
            for (int[] iArr : getSupportedHighSpeedVideoFpsRange(cameraId, videoSize)) {
                if (i == iArr[0] && i == iArr[1]) {
                    return true;
                }
            }
        }
        return false;
    }

    public static boolean isHighSpeedVideoSupported(VideoSize[] videoSizeArr) {
        Iterator<CameraInfo.CameraId> it = getAvailableCameraIdsMap().keySet().iterator();
        while (true) {
            if (!it.hasNext()) {
                return false;
            }
            CameraInfo.CameraId next = it.next();
            for (VideoSize videoSize : videoSizeArr) {
                if (!getSupportedHighSpeedVideoFpsRange(next, videoSize).isEmpty()) {
                    return true;
                }
            }
        }
    }

    public static boolean isCameraIdSupported(CameraInfo.CameraId cameraId) {
        synchronized (sPrepareStateLock) {
            Iterator<CameraInfo.CameraId> it = sCameraCapabilityListMap.keySet().iterator();
            while (it.hasNext()) {
                if (it.next() == cameraId) {
                    return true;
                }
            }
            return false;
        }
    }

    public static boolean isExternalCameraSupported() {
        boolean zBooleanValue;
        synchronized (sPrepareStateLock) {
            zBooleanValue = sPlatformCapabilityList.EXTERNAL_CAMERA.get().booleanValue();
        }
        return zBooleanValue;
    }

    public static boolean isMeteredManualSupported(CameraInfo.CameraId cameraId) {
        return getList(cameraId).METERED_MANUAL.get().booleanValue();
    }

    public static boolean isHistogramSupported(CameraInfo.CameraId cameraId) {
        return getList(cameraId).HISTOGRAM.get().contains(CameraParameters.HISTOGRAM_LUMINANCE);
    }

    public static int getHistogramBucketCount(CameraInfo.CameraId cameraId) {
        return getList(cameraId).HISTOGRAM_BUCKET_COUNT.get().intValue();
    }

    public static int getMaxHistogramCount(CameraInfo.CameraId cameraId) {
        return getList(cameraId).MAX_HISTOGRAM_COUNT.get().intValue();
    }

    public static boolean isWindNoiseReductionSupported() {
        boolean zBooleanValue;
        synchronized (sPrepareStateLock) {
            zBooleanValue = sPlatformCapabilityList.WIND_NOISE_REDUCTION.get().booleanValue();
        }
        return zBooleanValue;
    }

    public static boolean isRearMicSupported() {
        boolean zBooleanValue;
        synchronized (sPrepareStateLock) {
            zBooleanValue = sPlatformCapabilityList.REAR_MIC.get().booleanValue();
        }
        return zBooleanValue;
    }

    public static List<VideoConfigurationMap> getSupportedVideoConfigurationMapList(CameraInfo.CameraId cameraId, VideoSize videoSize) {
        ArrayList arrayList = new ArrayList();
        for (VideoConfigurationMap videoConfigurationMap : getList(cameraId).VIDEO_CONFIGURATION_MAP.get()) {
            Rect videoRect = videoSize.getVideoRect();
            if (videoConfigurationMap.width == videoRect.width() && videoConfigurationMap.height == videoRect.height()) {
                arrayList.add(videoConfigurationMap);
            }
        }
        return arrayList;
    }

    public static List<Float> getSupportedApertures(CameraInfo.CameraId cameraId) {
        return getList(cameraId).APERTURE.get();
    }

    public static boolean isSagamiBoard() {
        return Build.BOARD.equals(SAGAMI);
    }

    public static boolean isNagaraBoard() {
        return Build.BOARD.equals(NAGARA);
    }

    public static boolean isYodoBoard() {
        return Build.BOARD.equals(YODO);
    }

    public static List<Float> getOpticalZoomRatioRange(CameraInfo.CameraId cameraId) {
        return getList(cameraId).OPTICAL_ZOOM_RATIO_RANGE.get();
    }

    public static boolean isOpticalZoomSupported(CameraInfo.CameraId cameraId) {
        List<Float> opticalZoomRatioRange = getOpticalZoomRatioRange(cameraId);
        return !opticalZoomRatioRange.isEmpty() && ((Float) Collections.max(opticalZoomRatioRange)).floatValue() > ((Float) Collections.min(opticalZoomRatioRange)).floatValue();
    }

    public static boolean isMultiFrameHdrModeSupported(CameraInfo.CameraId cameraId) {
        return getList(cameraId).MULTI_FRAME_HDR_MODE.get().contains(CameraParameters.VIDEO_MULTI_FRAME_HDR_MODE_ON);
    }

    public static boolean isMultiFrameHdrModeSupported(CameraInfo.CameraId cameraId, VideoSize videoSize, int i, boolean z) {
        if (z) {
            return false;
        }
        for (VideoConfigurationMap videoConfigurationMap : getList(cameraId).VIDEO_CONFIGURATION_MAP.get()) {
            if (videoSize.getVideoRect().width() == videoConfigurationMap.width && videoSize.getVideoRect().height() == videoConfigurationMap.height && i >= videoConfigurationMap.fpsMin && i <= videoConfigurationMap.fpsMax && (videoConfigurationMap.functions & 8) != 0) {
                return true;
            }
        }
        return false;
    }

    public static boolean isDistortionCorrectionSupported(CameraInfo.CameraId cameraId) {
        List<String> list = getList(cameraId).DISTORTION_CORRECTION.get();
        return list != null && list.contains(CameraParameters.DISTORTION_CORRECTION_FAST);
    }

    public static boolean isVideoSensitivitySmoothingModeSupported(CameraInfo.CameraId cameraId) {
        List<String> list = getList(cameraId).SENSITIVITY_SMOOTHING_MODE.get();
        return list != null && list.contains("on");
    }

    public static boolean isPeakingSupported(CameraInfo.CameraId cameraId) {
        Iterator<String> it = getList(cameraId).PEAKING_MODE.get().iterator();
        while (it.hasNext()) {
            if (!"off".equals(it.next())) {
                return true;
            }
        }
        return false;
    }

    public static List<String> getPeakingColors(CameraInfo.CameraId cameraId) {
        return getList(cameraId).PEAKING_MODE.get();
    }

    public static Range<Float> getHybridZoomRatioRange(CameraInfo.CameraId cameraId) {
        return getList(cameraId).HYBRID_ZOOM_RATIO_RANGE.get();
    }

    public static boolean isHybridZoomSupported(CameraInfo.CameraId cameraId) {
        return (((Float) getList(cameraId).HYBRID_ZOOM_RATIO_RANGE.get().getUpper()).floatValue() == 0.0f && ((Float) getList(cameraId).HYBRID_ZOOM_RATIO_RANGE.get().getLower()).floatValue() == 0.0f) ? false : true;
    }
}
