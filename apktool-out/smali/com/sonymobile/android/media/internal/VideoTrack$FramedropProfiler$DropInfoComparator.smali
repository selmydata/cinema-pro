.class Lcom/sonymobile/android/media/internal/VideoTrack$FramedropProfiler$DropInfoComparator;
.super Ljava/lang/Object;
.source "VideoTrack.java"

# interfaces
.implements Ljava/util/Comparator;


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/sonymobile/android/media/internal/VideoTrack$FramedropProfiler;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x8
    name = "DropInfoComparator"
.end annotation

.annotation system Ldalvik/annotation/Signature;
    value = {
        "Ljava/lang/Object;",
        "Ljava/util/Comparator<",
        "Lcom/sonymobile/android/media/internal/VideoTrack$FramedropProfiler$DropInfo;",
        ">;"
    }
.end annotation


# direct methods
.method constructor <init>()V
    .locals 0

    .line 714
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public compare(Lcom/sonymobile/android/media/internal/VideoTrack$FramedropProfiler$DropInfo;Lcom/sonymobile/android/media/internal/VideoTrack$FramedropProfiler$DropInfo;)I
    .locals 2

    .line 717
    invoke-static {p1}, Lcom/sonymobile/android/media/internal/VideoTrack$FramedropProfiler$DropInfo;->-$$Nest$fgetdurationNanos(Lcom/sonymobile/android/media/internal/VideoTrack$FramedropProfiler$DropInfo;)J

    move-result-wide p0

    invoke-static {p2}, Lcom/sonymobile/android/media/internal/VideoTrack$FramedropProfiler$DropInfo;->-$$Nest$fgetdurationNanos(Lcom/sonymobile/android/media/internal/VideoTrack$FramedropProfiler$DropInfo;)J

    move-result-wide v0

    sub-long/2addr p0, v0

    long-to-int p0, p0

    return p0
.end method

.method public bridge synthetic compare(Ljava/lang/Object;Ljava/lang/Object;)I
    .locals 0

    .line 714
    check-cast p1, Lcom/sonymobile/android/media/internal/VideoTrack$FramedropProfiler$DropInfo;

    check-cast p2, Lcom/sonymobile/android/media/internal/VideoTrack$FramedropProfiler$DropInfo;

    invoke-virtual {p0, p1, p2}, Lcom/sonymobile/android/media/internal/VideoTrack$FramedropProfiler$DropInfoComparator;->compare(Lcom/sonymobile/android/media/internal/VideoTrack$FramedropProfiler$DropInfo;Lcom/sonymobile/android/media/internal/VideoTrack$FramedropProfiler$DropInfo;)I

    move-result p0

    return p0
.end method
