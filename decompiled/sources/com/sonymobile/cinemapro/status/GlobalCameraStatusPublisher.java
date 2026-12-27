package com.sonymobile.cinemapro.status;

import android.content.Context;
import com.sonymobile.cinemapro.status.global.BuiltInCameraIds;
import com.sonymobile.cinemapro.status.global.CameraId;
import com.sonymobile.cinemapro.status.global.RemovableCameraClients;

/* JADX INFO: loaded from: classes.dex */
public class GlobalCameraStatusPublisher extends CameraStatusPublisher<GlobalCameraStatusValue> {
    public GlobalCameraStatusPublisher(Context context) {
        super(context);
    }

    @Override // com.sonymobile.cinemapro.status.CameraStatusPublisher
    public CameraStatusPublisher<GlobalCameraStatusValue> putDefaultAll() {
        put(new CameraId(0));
        put(new BuiltInCameraIds(BuiltInCameraIds.DEFAULT_VALUE));
        put(new RemovableCameraClients(0));
        return this;
    }
}
