package com.sonyericsson.album.video.dependency;

import com.sonyericsson.album.common.util.dependency.Dependency;
import com.sonyericsson.album.common.util.dependency.DependencyDescriber;
import com.sonyericsson.album.video.dependency.dependencies.WfdPlaybackListenerDependency;

/* JADX INFO: loaded from: classes.dex */
public enum VideoPlayerDependency implements Dependency {
    WFD_PLAYBACK_LISTENER(WfdPlaybackListenerDependency.class, "WFD Playback listener", true);

    private final Class<? extends DependencyDescriber> mClass;
    private final String mDescription;
    private final boolean mIsProprietary;

    VideoPlayerDependency(Class cls, String str, boolean z) {
        this.mClass = cls;
        this.mDescription = str;
        this.mIsProprietary = z;
    }

    @Override // com.sonyericsson.album.common.util.dependency.Dependency
    public String getDescription() {
        return this.mDescription;
    }

    @Override // com.sonyericsson.album.common.util.dependency.Dependency
    public boolean isProprietary() {
        return this.mIsProprietary;
    }

    @Override // com.sonyericsson.album.common.util.dependency.Dependency
    public Class<? extends DependencyDescriber> getClz() {
        return this.mClass;
    }
}
