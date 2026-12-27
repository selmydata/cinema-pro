package com.sonymobile.cinemapro.parameter;

import android.content.Context;
import com.sonyericsson.cameracommon.storage.Storage;
import com.sonymobile.cinemapro.ActionMode;
import com.sonymobile.cinemapro.CinemaProApplication;
import com.sonymobile.cinemapro.common.util.CamLog;
import com.sonymobile.cinemapro.common.util.PerfLog;
import com.sonymobile.cinemapro.common.util.storage.StorageType;
import com.sonymobile.cinemapro.configuration.UserSettingKey;
import com.sonymobile.cinemapro.configuration.UserSettingSelectability;
import com.sonymobile.cinemapro.configuration.parameters.CapturingMode;
import com.sonymobile.cinemapro.configuration.parameters.ExtensionData;
import com.sonymobile.cinemapro.configuration.parameters.Iris;
import com.sonymobile.cinemapro.configuration.parameters.Lens;
import com.sonymobile.cinemapro.configuration.parameters.UserSettingApplicable;
import com.sonymobile.cinemapro.configuration.parameters.UserSettingValue;
import com.sonymobile.cinemapro.configuration.parameters.VideoSize;
import com.sonymobile.cinemapro.configuration.parameters.ZoomRatio;
import com.sonymobile.cinemapro.research.ResearchUtil;
import com.sonymobile.cinemapro.setting.CinemaSettingKeys;
import com.sonymobile.cinemapro.setting.CinemaSettings;
import com.sonymobile.cinemapro.setting.UserSettings;
import com.sonymobile.cinemapro.setting.UserSettingsLoader;
import com.sonymobile.cinemapro.util.CameraInfoUtil;
import com.sonymobile.cinemapro.util.MaxVideoSize;
import com.sonymobile.cinemapro.util.capability.PlatformCapability;
import java.util.ArrayList;
import java.util.HashMap;
import java.util.Iterator;
import java.util.List;
import java.util.Map;

/* JADX INFO: loaded from: classes.dex */
public class UserSettingManager implements UserSettings {
    public static final String TAG = "UserSettingManager";
    private final Context mContext;
    private Parameters mCurrentParameters;
    private final ModeIndependentParams mIndependentParams;
    private final UserSettingsLoader mUserSettingLoader;
    private final UserSettingsLoader.OnLoadCompletedListener mLoadCompletedListener = new UserSettingsLoader.OnLoadCompletedListener() { // from class: com.sonymobile.cinemapro.parameter.UserSettingManager.1
        @Override // com.sonymobile.cinemapro.setting.UserSettingsLoader.OnLoadCompletedListener
        public void onLoadCompleted() {
            if (CamLog.VERBOSE) {
                CamLog.m77d("all user settings load completed");
            }
        }
    };
    private final List<UserSettingApplicable> mUserSettingApplicableEntries = new ArrayList();
    private volatile Map<CapturingMode, Parameters> mParametersEntries = new HashMap();

    @Override // com.sonymobile.cinemapro.setting.UserSettings
    public boolean isLimitForSizeOrDuration() {
        return false;
    }

    public UserSettingManager(Context context) {
        this.mContext = context;
        this.mUserSettingLoader = ((CinemaProApplication) context.getApplicationContext()).getUserSettingsLoader();
        ModeIndependentParams modeIndependentParams = new ModeIndependentParams();
        this.mIndependentParams = modeIndependentParams;
        modeIndependentParams.clear();
    }

    @Override // com.sonymobile.cinemapro.setting.UserSettings
    public void prepare(Context context) {
        this.mUserSettingLoader.registerLoadCompletedListener(this.mLoadCompletedListener);
    }

    @Override // com.sonymobile.cinemapro.setting.UserSettings
    public void register(UserSettingApplicable userSettingApplicable) {
        this.mUserSettingApplicableEntries.add(userSettingApplicable);
    }

    private void loadCurrentCapturingMode(CapturingMode capturingMode) {
        if (capturingMode != null && needReload(capturingMode)) {
            PerfLog.LOAD_USER_SETTING_CURRENT.begin();
            Parameters userSettingParameters = this.mUserSettingLoader.getUserSettingParameters(this.mContext, capturingMode, this.mIndependentParams, this.mParametersEntries.isEmpty());
            for (UserSettingKey userSettingKey : UserSettingKey.values()) {
                if (!isNeededToLoad(userSettingKey)) {
                    userSettingParameters.mHolders.remove(userSettingKey);
                }
            }
            setDefaultToNonExistentVideoSize(userSettingParameters);
            if (capturingMode.getType() == 2) {
                setupVideoOption(userSettingParameters);
            }
            userSettingParameters.commit();
            this.mParametersEntries.put(capturingMode, userSettingParameters);
            PerfLog.LOAD_USER_SETTING_CURRENT.end();
        }
    }

    private boolean needReload(CapturingMode capturingMode) {
        return (this.mParametersEntries.size() == 1 && this.mParametersEntries.containsKey(capturingMode)) || !this.mParametersEntries.containsKey(capturingMode);
    }

    private boolean isNeededToLoad(UserSettingKey userSettingKey) {
        if (userSettingKey.isSaved()) {
            return true;
        }
        return userSettingKey.isCommon();
    }

    private void applyExtraSettings(Parameters parameters, List<UserSettingValue> list) {
        if (list == null || list.isEmpty()) {
            return;
        }
        Iterator<UserSettingValue> it = list.iterator();
        while (it.hasNext()) {
            it.next().apply(parameters);
        }
    }

    private void setupVideoOption(Parameters parameters) {
        parameters.mCapturingModeParams.mVideoSize.setOptions(VideoSize.getOptions(parameters.capturingMode));
    }

    private void updateVideoOption(CapturingMode capturingMode) {
        this.mCurrentParameters.mCapturingModeParams.mVideoSize.setOptions(VideoSize.getOptions(capturingMode));
    }

    void setDefaultToNonExistentVideoSize(List<Parameters> list) {
        Iterator<Parameters> it = list.iterator();
        while (it.hasNext()) {
            setDefaultToNonExistentVideoSize(it.next());
        }
    }

    private void setDefaultToNonExistentVideoSize(Parameters parameters) {
        ActionMode actionMode = new ActionMode(parameters.capturingMode.getType(), CameraInfoUtil.getCameraId(parameters.capturingMode));
        boolean z = false;
        for (VideoSize videoSize : VideoSize.getOptions(parameters.capturingMode)) {
            if (videoSize.equals(parameters.getVideoSize())) {
                z = true;
            }
        }
        if (z) {
            return;
        }
        parameters.set(VideoSize.getDefaultValue(actionMode.mCameraId));
    }

    private void suspend() {
        this.mUserSettingLoader.save(this.mParametersEntries, this.mCurrentParameters.capturingMode);
        clearParametersEntries(false);
    }

    private void clearParametersEntries(boolean z) {
        for (Parameters parameters : this.mParametersEntries.values()) {
            if (z || parameters.capturingMode != this.mCurrentParameters.capturingMode) {
                parameters.clearHolder();
            }
        }
        this.mParametersEntries.clear();
        if (z) {
            return;
        }
        this.mParametersEntries.put(this.mCurrentParameters.capturingMode, this.mCurrentParameters);
    }

    @Override // com.sonymobile.cinemapro.setting.UserSettings
    public void release() {
        if (CamLog.VERBOSE) {
            CamLog.m77d("release() is called.");
        }
        this.mUserSettingLoader.unregisterLoadCompletedListener(this.mLoadCompletedListener);
        clearParametersEntries(true);
        this.mUserSettingApplicableEntries.clear();
        this.mIndependentParams.clear();
    }

    @Override // com.sonymobile.cinemapro.setting.UserSettings
    public Parameters getParameters() {
        return this.mCurrentParameters;
    }

    @Override // com.sonymobile.cinemapro.setting.UserSettings
    public UserSettingValue[] getOptions(UserSettingKey userSettingKey) {
        return this.mCurrentParameters.getOptions(userSettingKey);
    }

    @Override // com.sonymobile.cinemapro.setting.UserSettings
    public UserSettingValue get(UserSettingKey userSettingKey) {
        Parameters parameters = this.mCurrentParameters;
        if (parameters == null) {
            return null;
        }
        return parameters.get(userSettingKey);
    }

    @Override // com.sonymobile.cinemapro.setting.UserSettings
    public UserSettingValue get(CapturingMode capturingMode, UserSettingKey userSettingKey) {
        if (this.mParametersEntries.containsKey(capturingMode)) {
            return this.mParametersEntries.get(capturingMode).get(userSettingKey);
        }
        return get(userSettingKey);
    }

    @Override // com.sonymobile.cinemapro.setting.UserSettings
    public int getInt(UserSettingKey userSettingKey) {
        return getParameters().getInt(userSettingKey);
    }

    @Override // com.sonymobile.cinemapro.setting.UserSettings
    public float getFloat(UserSettingKey userSettingKey) {
        return getParameters().getFloat(userSettingKey);
    }

    @Override // com.sonymobile.cinemapro.setting.UserSettings
    public void set(UserSettingValue userSettingValue) {
        ArrayList arrayList = new ArrayList();
        if (CamLog.VERBOSE) {
            CamLog.m77d("set(" + userSettingValue.getKey() + ")");
        }
        if (userSettingValue.getKey() == UserSettingKey.LENS) {
            CinemaSettings.getInstance().set(CinemaSettingKeys.KEY_LAST_CAPTURING_MODE, ((Lens) userSettingValue).getCapturingMode());
        }
        userSettingValue.apply(this.mCurrentParameters);
        arrayList.addAll(this.mCurrentParameters.getChangedValues());
        this.mCurrentParameters.commit();
        applyChangedValues(arrayList);
    }

    private void applyChangedValues(List<UserSettingValue> list) {
        for (UserSettingValue userSettingValue : list) {
            Iterator<UserSettingApplicable> it = this.mUserSettingApplicableEntries.iterator();
            while (it.hasNext()) {
                userSettingValue.apply(it.next());
            }
            if (CamLog.VERBOSE) {
                CamLog.m77d("set: applied(key, value) = (" + userSettingValue.getKey() + ", " + userSettingValue + ")");
            }
        }
        if (list.size() > 0) {
            Iterator<UserSettingApplicable> it2 = this.mUserSettingApplicableEntries.iterator();
            while (it2.hasNext()) {
                it2.next().commit();
            }
        }
    }

    @Override // com.sonymobile.cinemapro.setting.UserSettings
    public void setInt(UserSettingKey userSettingKey, int i) {
        getParameters().setInt(userSettingKey, i);
        if (userSettingKey == UserSettingKey.FOCUS_RANGE) {
            ResearchUtil.getInstance().setFocusRangeIntValue(i);
        }
    }

    @Override // com.sonymobile.cinemapro.setting.UserSettings
    public void setFloat(UserSettingKey userSettingKey, float f) {
        getParameters().setFloat(userSettingKey, f);
    }

    @Override // com.sonymobile.cinemapro.setting.UserSettings
    public void changeCapturingMode(CapturingMode capturingMode) {
        CamLog.m77d("change capturing mode to " + capturingMode);
        Parameters parameters = this.mCurrentParameters;
        if (parameters == null) {
            loadCurrentCapturingMode(capturingMode);
            this.mCurrentParameters = this.mParametersEntries.get(capturingMode);
        } else {
            this.mCurrentParameters = parameters.copy(this.mContext, capturingMode);
            loadModeSeparateParameters(capturingMode);
            this.mParametersEntries.put(capturingMode, this.mCurrentParameters);
        }
        this.mCurrentParameters.capturingMode.apply(this.mCurrentParameters);
        this.mCurrentParameters.mCapturingModeParams.resolveSettings();
        this.mCurrentParameters.mIndependentParams.init();
        this.mCurrentParameters.updateFocusParameters();
        for (UserSettingKey userSettingKey : UserSettingKey.values()) {
            userSettingKey.setSelectability(UserSettingSelectability.getSelectability(this.mCurrentParameters.getOptions(userSettingKey).length));
        }
        this.mCurrentParameters.updateSelectability();
    }

    @Override // com.sonymobile.cinemapro.setting.UserSettings
    public void applyCapturingMode() {
        ArrayList arrayList = new ArrayList(this.mCurrentParameters.getTargetParameters().values());
        this.mCurrentParameters.commit();
        applyChangedValues(arrayList);
        updateVideoOption(this.mCurrentParameters.capturingMode);
        ResearchUtil.getInstance().clearAllSettings();
        Iterator<UserSettingValue> it = this.mCurrentParameters.getTargetParameters().values().iterator();
        while (it.hasNext()) {
            ResearchUtil.getInstance().setAllSettingsValue(it.next());
        }
    }

    @Override // com.sonymobile.cinemapro.setting.UserSettings
    public void commit() {
        suspend();
    }

    private void loadModeSeparateParameters(CapturingMode capturingMode) {
        this.mCurrentParameters.mCapturingModeParams.mIris.set((Iris) this.mUserSettingLoader.getUserSettingParameters(this.mContext, capturingMode, this.mIndependentParams, false).get(UserSettingKey.IRIS));
        ZoomRatio zoomRatio = (ZoomRatio) this.mCurrentParameters.mCapturingModeParams.mZoomRatio.get();
        if (CameraInfoUtil.isHybridZoomSupported(capturingMode).booleanValue()) {
            this.mCurrentParameters.mCapturingModeParams.mZoomRatio.setFloat(((Float) PlatformCapability.getHybridZoomRatioRange(CameraInfoUtil.getCameraId(capturingMode)).getLower()).floatValue());
        } else {
            this.mCurrentParameters.mCapturingModeParams.mZoomRatio.setFloat(zoomRatio.getInitialFloatValue());
        }
    }

    @Override // com.sonymobile.cinemapro.setting.UserSettings
    public void clearSavedUserSetting() {
        this.mUserSettingLoader.clearMasterData();
        this.mUserSettingLoader.release();
        this.mUserSettingLoader.load();
    }

    @Override // com.sonymobile.cinemapro.setting.UserSettings
    public void clearCachedUserSetting() {
        clearParametersEntries(true);
    }

    @Override // com.sonymobile.cinemapro.setting.UserSettings
    public MaxVideoSize getMaxVideoSize(Storage storage, StorageType storageType) {
        return MaxVideoSize.create(storage, storageType);
    }

    @Override // com.sonymobile.cinemapro.setting.UserSettings
    public void resetTempParameters() {
        this.mCurrentParameters.resetTempParameters();
    }

    @Override // com.sonymobile.cinemapro.setting.UserSettings
    public void setExtensionValue(UserSettingKey userSettingKey, ExtensionData extensionData) {
        getParameters().setExtensionValue(userSettingKey, extensionData);
    }

    @Override // com.sonymobile.cinemapro.setting.UserSettings
    public ExtensionData getExtensionValue(UserSettingKey userSettingKey) {
        return getParameters().getExtensionValue(userSettingKey);
    }
}
