package com.sonymobile.cinemapro.parameter;

import android.content.Context;
import com.sonymobile.cinemapro.configuration.parameters.CapturingMode;
import com.sonymobile.cinemapro.configuration.parameters.FocusMode;

/* JADX INFO: loaded from: classes.dex */
public abstract class MainParameters extends Parameters {
    public MainParameters(Context context, CapturingMode capturingMode, ModeIndependentParams modeIndependentParams) {
        super(capturingMode, context, modeIndependentParams);
    }

    @Override // com.sonymobile.cinemapro.parameter.Parameters
    public void updateFocusParameters() {
        ParameterUtil.applyCurrentValue(this.mCapturingModeParams.mFocusMode, FocusMode.getDefaultValue(this.capturingMode));
    }
}
