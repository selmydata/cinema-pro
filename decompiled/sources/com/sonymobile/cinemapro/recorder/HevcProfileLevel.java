package com.sonymobile.cinemapro.recorder;

import java.util.Comparator;
import java.util.List;
import kotlin.Metadata;
import kotlin.collections.CollectionsKt;
import kotlin.comparisons.ComparisonsKt;
import kotlin.enums.EnumEntries;
import kotlin.enums.EnumEntriesKt;
import kotlin.jvm.JvmStatic;
import kotlin.jvm.internal.DefaultConstructorMarker;

/* JADX INFO: compiled from: HevcProfileLevel.kt */
/* JADX INFO: loaded from: classes.dex */
@Metadata(m88d1 = {"\u0000\u0018\n\u0002\u0018\u0002\n\u0002\u0010\u0010\n\u0000\n\u0002\u0010\b\n\u0000\n\u0002\u0010\t\n\u0002\b\u0012\b\u0086\u0081\u0002\u0018\u0000 \u00162\b\u0012\u0004\u0012\u00020\u00000\u0001:\u0001\u0016B'\b\u0002\u0012\u0006\u0010\u0002\u001a\u00020\u0003\u0012\u0006\u0010\u0004\u001a\u00020\u0005\u0012\u0006\u0010\u0006\u001a\u00020\u0003\u0012\u0006\u0010\u0007\u001a\u00020\u0003¢\u0006\u0002\u0010\bR\u000e\u0010\u0007\u001a\u00020\u0003X\u0082\u0004¢\u0006\u0002\n\u0000R\u000e\u0010\u0006\u001a\u00020\u0003X\u0082\u0004¢\u0006\u0002\n\u0000R\u000e\u0010\u0002\u001a\u00020\u0003X\u0082\u0004¢\u0006\u0002\n\u0000R\u000e\u0010\u0004\u001a\u00020\u0005X\u0082\u0004¢\u0006\u0002\n\u0000j\u0002\b\tj\u0002\b\nj\u0002\b\u000bj\u0002\b\fj\u0002\b\rj\u0002\b\u000ej\u0002\b\u000fj\u0002\b\u0010j\u0002\b\u0011j\u0002\b\u0012j\u0002\b\u0013j\u0002\b\u0014j\u0002\b\u0015¨\u0006\u0017"}, m89d2 = {"Lcom/sonymobile/cinemapro/recorder/HevcProfileLevel;", "", "maxFrameSize", "", "maxFrameSizePerSec", "", "maxBitRate", "level", "(Ljava/lang/String;IIJII)V", "Level1", "Level2", "Level21", "Level3", "Level31", "Level4", "Level41", "Level5", "Level51", "Level52", "Level6", "Level61", "Level62", "Companion", "SomcCinemaPro_release"}, m90k = 1, m91mv = {1, 9, 0}, m93xi = 48)
public enum HevcProfileLevel {
    Level1(36864, 552960, 128000, 1),
    Level2(122880, 3686400, 1500000, 4),
    Level21(245760, 7372800, 3000000, 16),
    Level3(552960, 16588800, 6000000, 64),
    Level31(983040, 33177600, 10000000, 256),
    Level4(2228224, 66846720, 12000000, 1024),
    Level41(2228224, 133693440, 20000000, 4096),
    Level5(8912896, 267386880, 25000000, 16384),
    Level51(8912896, 534773760, 40000000, 65536),
    Level52(8912896, 1069547520, 60000000, 262144),
    Level6(35651586, 1069547520, 60000000, 1048576),
    Level61(35651586, 2139095040, 120000000, 4194304),
    Level62(35651586, 4278190080L, 240000000, 16777216);

    private final int level;
    private final int maxBitRate;
    private final int maxFrameSize;
    private final long maxFrameSizePerSec;
    private static final /* synthetic */ EnumEntries $ENTRIES = EnumEntriesKt.enumEntries(values());

    /* JADX INFO: renamed from: Companion, reason: from kotlin metadata */
    public static final Companion INSTANCE = new Companion(null);

    public static EnumEntries<HevcProfileLevel> getEntries() {
        return $ENTRIES;
    }

    @JvmStatic
    public static final int getHevcProfileLevel(int i, int i2, int i3, double d, int i4) {
        return INSTANCE.getHevcProfileLevel(i, i2, i3, d, i4);
    }

    HevcProfileLevel(int i, long j, int i2, int i3) {
        this.maxFrameSize = i;
        this.maxFrameSizePerSec = j;
        this.maxBitRate = i2;
        this.level = i3;
    }

    /* JADX INFO: compiled from: HevcProfileLevel.kt */
    @Metadata(m88d1 = {"\u0000\u001c\n\u0002\u0018\u0002\n\u0002\u0010\u0000\n\u0002\b\u0002\n\u0002\u0010\b\n\u0002\b\u0004\n\u0002\u0010\u0006\n\u0002\b\u0002\b\u0086\u0003\u0018\u00002\u00020\u0001B\u0007\b\u0002¢\u0006\u0002\u0010\u0002J0\u0010\u0003\u001a\u00020\u00042\u0006\u0010\u0005\u001a\u00020\u00042\u0006\u0010\u0006\u001a\u00020\u00042\u0006\u0010\u0007\u001a\u00020\u00042\u0006\u0010\b\u001a\u00020\t2\u0006\u0010\n\u001a\u00020\u0004H\u0007¨\u0006\u000b"}, m89d2 = {"Lcom/sonymobile/cinemapro/recorder/HevcProfileLevel$Companion;", "", "()V", "getHevcProfileLevel", "", "width", "height", "videoFps", "captureFps", "", "videoBitrate", "SomcCinemaPro_release"}, m90k = 1, m91mv = {1, 9, 0}, m93xi = 48)
    public static final class Companion {
        public /* synthetic */ Companion(DefaultConstructorMarker defaultConstructorMarker) {
            this();
        }

        private Companion() {
        }

        @JvmStatic
        public final int getHevcProfileLevel(int width, int height, int videoFps, double captureFps, int videoBitrate) {
            int i = width * height;
            long j = ((long) i) * ((long) videoFps);
            int i2 = (int) (((double) videoBitrate) * (((double) videoFps) / captureFps));
            List<HevcProfileLevel> listSortedWith = CollectionsKt.sortedWith(HevcProfileLevel.getEntries(), new Comparator() { // from class: com.sonymobile.cinemapro.recorder.HevcProfileLevel$Companion$getHevcProfileLevel$$inlined$sortedBy$1
                /* JADX WARN: Multi-variable type inference failed */
                @Override // java.util.Comparator
                public final int compare(T t, T t2) {
                    return ComparisonsKt.compareValues(Integer.valueOf(((HevcProfileLevel) t).level), Integer.valueOf(((HevcProfileLevel) t2).level));
                }
            });
            int i3 = ((HevcProfileLevel) CollectionsKt.last(listSortedWith)).level;
            for (HevcProfileLevel hevcProfileLevel : listSortedWith) {
                if (i <= hevcProfileLevel.maxFrameSize) {
                    i3 = hevcProfileLevel.level;
                    break;
                }
            }
            int i4 = ((HevcProfileLevel) CollectionsKt.last(listSortedWith)).level;
            for (HevcProfileLevel hevcProfileLevel2 : listSortedWith) {
                if (j <= hevcProfileLevel2.maxFrameSizePerSec) {
                    i4 = hevcProfileLevel2.level;
                    break;
                }
            }
            int i5 = ((HevcProfileLevel) CollectionsKt.last(listSortedWith)).level;
            for (HevcProfileLevel hevcProfileLevel3 : listSortedWith) {
                if (i2 <= hevcProfileLevel3.maxBitRate) {
                    i5 = hevcProfileLevel3.level;
                    break;
                }
            }
            return Math.max(i3, Math.max(i4, i5));
        }
    }
}
