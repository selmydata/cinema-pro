package com.sonymobile.cinemapro.recorder;

import android.content.Context;
import android.os.Handler;
import com.sonymobile.cinemapro.common.util.CamLog;
import com.sonymobile.cinemapro.device.CameraActionSound;
import com.sonymobile.cinemapro.device.CameraParameters;
import com.sonymobile.cinemapro.recorder.defaultrecorder.DefaultRecorder;
import com.sonymobile.cinemapro.recorder.defaultrecorder.VanillaCameraRecorderController;
import com.sonymobile.cinemapro.recorder.utility.Accessor;

/* JADX INFO: loaded from: classes.dex */
public class RecorderFactory {
    private static long MIN_VIDEO_DURATION_MILLIS = 3000;

    public static class Parameters {
        private final boolean mIsShutterSoundOn;
        private final RecorderController.RecorderListener mListener;
        private final int mProgressNotificationIntervalMillis;
        private final String mVideoStabilizationMode;

        public Parameters(RecorderController.RecorderListener recorderListener, int i, boolean z, String str) {
            this.mListener = recorderListener;
            this.mProgressNotificationIntervalMillis = i;
            this.mIsShutterSoundOn = z;
            this.mVideoStabilizationMode = str;
        }
    }

    public static RecorderController create(Context context, Accessor<CameraActionSound> accessor, Handler handler, Parameters parameters, boolean z) {
        return createDefault(context, accessor, parameters.mListener, handler, parameters.mProgressNotificationIntervalMillis, z, parameters.mIsShutterSoundOn, parameters.mVideoStabilizationMode.equals(CameraParameters.VIDEO_STABILIZATION_MODE_ON_INTELLIGENT_ACTIVE));
    }

    private static RecorderController createDefault(Context context, Accessor<CameraActionSound> accessor, RecorderController.RecorderListener recorderListener, Handler handler, int i, boolean z, boolean z2, boolean z3) {
        CamLog.m77d("Create recorder : VanillaCameraRecorderController progress-interval:" + i + " useSOMCMediaRecorder:" + z + " shutter-sound:" + z2 + " intelligent-active:" + z3);
        return new VanillaCameraRecorderController(context, accessor, new DefaultRecorder(context, 2, z, z3), recorderListener, MIN_VIDEO_DURATION_MILLIS, handler, i, true, false, true, z2, z3);
    }
}
