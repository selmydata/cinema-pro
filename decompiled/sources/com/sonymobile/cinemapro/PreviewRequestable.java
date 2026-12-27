package com.sonymobile.cinemapro;

import android.graphics.Rect;
import com.sonymobile.cameracommon.evf.Evf;
import com.sonymobile.cinemapro.common.util.project.ProjectInfo;
import kotlin.Metadata;

/* JADX INFO: compiled from: PreviewRequestable.kt */
/* JADX INFO: loaded from: classes.dex */
@Metadata(m88d1 = {"\u0000\"\n\u0002\u0018\u0002\n\u0002\u0010\u0000\n\u0000\n\u0002\u0010\u0002\n\u0002\b\u0002\n\u0002\u0018\u0002\n\u0002\b\u0004\n\u0002\u0018\u0002\n\u0002\b\u0002\bf\u0018\u00002\u00020\u0001:\u0001\fJ\b\u0010\u0002\u001a\u00020\u0003H&J\u0010\u0010\u0004\u001a\u00020\u00032\u0006\u0010\u0005\u001a\u00020\u0006H&J\b\u0010\u0007\u001a\u00020\u0003H&J\b\u0010\b\u001a\u00020\u0003H&J\u0010\u0010\t\u001a\u00020\u00032\u0006\u0010\n\u001a\u00020\u000bH&¨\u0006\r"}, m89d2 = {"Lcom/sonymobile/cinemapro/PreviewRequestable;", "", "notifyOnEvfFinalized", "", "notifyOnEvfPrepared", "evf", "Lcom/sonymobile/cameracommon/evf/Evf;", "requestScaleDownAnimation", "requestScaleUpAnimation", "setPreviewRequestListener", "listener", "Lcom/sonymobile/cinemapro/PreviewRequestable$PreviewRequestListener;", "PreviewRequestListener", "SomcCinemaPro_release"}, m90k = 1, m91mv = {1, 9, 0}, m93xi = 48)
public interface PreviewRequestable {

    /* JADX INFO: compiled from: PreviewRequestable.kt */
    @Metadata(m88d1 = {"\u0000\"\n\u0002\u0018\u0002\n\u0002\u0010\u0000\n\u0000\n\u0002\u0010\u0002\n\u0002\b\u0004\n\u0002\u0018\u0002\n\u0002\b\u0003\n\u0002\u0018\u0002\n\u0002\b\u0003\bf\u0018\u00002\u00020\u0001J\b\u0010\u0002\u001a\u00020\u0003H&J\b\u0010\u0004\u001a\u00020\u0003H&J\b\u0010\u0005\u001a\u00020\u0003H&J\u0010\u0010\u0006\u001a\u00020\u00032\u0006\u0010\u0007\u001a\u00020\bH&J\b\u0010\t\u001a\u00020\u0003H&J\u0010\u0010\n\u001a\u00020\u00032\u0006\u0010\u000b\u001a\u00020\fH&J\b\u0010\r\u001a\u00020\u0003H&J\b\u0010\u000e\u001a\u00020\u0003H&¨\u0006\u000f"}, m89d2 = {"Lcom/sonymobile/cinemapro/PreviewRequestable$PreviewRequestListener;", "", "onCheckEvfPreparationRetryingRequested", "", "onHideBlackScreenRequested", "onHideSurfaceRequested", "onResizeEvfScopeRequested", "surfaceSize", "Landroid/graphics/Rect;", "onScaleDownAnimationRequested", "onScaleUpAnimationRequested", "projectInfo", "Lcom/sonymobile/cinemapro/common/util/project/ProjectInfo;", "onShowBlackScreenRequested", "onShowSurfaceRequested", "SomcCinemaPro_release"}, m90k = 1, m91mv = {1, 9, 0}, m93xi = 48)
    public interface PreviewRequestListener {
        void onCheckEvfPreparationRetryingRequested();

        void onHideBlackScreenRequested();

        void onHideSurfaceRequested();

        void onResizeEvfScopeRequested(Rect surfaceSize);

        void onScaleDownAnimationRequested();

        void onScaleUpAnimationRequested(ProjectInfo projectInfo);

        void onShowBlackScreenRequested();

        void onShowSurfaceRequested();
    }

    void notifyOnEvfFinalized();

    void notifyOnEvfPrepared(Evf evf);

    void requestScaleDownAnimation();

    void requestScaleUpAnimation();

    void setPreviewRequestListener(PreviewRequestListener listener);
}
