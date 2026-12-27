package com.sonymobile.cinemapro.recorder.defaultrecorder;

import android.content.Context;
import android.os.Handler;
import com.sonymobile.cinemapro.common.util.CamLog;
import com.sonymobile.cinemapro.device.CameraActionSound;
import com.sonymobile.cinemapro.recorder.RecorderController;
import com.sonymobile.cinemapro.recorder.RecorderInterface;
import com.sonymobile.cinemapro.recorder.RecorderParameters;
import com.sonymobile.cinemapro.recorder.utility.Accessor;
import java.util.concurrent.TimeoutException;

/* JADX INFO: loaded from: classes.dex */
public class VanillaCameraRecorderController extends BaseRecorderController {
    private static final boolean TRACE = true;

    private static void trace(String str) {
        CamLog.m77d(str);
    }

    public VanillaCameraRecorderController(Context context, Accessor<CameraActionSound> accessor, RecorderInterface recorderInterface, RecorderController.RecorderListener recorderListener, long j, Handler handler, int i, boolean z, boolean z2, boolean z3, boolean z4, boolean z5) {
        super(context, accessor, recorderInterface, handler, recorderListener, j, i, z, z2, z3, z4);
        trace("VanillaCameraRecorderController() E");
        if (z5) {
            disableAdjustRecordingTimeByRecorderNotification();
        }
        trace("VanillaCameraRecorderController() X");
    }

    @Override // com.sonymobile.cinemapro.recorder.defaultrecorder.BaseRecorderController
    protected boolean prepareInternal(RecorderParameters recorderParameters) {
        trace("prepareInternal() E");
        if (!super.prepareInternal(recorderParameters)) {
            trace("prepareInternal() X failed");
            return false;
        }
        trace("prepareInternal() X");
        return true;
    }

    @Override // com.sonymobile.cinemapro.recorder.defaultrecorder.BaseRecorderController
    protected boolean startInternal() throws TimeoutException {
        trace("startInternal() E");
        if (!startRecorder()) {
            trace("startInternal() X failed");
            return false;
        }
        trace("startInternal() X");
        return true;
    }

    protected boolean startRecorder() {
        try {
            return super.startInternal();
        } catch (TimeoutException e) {
            if (CamLog.DEBUG) {
                throw new RuntimeException(e);
            }
            notifyError();
            return false;
        }
    }

    @Override // com.sonymobile.cinemapro.recorder.defaultrecorder.BaseRecorderController
    protected boolean stopInternal() {
        trace("stopInternal() E");
        if (!super.stopInternal()) {
            trace("stopInternal() X failed");
            return false;
        }
        trace("stopInternal() X");
        return true;
    }
}
