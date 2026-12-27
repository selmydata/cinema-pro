package com.sonymobile.album.cinema.p003ui.project;

import com.sonymobile.cinemapro.common.util.project.MemoryCacheManager;
import kotlin.Metadata;
import kotlin.jvm.internal.Intrinsics;

/* JADX INFO: compiled from: ClipItemCaptureRate.kt */
/* JADX INFO: loaded from: classes.dex */
@Metadata(m88d1 = {"\u0000&\n\u0002\u0018\u0002\n\u0002\u0018\u0002\n\u0000\n\u0002\u0010\u000e\n\u0002\b\u0004\n\u0002\u0010\u000b\n\u0000\n\u0002\u0010\u0000\n\u0000\n\u0002\u0010\b\n\u0002\b\u0004\b\u0080\b\u0018\u0000 \u000f2\u00020\u0001:\u0001\u000fB\r\u0012\u0006\u0010\u0002\u001a\u00020\u0003¢\u0006\u0002\u0010\u0004J\t\u0010\u0005\u001a\u00020\u0003HÆ\u0003J\u0013\u0010\u0006\u001a\u00020\u00002\b\b\u0002\u0010\u0002\u001a\u00020\u0003HÆ\u0001J\u0013\u0010\u0007\u001a\u00020\b2\b\u0010\t\u001a\u0004\u0018\u00010\nHÖ\u0003J\t\u0010\u000b\u001a\u00020\fHÖ\u0001J\b\u0010\r\u001a\u00020\fH\u0016J\t\u0010\u000e\u001a\u00020\u0003HÖ\u0001R\u0010\u0010\u0002\u001a\u00020\u00038\u0006X\u0087\u0004¢\u0006\u0002\n\u0000¨\u0006\u0010"}, m89d2 = {"Lcom/sonymobile/album/cinema/ui/project/ClipItemCaptureRate;", "Lcom/sonymobile/cinemapro/common/util/project/MemoryCacheManager$Cacheable;", "captureRate", "", "(Ljava/lang/String;)V", "component1", "copy", "equals", "", "other", "", "hashCode", "", "size", "toString", "Companion", "archive_release"}, m90k = 1, m91mv = {1, 9, 0}, m93xi = 48)
public final /* data */ class ClipItemCaptureRate implements MemoryCacheManager.Cacheable {
    private static final int CACHE_SIZE = 1;
    public final String captureRate;

    public static /* synthetic */ ClipItemCaptureRate copy$default(ClipItemCaptureRate clipItemCaptureRate, String str, int i, Object obj) {
        if ((i & 1) != 0) {
            str = clipItemCaptureRate.captureRate;
        }
        return clipItemCaptureRate.copy(str);
    }

    /* JADX INFO: renamed from: component1, reason: from getter */
    public final String getCaptureRate() {
        return this.captureRate;
    }

    public final ClipItemCaptureRate copy(String captureRate) {
        Intrinsics.checkNotNullParameter(captureRate, "captureRate");
        return new ClipItemCaptureRate(captureRate);
    }

    public boolean equals(Object other) {
        if (this == other) {
            return true;
        }
        return (other instanceof ClipItemCaptureRate) && Intrinsics.areEqual(this.captureRate, ((ClipItemCaptureRate) other).captureRate);
    }

    public int hashCode() {
        return this.captureRate.hashCode();
    }

    @Override // com.sonymobile.cinemapro.common.util.project.MemoryCacheManager.Cacheable
    public int size() {
        return 1;
    }

    public String toString() {
        return "ClipItemCaptureRate(captureRate=" + this.captureRate + ")";
    }

    public ClipItemCaptureRate(String captureRate) {
        Intrinsics.checkNotNullParameter(captureRate, "captureRate");
        this.captureRate = captureRate;
    }
}
