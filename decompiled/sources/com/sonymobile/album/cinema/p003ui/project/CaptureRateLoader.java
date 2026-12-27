package com.sonymobile.album.cinema.p003ui.project;

import android.content.Context;
import android.media.MediaMetadataRetriever;
import com.sonymobile.album.cinema.common.app.LazyLoader;
import com.sonymobile.cinemapro.common.util.CamLog;
import java.io.IOException;
import kotlin.Metadata;
import kotlin.jvm.internal.Intrinsics;

/* JADX INFO: compiled from: CaptureRateLoader.kt */
/* JADX INFO: loaded from: classes.dex */
@Metadata(m88d1 = {"\u0000\u0016\n\u0002\u0018\u0002\n\u0002\u0018\u0002\n\u0002\u0018\u0002\n\u0000\n\u0002\u0018\u0002\n\u0002\b\u0004\b\u0000\u0018\u00002\b\u0012\u0004\u0012\u00020\u00020\u0001B\u0015\u0012\u0006\u0010\u0003\u001a\u00020\u0004\u0012\u0006\u0010\u0005\u001a\u00020\u0002¢\u0006\u0002\u0010\u0006J\b\u0010\u0007\u001a\u00020\u0002H\u0014R\u000e\u0010\u0005\u001a\u00020\u0002X\u0082\u0004¢\u0006\u0002\n\u0000¨\u0006\b"}, m89d2 = {"Lcom/sonymobile/album/cinema/ui/project/CaptureRateLoader;", "Lcom/sonymobile/album/cinema/common/app/LazyLoader;", "Lcom/sonymobile/album/cinema/ui/project/ClipItem;", "context", "Landroid/content/Context;", "item", "(Landroid/content/Context;Lcom/sonymobile/album/cinema/ui/project/ClipItem;)V", "doInBackground", "archive_release"}, m90k = 1, m91mv = {1, 9, 0}, m93xi = 48)
public final class CaptureRateLoader extends LazyLoader<ClipItem> {
    private final ClipItem item;

    /* JADX WARN: 'super' call moved to the top of the method (can break code semantics) */
    public CaptureRateLoader(Context context, ClipItem item) {
        super(context);
        Intrinsics.checkNotNullParameter(context, "context");
        Intrinsics.checkNotNullParameter(item, "item");
        this.item = item;
    }

    /* JADX INFO: Access modifiers changed from: protected */
    /* JADX WARN: Can't rename method to resolve collision */
    @Override // com.sonymobile.album.cinema.common.app.LazyLoader
    public ClipItem doInBackground() throws IOException {
        MediaMetadataRetriever mediaMetadataRetriever = new MediaMetadataRetriever();
        try {
            mediaMetadataRetriever.setDataSource(getContext(), this.item.uri);
        } catch (IllegalArgumentException unused) {
            if (CamLog.DEBUG) {
                CamLog.m77d("Uri is invalid. [Path=" + this.item.uri.getPath() + "]");
            }
        } catch (RuntimeException e) {
            CamLog.m76d("Given file is not video file.", e);
        }
        String strExtractMetadata = mediaMetadataRetriever.extractMetadata(25);
        if (strExtractMetadata != null) {
            this.item.captureRate = strExtractMetadata;
        }
        mediaMetadataRetriever.release();
        return this.item;
    }
}
