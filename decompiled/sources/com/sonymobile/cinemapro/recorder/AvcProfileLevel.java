package com.sonymobile.cinemapro.recorder;

import com.sonyericsson.album.video.common.Constants;
import com.sonymobile.android.media.internal.SomcMediaRecorder;
import java.util.Comparator;
import java.util.List;
import kotlin.Metadata;
import kotlin.collections.CollectionsKt;
import kotlin.comparisons.ComparisonsKt;
import kotlin.enums.EnumEntries;
import kotlin.enums.EnumEntriesKt;
import kotlin.jvm.JvmStatic;
import kotlin.jvm.internal.DefaultConstructorMarker;

/* JADX INFO: compiled from: AvcProfileLevel.kt */
/* JADX INFO: loaded from: classes.dex */
@Metadata(m88d1 = {"\u0000\u0018\n\u0002\u0018\u0002\n\u0002\u0010\u0010\n\u0000\n\u0002\u0010\b\n\u0000\n\u0002\u0010\t\n\u0002\b\u0019\b\u0086\u0081\u0002\u0018\u0000 \u001d2\b\u0012\u0004\u0012\u00020\u00000\u0001:\u0001\u001dB'\b\u0002\u0012\u0006\u0010\u0002\u001a\u00020\u0003\u0012\u0006\u0010\u0004\u001a\u00020\u0005\u0012\u0006\u0010\u0006\u001a\u00020\u0003\u0012\u0006\u0010\u0007\u001a\u00020\u0003¢\u0006\u0002\u0010\bR\u000e\u0010\u0007\u001a\u00020\u0003X\u0082\u0004¢\u0006\u0002\n\u0000R\u000e\u0010\u0006\u001a\u00020\u0003X\u0082\u0004¢\u0006\u0002\n\u0000R\u000e\u0010\u0002\u001a\u00020\u0003X\u0082\u0004¢\u0006\u0002\n\u0000R\u000e\u0010\u0004\u001a\u00020\u0005X\u0082\u0004¢\u0006\u0002\n\u0000j\u0002\b\tj\u0002\b\nj\u0002\b\u000bj\u0002\b\fj\u0002\b\rj\u0002\b\u000ej\u0002\b\u000fj\u0002\b\u0010j\u0002\b\u0011j\u0002\b\u0012j\u0002\b\u0013j\u0002\b\u0014j\u0002\b\u0015j\u0002\b\u0016j\u0002\b\u0017j\u0002\b\u0018j\u0002\b\u0019j\u0002\b\u001aj\u0002\b\u001bj\u0002\b\u001c¨\u0006\u001e"}, m89d2 = {"Lcom/sonymobile/cinemapro/recorder/AvcProfileLevel;", "", "maxFrameSize", "", "maxFrameSizePerSec", "", "maxBitRate", "level", "(Ljava/lang/String;IIJII)V", "Level1", "Level1b", "Level11", "Level12", "Level13", "Level2", "Level21", "Level22", "Level3", "Level31", "Level32", "Level4", "Level41", "Level42", "Level5", "Level51", "Level52", "Level6", "Level61", "Level62", "Companion", "SomcCinemaPro_release"}, m90k = 1, m91mv = {1, 9, 0}, m93xi = 48)
public enum AvcProfileLevel {
    Level1(99, 1485, 64000, 1),
    Level1b(99, 1485, 128000, 2),
    Level11(396, 3000, SomcMediaRecorder.MAX_AUDIO_SAMPLING_RATE, 4),
    Level12(396, 6000, 384000, 8),
    Level13(396, 11880, 768000, 16),
    Level2(396, 11880, 2000000, 32),
    Level21(792, 19800, 4000000, 64),
    Level22(1620, 20250, 4000000, 128),
    Level3(1620, 40500, 10000000, 256),
    Level31(Constants.ONE_HOUR_IN_SEC, 108000, 14000000, 512),
    Level32(5120, 216000, 20000000, 1024),
    Level4(8192, 245760, 20000000, 2048),
    Level41(8192, 245760, 50000000, 4096),
    Level42(8704, 522240, 50000000, 8192),
    Level5(22080, 589824, 135000000, 16384),
    Level51(36864, 983040, 240000000, 32768),
    Level52(36864, 2073600, 240000000, 65536),
    Level6(139264, 4177920, 240000000, 131072),
    Level61(139264, 8355840, 480000000, 262144),
    Level62(139264, 16711680, 800000000, 524288);

    private final int level;
    private final int maxBitRate;
    private final int maxFrameSize;
    private final long maxFrameSizePerSec;
    private static final /* synthetic */ EnumEntries $ENTRIES = EnumEntriesKt.enumEntries(values());

    /* JADX INFO: renamed from: Companion, reason: from kotlin metadata */
    public static final Companion INSTANCE = new Companion(null);

    @JvmStatic
    public static final int getAvcProfileLevel(int i, int i2, int i3, double d, int i4) {
        return INSTANCE.getAvcProfileLevel(i, i2, i3, d, i4);
    }

    public static EnumEntries<AvcProfileLevel> getEntries() {
        return $ENTRIES;
    }

    AvcProfileLevel(int i, long j, int i2, int i3) {
        this.maxFrameSize = i;
        this.maxFrameSizePerSec = j;
        this.maxBitRate = i2;
        this.level = i3;
    }

    /* JADX INFO: compiled from: AvcProfileLevel.kt */
    @Metadata(m88d1 = {"\u0000\u001c\n\u0002\u0018\u0002\n\u0002\u0010\u0000\n\u0002\b\u0002\n\u0002\u0010\b\n\u0002\b\u0004\n\u0002\u0010\u0006\n\u0002\b\u0002\b\u0086\u0003\u0018\u00002\u00020\u0001B\u0007\b\u0002¢\u0006\u0002\u0010\u0002J0\u0010\u0003\u001a\u00020\u00042\u0006\u0010\u0005\u001a\u00020\u00042\u0006\u0010\u0006\u001a\u00020\u00042\u0006\u0010\u0007\u001a\u00020\u00042\u0006\u0010\b\u001a\u00020\t2\u0006\u0010\n\u001a\u00020\u0004H\u0007¨\u0006\u000b"}, m89d2 = {"Lcom/sonymobile/cinemapro/recorder/AvcProfileLevel$Companion;", "", "()V", "getAvcProfileLevel", "", "width", "height", "videoFps", "captureFps", "", "videoBitrate", "SomcCinemaPro_release"}, m90k = 1, m91mv = {1, 9, 0}, m93xi = 48)
    public static final class Companion {
        public /* synthetic */ Companion(DefaultConstructorMarker defaultConstructorMarker) {
            this();
        }

        private Companion() {
        }

        @JvmStatic
        public final int getAvcProfileLevel(int width, int height, int videoFps, double captureFps, int videoBitrate) {
            int i = (width * height) / 256;
            long j = ((long) i) * ((long) videoFps);
            int i2 = (int) (((double) videoBitrate) * (((double) videoFps) / captureFps));
            List<AvcProfileLevel> listSortedWith = CollectionsKt.sortedWith(AvcProfileLevel.getEntries(), new Comparator() { // from class: com.sonymobile.cinemapro.recorder.AvcProfileLevel$Companion$getAvcProfileLevel$$inlined$sortedBy$1
                /* JADX WARN: Multi-variable type inference failed */
                @Override // java.util.Comparator
                public final int compare(T t, T t2) {
                    return ComparisonsKt.compareValues(Integer.valueOf(((AvcProfileLevel) t).level), Integer.valueOf(((AvcProfileLevel) t2).level));
                }
            });
            int i3 = ((AvcProfileLevel) CollectionsKt.last(listSortedWith)).level;
            for (AvcProfileLevel avcProfileLevel : listSortedWith) {
                if (i <= avcProfileLevel.maxFrameSize) {
                    i3 = avcProfileLevel.level;
                    break;
                }
            }
            int i4 = ((AvcProfileLevel) CollectionsKt.last(listSortedWith)).level;
            for (AvcProfileLevel avcProfileLevel2 : listSortedWith) {
                if (j <= avcProfileLevel2.maxFrameSizePerSec) {
                    i4 = avcProfileLevel2.level;
                    break;
                }
            }
            int i5 = ((AvcProfileLevel) CollectionsKt.last(listSortedWith)).level;
            for (AvcProfileLevel avcProfileLevel3 : listSortedWith) {
                if (i2 <= avcProfileLevel3.maxBitRate) {
                    i5 = avcProfileLevel3.level;
                    break;
                }
            }
            return Math.max(i3, Math.max(i4, i5));
        }
    }
}
