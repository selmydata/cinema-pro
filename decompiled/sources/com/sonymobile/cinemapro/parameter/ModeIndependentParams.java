package com.sonymobile.cinemapro.parameter;

import com.sonymobile.cinemapro.configuration.parameters.Lens;
import com.sonymobile.cinemapro.configuration.parameters.UserSettingValueHolder;
import java.util.ArrayList;
import java.util.List;

/* JADX INFO: loaded from: classes.dex */
public class ModeIndependentParams {
    public static final String TAG = "ModeIndependentParams";
    UserSettingValueHolder<Lens> mLens = new UserSettingValueHolder<>(Lens.getDefaultValue());

    public void init() {
        this.mLens.setOptions(Lens.getOptions());
    }

    public void clear() {
        this.mLens.setDefaultValue();
    }

    public List<UserSettingValueHolder<?>> values() {
        ArrayList arrayList = new ArrayList();
        arrayList.add(this.mLens);
        return arrayList;
    }

    public void setValues(ModeIndependentParams modeIndependentParams) {
        this.mLens.set((Lens) modeIndependentParams.mLens.get());
    }
}
