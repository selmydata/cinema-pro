.class public Lcom/sonymobile/cinemapro/research/ResearchUtil;
.super Ljava/lang/Object;
.source "ResearchUtil.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/sonymobile/cinemapro/research/ResearchUtil$SendThermalEventTask;,
        Lcom/sonymobile/cinemapro/research/ResearchUtil$SendRecordingEventTask;,
        Lcom/sonymobile/cinemapro/research/ResearchUtil$SendGrabEventTask;,
        Lcom/sonymobile/cinemapro/research/ResearchUtil$SendEventChangedSettingTask;,
        Lcom/sonymobile/cinemapro/research/ResearchUtil$SendCreateProjectEventTask;,
        Lcom/sonymobile/cinemapro/research/ResearchUtil$BasisAndChange;,
        Lcom/sonymobile/cinemapro/research/ResearchUtil$sendAwbLockEventTask;,
        Lcom/sonymobile/cinemapro/research/ResearchUtil$sendAutoPowerOffEventTask;,
        Lcom/sonymobile/cinemapro/research/ResearchUtil$SetFramedropProfilerTask;,
        Lcom/sonymobile/cinemapro/research/ResearchUtil$sendCalibrationFinishEventTask;,
        Lcom/sonymobile/cinemapro/research/ResearchUtil$sendSetCwbEventTask;,
        Lcom/sonymobile/cinemapro/research/ResearchUtil$sendChangeAbGmEventTask;,
        Lcom/sonymobile/cinemapro/research/ResearchUtil$sendResetAbGmEventTask;,
        Lcom/sonymobile/cinemapro/research/ResearchUtil$sendDialogClosedEventTask;,
        Lcom/sonymobile/cinemapro/research/ResearchUtil$sendFocusChangedEventTask;,
        Lcom/sonymobile/cinemapro/research/ResearchUtil$sendMemoryEventTask;
    }
.end annotation


# static fields
.field public static final TAG:Ljava/lang/String; = "ResearchUtil"

.field private static final sInstance:Lcom/sonymobile/cinemapro/research/ResearchUtil;


# instance fields
.field private final mAdditionalSettingsVideo:Ljava/util/Map;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/Map<",
            "Ljava/lang/String;",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation
.end field

.field private final mAllSettingsVideo:Ljava/util/Map;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/Map<",
            "Lcom/sonymobile/cinemapro/configuration/UserSettingKey;",
            "Lcom/sonymobile/cinemapro/configuration/parameters/UserSettingValue;",
            ">;"
        }
    .end annotation
.end field

.field private mAutoPowerOffWarning:Z

.field private mAutoShutterSpeed:Z

.field private mBackWorker:Ljava/util/concurrent/ExecutorService;

.field private mCaptureTrigger:Ljava/lang/String;

.field private mChangeAbGm:Z

.field private mCreateProjectStatus:Z

.field private mCurrentFocusRangeIntValue:I

.field private mDropInfoForFramedrop:Ljava/lang/String;

.field private mHistogramForFramedrop:Ljava/lang/String;

.field private mIsDialogShown:Z

.field private mIsExternalMic:Z

.field private mIsRecording:Z

.field private mLock:Z

.field private mMark:Z

.field private mMeteredManual:Ljava/lang/String;

.field private mPullFocusTimes:I

.field private mWindNoiseReduction:Ljava/lang/String;

.field private mZoomRatio:F

.field private mZoomTimes:I


# direct methods
.method static bridge synthetic -$$Nest$fgetmIsRecording(Lcom/sonymobile/cinemapro/research/ResearchUtil;)Z
    .locals 0

    iget-boolean p0, p0, Lcom/sonymobile/cinemapro/research/ResearchUtil;->mIsRecording:Z

    return p0
.end method

.method static bridge synthetic -$$Nest$mconvertAbValue(Lcom/sonymobile/cinemapro/research/ResearchUtil;[F)Ljava/lang/String;
    .locals 0

    invoke-direct {p0, p1}, Lcom/sonymobile/cinemapro/research/ResearchUtil;->convertAbValue([F)Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method

.method static bridge synthetic -$$Nest$mconvertGmValue(Lcom/sonymobile/cinemapro/research/ResearchUtil;[F)Ljava/lang/String;
    .locals 0

    invoke-direct {p0, p1}, Lcom/sonymobile/cinemapro/research/ResearchUtil;->convertGmValue([F)Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method

.method static bridge synthetic -$$Nest$mgetAllEnvironmentMapString(Lcom/sonymobile/cinemapro/research/ResearchUtil;ILcom/sonymobile/cinemapro/research/parameters/Event$StopOperation;)Ljava/util/Map;
    .locals 0

    invoke-direct {p0, p1, p2}, Lcom/sonymobile/cinemapro/research/ResearchUtil;->getAllEnvironmentMapString(ILcom/sonymobile/cinemapro/research/parameters/Event$StopOperation;)Ljava/util/Map;

    move-result-object p0

    return-object p0
.end method

.method static constructor <clinit>()V
    .locals 1

    .line 56
    new-instance v0, Lcom/sonymobile/cinemapro/research/ResearchUtil;

    invoke-direct {v0}, Lcom/sonymobile/cinemapro/research/ResearchUtil;-><init>()V

    sput-object v0, Lcom/sonymobile/cinemapro/research/ResearchUtil;->sInstance:Lcom/sonymobile/cinemapro/research/ResearchUtil;

    return-void
.end method

.method private constructor <init>()V
    .locals 1

    .line 79
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 58
    new-instance v0, Landroid/util/ArrayMap;

    invoke-direct {v0}, Landroid/util/ArrayMap;-><init>()V

    iput-object v0, p0, Lcom/sonymobile/cinemapro/research/ResearchUtil;->mAllSettingsVideo:Ljava/util/Map;

    .line 61
    new-instance v0, Landroid/util/ArrayMap;

    invoke-direct {v0}, Landroid/util/ArrayMap;-><init>()V

    iput-object v0, p0, Lcom/sonymobile/cinemapro/research/ResearchUtil;->mAdditionalSettingsVideo:Ljava/util/Map;

    const/4 v0, 0x0

    .line 65
    iput-object v0, p0, Lcom/sonymobile/cinemapro/research/ResearchUtil;->mBackWorker:Ljava/util/concurrent/ExecutorService;

    .line 67
    sget-object v0, Lcom/sonymobile/cinemapro/configuration/parameters/FocusRange;->MF:Lcom/sonymobile/cinemapro/configuration/parameters/FocusRange;

    invoke-virtual {v0}, Lcom/sonymobile/cinemapro/configuration/parameters/FocusRange;->getInitialIntValue()I

    move-result v0

    iput v0, p0, Lcom/sonymobile/cinemapro/research/ResearchUtil;->mCurrentFocusRangeIntValue:I

    const/4 v0, 0x0

    .line 69
    iput-boolean v0, p0, Lcom/sonymobile/cinemapro/research/ResearchUtil;->mIsDialogShown:Z

    .line 71
    iput-boolean v0, p0, Lcom/sonymobile/cinemapro/research/ResearchUtil;->mIsRecording:Z

    .line 73
    iput-boolean v0, p0, Lcom/sonymobile/cinemapro/research/ResearchUtil;->mIsExternalMic:Z

    .line 75
    const-string v0, ""

    iput-object v0, p0, Lcom/sonymobile/cinemapro/research/ResearchUtil;->mCaptureTrigger:Ljava/lang/String;

    const/4 v0, 0x0

    .line 77
    iput v0, p0, Lcom/sonymobile/cinemapro/research/ResearchUtil;->mZoomRatio:F

    .line 1214
    sget-object v0, Lcom/sonymobile/cinemapro/configuration/parameters/MeteredManual;->ON:Lcom/sonymobile/cinemapro/configuration/parameters/MeteredManual;

    invoke-virtual {v0}, Lcom/sonymobile/cinemapro/configuration/parameters/MeteredManual;->toString()Ljava/lang/String;

    move-result-object v0

    iput-object v0, p0, Lcom/sonymobile/cinemapro/research/ResearchUtil;->mMeteredManual:Ljava/lang/String;

    return-void
.end method

.method private convertAbValue([F)Ljava/lang/String;
    .locals 3

    const/4 p0, 0x0

    .line 1057
    aget p0, p1, p0

    const/4 p1, 0x0

    cmpg-float v0, p0, p1

    const-string v1, "_"

    const-string v2, "."

    if-gez v0, :cond_0

    .line 1059
    invoke-static {p0}, Ljava/lang/Math;->abs(F)F

    move-result p0

    invoke-static {p0}, Ljava/lang/Float;->toString(F)Ljava/lang/String;

    move-result-object p0

    .line 1060
    invoke-virtual {p0, v2, v1}, Ljava/lang/String;->replace(Ljava/lang/CharSequence;Ljava/lang/CharSequence;)Ljava/lang/String;

    move-result-object p0

    .line 1058
    const-string p1, "B"

    invoke-virtual {p1, p0}, Ljava/lang/String;->concat(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p0

    goto :goto_0

    :cond_0
    cmpl-float p1, p0, p1

    if-lez p1, :cond_1

    .line 1063
    invoke-static {p0}, Ljava/lang/Math;->abs(F)F

    move-result p0

    invoke-static {p0}, Ljava/lang/Float;->toString(F)Ljava/lang/String;

    move-result-object p0

    .line 1064
    invoke-virtual {p0, v2, v1}, Ljava/lang/String;->replace(Ljava/lang/CharSequence;Ljava/lang/CharSequence;)Ljava/lang/String;

    move-result-object p0

    .line 1062
    const-string p1, "A"

    invoke-virtual {p1, p0}, Ljava/lang/String;->concat(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p0

    goto :goto_0

    .line 1066
    :cond_1
    invoke-static {p0}, Ljava/lang/Math;->abs(F)F

    move-result p0

    float-to-int p0, p0

    invoke-static {p0}, Ljava/lang/Integer;->toString(I)Ljava/lang/String;

    move-result-object p0

    :goto_0
    return-object p0
.end method

.method private convertGmValue([F)Ljava/lang/String;
    .locals 3

    const/4 p0, 0x1

    .line 1074
    aget p0, p1, p0

    const/4 p1, 0x0

    cmpg-float v0, p0, p1

    const-string v1, "_"

    const-string v2, "."

    if-gez v0, :cond_0

    .line 1076
    invoke-static {p0}, Ljava/lang/Math;->abs(F)F

    move-result p0

    invoke-static {p0}, Ljava/lang/Float;->toString(F)Ljava/lang/String;

    move-result-object p0

    .line 1077
    invoke-virtual {p0, v2, v1}, Ljava/lang/String;->replace(Ljava/lang/CharSequence;Ljava/lang/CharSequence;)Ljava/lang/String;

    move-result-object p0

    .line 1075
    const-string p1, "G"

    invoke-virtual {p1, p0}, Ljava/lang/String;->concat(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p0

    goto :goto_0

    :cond_0
    cmpl-float p1, p0, p1

    if-lez p1, :cond_1

    .line 1080
    invoke-static {p0}, Ljava/lang/Math;->abs(F)F

    move-result p0

    invoke-static {p0}, Ljava/lang/Float;->toString(F)Ljava/lang/String;

    move-result-object p0

    .line 1081
    invoke-virtual {p0, v2, v1}, Ljava/lang/String;->replace(Ljava/lang/CharSequence;Ljava/lang/CharSequence;)Ljava/lang/String;

    move-result-object p0

    .line 1079
    const-string p1, "M"

    invoke-virtual {p1, p0}, Ljava/lang/String;->concat(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p0

    goto :goto_0

    .line 1083
    :cond_1
    invoke-static {p0}, Ljava/lang/Math;->abs(F)F

    move-result p0

    float-to-int p0, p0

    invoke-static {p0}, Ljava/lang/Integer;->toString(I)Ljava/lang/String;

    move-result-object p0

    :goto_0
    return-object p0
.end method

.method private convertLens(Ljava/lang/String;)Ljava/lang/String;
    .locals 2

    .line 495
    invoke-virtual {p1}, Ljava/lang/String;->hashCode()I

    move-result p0

    const/4 v0, 0x2

    const/4 v1, 0x1

    packed-switch p0, :pswitch_data_0

    goto :goto_0

    :pswitch_0
    const-string p0, "LENS_4"

    invoke-virtual {p1, p0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p0

    if-eqz p0, :cond_0

    move p0, v0

    goto :goto_1

    :pswitch_1
    const-string p0, "LENS_3"

    invoke-virtual {p1, p0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p0

    if-eqz p0, :cond_0

    move p0, v1

    goto :goto_1

    :pswitch_2
    const-string p0, "LENS_2"

    invoke-virtual {p1, p0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p0

    if-eqz p0, :cond_0

    const/4 p0, 0x0

    goto :goto_1

    :pswitch_3
    const-string p0, "LENS_1"

    invoke-virtual {p1, p0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p0

    if-eqz p0, :cond_0

    const/4 p0, 0x3

    goto :goto_1

    :cond_0
    :goto_0
    const/4 p0, -0x1

    :goto_1
    if-eqz p0, :cond_3

    if-eq p0, v1, :cond_2

    if-eq p0, v0, :cond_1

    .line 504
    const-string p0, "LENS_WIDE"

    return-object p0

    .line 501
    :cond_1
    const-string p0, "LENS_TELE_PERI"

    return-object p0

    .line 499
    :cond_2
    const-string p0, "LENS_ULTRA_WIDE"

    return-object p0

    .line 497
    :cond_3
    const-string p0, "LENS_TELE"

    return-object p0

    nop

    :pswitch_data_0
    .packed-switch -0x7a5ea2d0
        :pswitch_3
        :pswitch_2
        :pswitch_1
        :pswitch_0
    .end packed-switch
.end method

.method private getAdditionalSettingsMap()Ljava/util/Map;
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Ljava/util/Map<",
            "Ljava/lang/String;",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation

    .line 579
    iget-object p0, p0, Lcom/sonymobile/cinemapro/research/ResearchUtil;->mAdditionalSettingsVideo:Ljava/util/Map;

    return-object p0
.end method

.method private getAllEnvironmentMapString(ILcom/sonymobile/cinemapro/research/parameters/Event$StopOperation;)Ljava/util/Map;
    .locals 2
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(I",
            "Lcom/sonymobile/cinemapro/research/parameters/Event$StopOperation;",
            ")",
            "Ljava/util/Map<",
            "Ljava/lang/String;",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation

    .line 647
    new-instance v0, Landroid/util/ArrayMap;

    invoke-direct {v0}, Landroid/util/ArrayMap;-><init>()V

    .line 648
    const-string v1, "rec_time"

    invoke-static {p1}, Ljava/lang/String;->valueOf(I)Ljava/lang/String;

    move-result-object p1

    invoke-interface {v0, v1, p1}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 649
    const-string p1, "stop_factor"

    invoke-virtual {p2}, Lcom/sonymobile/cinemapro/research/parameters/Event$StopOperation;->toString()Ljava/lang/String;

    move-result-object p2

    invoke-interface {v0, p1, p2}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 650
    iget-boolean p1, p0, Lcom/sonymobile/cinemapro/research/ResearchUtil;->mLock:Z

    const-string p2, "awb_lock"

    if-eqz p1, :cond_0

    .line 651
    const-string p1, "ON"

    invoke-interface {v0, p2, p1}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    goto :goto_0

    .line 653
    :cond_0
    const-string p1, "OFF"

    invoke-interface {v0, p2, p1}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 656
    :goto_0
    iget-boolean p1, p0, Lcom/sonymobile/cinemapro/research/ResearchUtil;->mMark:Z

    const-string p2, "is_favorite"

    if-eqz p1, :cond_1

    .line 657
    const-string p1, "TRUE"

    invoke-interface {v0, p2, p1}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    goto :goto_1

    .line 659
    :cond_1
    const-string p1, "FALSE"

    invoke-interface {v0, p2, p1}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    :goto_1
    const/4 p1, 0x0

    .line 661
    invoke-virtual {p0, p1}, Lcom/sonymobile/cinemapro/research/ResearchUtil;->updateMarkInFlag(Z)V

    .line 662
    iget p1, p0, Lcom/sonymobile/cinemapro/research/ResearchUtil;->mPullFocusTimes:I

    invoke-static {p1}, Ljava/lang/Integer;->toString(I)Ljava/lang/String;

    move-result-object p1

    const-string p2, "pull_focus"

    invoke-interface {v0, p2, p1}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 663
    invoke-virtual {p0}, Lcom/sonymobile/cinemapro/research/ResearchUtil;->clearPullFocusTimes()V

    .line 664
    iget-object p1, p0, Lcom/sonymobile/cinemapro/research/ResearchUtil;->mHistogramForFramedrop:Ljava/lang/String;

    if-eqz p1, :cond_2

    .line 665
    const-string p2, "frame_statistics.histogram"

    invoke-interface {v0, p2, p1}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 666
    invoke-virtual {p0}, Lcom/sonymobile/cinemapro/research/ResearchUtil;->clearHistogramForFramedrop()V

    .line 668
    :cond_2
    iget-object p1, p0, Lcom/sonymobile/cinemapro/research/ResearchUtil;->mDropInfoForFramedrop:Ljava/lang/String;

    if-eqz p1, :cond_3

    .line 669
    const-string p2, "frame_statistics.long_frames"

    invoke-interface {v0, p2, p1}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 670
    invoke-virtual {p0}, Lcom/sonymobile/cinemapro/research/ResearchUtil;->clearDropInfoForFramedrop()V

    .line 672
    :cond_3
    iget-boolean p1, p0, Lcom/sonymobile/cinemapro/research/ResearchUtil;->mIsDialogShown:Z

    invoke-static {p1}, Ljava/lang/String;->valueOf(Z)Ljava/lang/String;

    move-result-object p1

    const-string p2, "is_dialog_shown"

    invoke-interface {v0, p2, p1}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 673
    const-string p1, "capture_trigger"

    iget-object p2, p0, Lcom/sonymobile/cinemapro/research/ResearchUtil;->mCaptureTrigger:Ljava/lang/String;

    invoke-interface {v0, p1, p2}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 674
    sget-object p1, Ljava/util/Locale;->US:Ljava/util/Locale;

    iget p2, p0, Lcom/sonymobile/cinemapro/research/ResearchUtil;->mZoomRatio:F

    invoke-static {p2}, Ljava/lang/Float;->valueOf(F)Ljava/lang/Float;

    move-result-object p2

    filled-new-array {p2}, [Ljava/lang/Object;

    move-result-object p2

    const-string v1, "%.2f"

    invoke-static {p1, v1, p2}, Ljava/lang/String;->format(Ljava/util/Locale;Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object p1

    const-string p2, "zoom"

    invoke-interface {v0, p2, p1}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 675
    iget p1, p0, Lcom/sonymobile/cinemapro/research/ResearchUtil;->mZoomTimes:I

    invoke-static {p1}, Ljava/lang/String;->valueOf(I)Ljava/lang/String;

    move-result-object p1

    const-string p2, "zoom_times"

    invoke-interface {v0, p2, p1}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 676
    invoke-virtual {p0}, Lcom/sonymobile/cinemapro/research/ResearchUtil;->clearZoomTimes()V

    return-object v0
.end method

.method private getAllSettingsMap()Ljava/util/Map;
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Ljava/util/Map<",
            "Lcom/sonymobile/cinemapro/configuration/UserSettingKey;",
            "Lcom/sonymobile/cinemapro/configuration/parameters/UserSettingValue;",
            ">;"
        }
    .end annotation

    .line 575
    iget-object p0, p0, Lcom/sonymobile/cinemapro/research/ResearchUtil;->mAllSettingsVideo:Ljava/util/Map;

    return-object p0
.end method

.method private getAllSettingsMapString()Ljava/util/Map;
    .locals 7
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Ljava/util/Map<",
            "Ljava/lang/String;",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation

    .line 593
    new-instance v0, Landroid/util/ArrayMap;

    invoke-direct {v0}, Landroid/util/ArrayMap;-><init>()V

    .line 595
    invoke-direct {p0}, Lcom/sonymobile/cinemapro/research/ResearchUtil;->getAllSettingsMap()Ljava/util/Map;

    move-result-object v1

    .line 596
    invoke-direct {p0}, Lcom/sonymobile/cinemapro/research/ResearchUtil;->getAdditionalSettingsMap()Ljava/util/Map;

    move-result-object v2

    if-eqz v1, :cond_1

    .line 598
    invoke-interface {v1}, Ljava/util/Map;->entrySet()Ljava/util/Set;

    move-result-object v1

    invoke-interface {v1}, Ljava/util/Set;->iterator()Ljava/util/Iterator;

    move-result-object v1

    :goto_0
    invoke-interface {v1}, Ljava/util/Iterator;->hasNext()Z

    move-result v3

    if-eqz v3, :cond_1

    invoke-interface {v1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Ljava/util/Map$Entry;

    .line 599
    invoke-interface {v3}, Ljava/util/Map$Entry;->getKey()Ljava/lang/Object;

    move-result-object v4

    check-cast v4, Lcom/sonymobile/cinemapro/configuration/UserSettingKey;

    invoke-virtual {v4}, Lcom/sonymobile/cinemapro/configuration/UserSettingKey;->toString()Ljava/lang/String;

    move-result-object v4

    .line 600
    invoke-interface {v3}, Ljava/util/Map$Entry;->getValue()Ljava/lang/Object;

    move-result-object v5

    check-cast v5, Lcom/sonymobile/cinemapro/configuration/parameters/UserSettingValue;

    invoke-virtual {v5}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object v5

    .line 601
    invoke-interface {v3}, Ljava/util/Map$Entry;->getValue()Ljava/lang/Object;

    move-result-object v3

    sget-object v6, Lcom/sonymobile/cinemapro/configuration/parameters/FocusRange;->MF:Lcom/sonymobile/cinemapro/configuration/parameters/FocusRange;

    if-ne v3, v6, :cond_0

    .line 602
    iget v3, p0, Lcom/sonymobile/cinemapro/research/ResearchUtil;->mCurrentFocusRangeIntValue:I

    invoke-static {v3}, Ljava/lang/String;->valueOf(I)Ljava/lang/String;

    move-result-object v3

    invoke-interface {v0, v4, v3}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    goto :goto_0

    .line 604
    :cond_0
    invoke-interface {v0, v4, v5}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    goto :goto_0

    .line 610
    :cond_1
    invoke-static {}, Lcom/sonymobile/cinemapro/recorder/AudioDeviceManager;->getInstance()Lcom/sonymobile/cinemapro/recorder/AudioDeviceManager;

    move-result-object v1

    invoke-virtual {v1}, Lcom/sonymobile/cinemapro/recorder/AudioDeviceManager;->getAudioLevel()Lcom/sonymobile/cinemapro/setting/parameters/AudioLevel;

    move-result-object v1

    invoke-virtual {v1}, Lcom/sonymobile/cinemapro/setting/parameters/AudioLevel;->toString()Ljava/lang/String;

    move-result-object v1

    .line 609
    const-string v3, "audio_level"

    invoke-interface {v0, v3, v1}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 611
    invoke-static {}, Lcom/sonymobile/cinemapro/setting/CinemaSettings;->getInstance()Lcom/sonymobile/cinemapro/setting/CinemaSettings;

    move-result-object v1

    sget-object v3, Lcom/sonymobile/cinemapro/setting/CinemaSettingKeys;->KEY_FOCUS_LABEL_ENABLED:Lcom/sonymobile/cinemapro/setting/CinemaSettingKeys$Key;

    invoke-virtual {v1, v3}, Lcom/sonymobile/cinemapro/setting/CinemaSettings;->get(Lcom/sonymobile/cinemapro/setting/CinemaSettingKeys$Key;)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Ljava/lang/Boolean;

    invoke-virtual {v1}, Ljava/lang/Boolean;->booleanValue()Z

    move-result v1

    if-eqz v1, :cond_2

    .line 612
    const-string v1, "On"

    goto :goto_1

    :cond_2
    const-string v1, "Off"

    .line 611
    :goto_1
    const-string v3, "focus_marker"

    invoke-interface {v0, v3, v1}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 614
    invoke-static {}, Lcom/sonymobile/cinemapro/setting/CinemaSettings;->getInstance()Lcom/sonymobile/cinemapro/setting/CinemaSettings;

    move-result-object v1

    sget-object v3, Lcom/sonymobile/cinemapro/setting/CinemaSettingKeys;->KEY_FRAME_LINE:Lcom/sonymobile/cinemapro/setting/CinemaSettingKeys$Key;

    invoke-virtual {v1, v3}, Lcom/sonymobile/cinemapro/setting/CinemaSettings;->get(Lcom/sonymobile/cinemapro/setting/CinemaSettingKeys$Key;)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lcom/sonymobile/cinemapro/setting/parameters/FrameLine;

    invoke-virtual {v1}, Lcom/sonymobile/cinemapro/setting/parameters/FrameLine;->toString()Ljava/lang/String;

    move-result-object v1

    .line 613
    const-string v3, "frame_line"

    invoke-interface {v0, v3, v1}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 616
    invoke-static {}, Lcom/sonymobile/cinemapro/setting/CinemaSettings;->getInstance()Lcom/sonymobile/cinemapro/setting/CinemaSettings;

    move-result-object v1

    sget-object v3, Lcom/sonymobile/cinemapro/setting/CinemaSettingKeys;->KEY_GRID_LINE:Lcom/sonymobile/cinemapro/setting/CinemaSettingKeys$Key;

    invoke-virtual {v1, v3}, Lcom/sonymobile/cinemapro/setting/CinemaSettings;->get(Lcom/sonymobile/cinemapro/setting/CinemaSettingKeys$Key;)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lcom/sonymobile/cinemapro/setting/parameters/GridLine;

    invoke-virtual {v1}, Lcom/sonymobile/cinemapro/setting/parameters/GridLine;->toString()Ljava/lang/String;

    move-result-object v1

    .line 615
    const-string v3, "grid_line"

    invoke-interface {v0, v3, v1}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 617
    iget-boolean v1, p0, Lcom/sonymobile/cinemapro/research/ResearchUtil;->mAutoShutterSpeed:Z

    if-eqz v1, :cond_3

    .line 618
    sget-object v1, Lcom/sonymobile/cinemapro/research/parameters/Event$SetShutterSpeedType;->AUTO:Lcom/sonymobile/cinemapro/research/parameters/Event$SetShutterSpeedType;

    invoke-virtual {v1}, Lcom/sonymobile/cinemapro/research/parameters/Event$SetShutterSpeedType;->toString()Ljava/lang/String;

    move-result-object v1

    const-string v3, "shutter_speed"

    invoke-interface {v0, v3, v1}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 620
    :cond_3
    const-string v1, "metered_manual"

    iget-object v3, p0, Lcom/sonymobile/cinemapro/research/ResearchUtil;->mMeteredManual:Ljava/lang/String;

    invoke-interface {v0, v1, v3}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 621
    iget-object v1, p0, Lcom/sonymobile/cinemapro/research/ResearchUtil;->mWindNoiseReduction:Ljava/lang/String;

    if-eqz v1, :cond_4

    .line 622
    const-string v3, "wind_noise_reduction"

    invoke-interface {v0, v3, v1}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 625
    :cond_4
    invoke-static {}, Lcom/sonymobile/cinemapro/setting/CinemaSettings;->getInstance()Lcom/sonymobile/cinemapro/setting/CinemaSettings;

    move-result-object v1

    sget-object v3, Lcom/sonymobile/cinemapro/setting/CinemaSettingKeys;->KEY_VOLUME_KEY:Lcom/sonymobile/cinemapro/setting/CinemaSettingKeys$Key;

    invoke-virtual {v1, v3}, Lcom/sonymobile/cinemapro/setting/CinemaSettings;->get(Lcom/sonymobile/cinemapro/setting/CinemaSettingKeys$Key;)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lcom/sonymobile/cinemapro/setting/parameters/VolumeKey;

    invoke-virtual {v1}, Lcom/sonymobile/cinemapro/setting/parameters/VolumeKey;->toString()Ljava/lang/String;

    move-result-object v1

    .line 624
    const-string v3, "volume_key"

    invoke-interface {v0, v3, v1}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 627
    invoke-static {}, Lcom/sonymobile/cinemapro/setting/CinemaSettings;->getInstance()Lcom/sonymobile/cinemapro/setting/CinemaSettings;

    move-result-object v1

    sget-object v3, Lcom/sonymobile/cinemapro/setting/CinemaSettingKeys;->KEY_CAMERA_KEY:Lcom/sonymobile/cinemapro/setting/CinemaSettingKeys$Key;

    invoke-virtual {v1, v3}, Lcom/sonymobile/cinemapro/setting/CinemaSettings;->get(Lcom/sonymobile/cinemapro/setting/CinemaSettingKeys$Key;)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lcom/sonymobile/cinemapro/setting/parameters/CameraKey;

    invoke-virtual {v1}, Lcom/sonymobile/cinemapro/setting/parameters/CameraKey;->toString()Ljava/lang/String;

    move-result-object v1

    .line 626
    const-string v3, "camera_key"

    invoke-interface {v0, v3, v1}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 628
    invoke-static {}, Lcom/sonymobile/cinemapro/setting/CinemaSettings;->getInstance()Lcom/sonymobile/cinemapro/setting/CinemaSettings;

    move-result-object v1

    sget-object v3, Lcom/sonymobile/cinemapro/setting/CinemaSettingKeys;->KEY_RECORD_BUTTON_POSITION:Lcom/sonymobile/cinemapro/setting/CinemaSettingKeys$Key;

    invoke-virtual {v1, v3}, Lcom/sonymobile/cinemapro/setting/CinemaSettings;->get(Lcom/sonymobile/cinemapro/setting/CinemaSettingKeys$Key;)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lcom/sonymobile/cinemapro/setting/parameters/RecordButtonPosition;

    .line 629
    invoke-virtual {v1}, Lcom/sonymobile/cinemapro/setting/parameters/RecordButtonPosition;->toString()Ljava/lang/String;

    move-result-object v1

    .line 628
    const-string v3, "record_button_position"

    invoke-interface {v0, v3, v1}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 630
    invoke-static {}, Lcom/sonymobile/cinemapro/setting/CinemaSettings;->getInstance()Lcom/sonymobile/cinemapro/setting/CinemaSettings;

    move-result-object v1

    sget-object v3, Lcom/sonymobile/cinemapro/setting/CinemaSettingKeys;->KEY_LAST_STORAGE_TYPE:Lcom/sonymobile/cinemapro/setting/CinemaSettingKeys$Key;

    invoke-virtual {v1, v3}, Lcom/sonymobile/cinemapro/setting/CinemaSettings;->get(Lcom/sonymobile/cinemapro/setting/CinemaSettingKeys$Key;)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lcom/sonymobile/cinemapro/common/util/storage/StorageType;

    .line 631
    invoke-virtual {v1}, Lcom/sonymobile/cinemapro/common/util/storage/StorageType;->toString()Ljava/lang/String;

    move-result-object v1

    .line 630
    const-string v3, "destination_to_save"

    invoke-interface {v0, v3, v1}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 632
    invoke-static {}, Lcom/sonymobile/cinemapro/setting/CinemaSettings;->getInstance()Lcom/sonymobile/cinemapro/setting/CinemaSettings;

    move-result-object v1

    sget-object v3, Lcom/sonymobile/cinemapro/setting/CinemaSettingKeys;->KEY_REMAINING_MEMORY_FORMAT:Lcom/sonymobile/cinemapro/setting/CinemaSettingKeys$Key;

    invoke-virtual {v1, v3}, Lcom/sonymobile/cinemapro/setting/CinemaSettings;->get(Lcom/sonymobile/cinemapro/setting/CinemaSettingKeys$Key;)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lcom/sonymobile/cinemapro/setting/parameters/RemainingMemoryFormat;

    .line 633
    invoke-virtual {v1}, Lcom/sonymobile/cinemapro/setting/parameters/RemainingMemoryFormat;->toString()Ljava/lang/String;

    move-result-object v1

    .line 632
    const-string v3, "remaining_memory"

    invoke-interface {v0, v3, v1}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 634
    iget-boolean p0, p0, Lcom/sonymobile/cinemapro/research/ResearchUtil;->mIsExternalMic:Z

    if-eqz p0, :cond_5

    const-string p0, "EXTERNAL"

    goto :goto_2

    .line 635
    :cond_5
    invoke-static {}, Lcom/sonymobile/cinemapro/setting/CinemaSettings;->getInstance()Lcom/sonymobile/cinemapro/setting/CinemaSettings;

    move-result-object p0

    sget-object v1, Lcom/sonymobile/cinemapro/setting/CinemaSettingKeys;->KEY_MIC:Lcom/sonymobile/cinemapro/setting/CinemaSettingKeys$Key;

    invoke-virtual {p0, v1}, Lcom/sonymobile/cinemapro/setting/CinemaSettings;->get(Lcom/sonymobile/cinemapro/setting/CinemaSettingKeys$Key;)Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Lcom/sonymobile/cinemapro/setting/parameters/Mic;

    invoke-virtual {p0}, Lcom/sonymobile/cinemapro/setting/parameters/Mic;->toString()Ljava/lang/String;

    move-result-object p0

    .line 634
    :goto_2
    const-string v1, "mic"

    invoke-interface {v0, v1, p0}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 636
    sget-object p0, Lcom/sonymobile/cinemapro/util/AccessibilityUtil;->INSTANCE:Lcom/sonymobile/cinemapro/util/AccessibilityUtil;

    invoke-virtual {p0}, Lcom/sonymobile/cinemapro/util/AccessibilityUtil;->isTalkBackEnabled()Z

    move-result p0

    if-eqz p0, :cond_6

    .line 637
    const-string p0, "ON"

    goto :goto_3

    :cond_6
    const-string p0, "OFF"

    .line 636
    :goto_3
    const-string v1, "talkback"

    invoke-interface {v0, v1, p0}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 638
    invoke-static {}, Lcom/sonymobile/cinemapro/setting/CinemaSettings;->getInstance()Lcom/sonymobile/cinemapro/setting/CinemaSettings;

    move-result-object p0

    sget-object v1, Lcom/sonymobile/cinemapro/setting/CinemaSettingKeys;->KEY_DISP:Lcom/sonymobile/cinemapro/setting/CinemaSettingKeys$Key;

    invoke-virtual {p0, v1}, Lcom/sonymobile/cinemapro/setting/CinemaSettings;->get(Lcom/sonymobile/cinemapro/setting/CinemaSettingKeys$Key;)Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Lcom/sonymobile/cinemapro/setting/parameters/Disp;

    .line 639
    invoke-virtual {p0}, Lcom/sonymobile/cinemapro/setting/parameters/Disp;->toString()Ljava/lang/String;

    move-result-object p0

    .line 638
    const-string v1, "disp"

    invoke-interface {v0, v1, p0}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 640
    invoke-interface {v0, v2}, Ljava/util/Map;->putAll(Ljava/util/Map;)V

    return-object v0
.end method

.method private getCurrentSetting(Lcom/sonymobile/cinemapro/configuration/UserSettingKey;)Lcom/sonymobile/cinemapro/configuration/parameters/UserSettingValue;
    .locals 0

    .line 585
    invoke-direct {p0}, Lcom/sonymobile/cinemapro/research/ResearchUtil;->getAllSettingsMap()Ljava/util/Map;

    move-result-object p0

    if-eqz p0, :cond_0

    .line 587
    invoke-interface {p0, p1}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Lcom/sonymobile/cinemapro/configuration/parameters/UserSettingValue;

    goto :goto_0

    :cond_0
    const/4 p0, 0x0

    :goto_0
    return-object p0
.end method

.method public static getInstance()Lcom/sonymobile/cinemapro/research/ResearchUtil;
    .locals 1

    .line 87
    sget-object v0, Lcom/sonymobile/cinemapro/research/ResearchUtil;->sInstance:Lcom/sonymobile/cinemapro/research/ResearchUtil;

    return-object v0
.end method

.method private sendEventChangedSetting(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V
    .locals 8

    .line 249
    iget-object p0, p0, Lcom/sonymobile/cinemapro/research/ResearchUtil;->mBackWorker:Ljava/util/concurrent/ExecutorService;

    new-instance v7, Lcom/sonymobile/cinemapro/research/ResearchUtil$SendEventChangedSettingTask;

    const/4 v6, 0x0

    move-object v0, v7

    move-object v1, p1

    move-object v2, p2

    move-object v3, p3

    move-object v4, p4

    move-object v5, p5

    invoke-direct/range {v0 .. v6}, Lcom/sonymobile/cinemapro/research/ResearchUtil$SendEventChangedSettingTask;-><init>(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Lcom/sonymobile/cinemapro/research/ResearchUtil$SendEventChangedSettingTask-IA;)V

    invoke-interface {p0, v7}, Ljava/util/concurrent/ExecutorService;->execute(Ljava/lang/Runnable;)V

    return-void
.end method

.method private setAllSettingsVideo(Lcom/sonymobile/cinemapro/configuration/parameters/UserSettingValue;)V
    .locals 1

    .line 565
    invoke-interface {p1}, Lcom/sonymobile/cinemapro/configuration/parameters/UserSettingValue;->getKey()Lcom/sonymobile/cinemapro/configuration/UserSettingKey;

    move-result-object v0

    .line 567
    invoke-direct {p0}, Lcom/sonymobile/cinemapro/research/ResearchUtil;->getAllSettingsMap()Ljava/util/Map;

    move-result-object p0

    if-nez p0, :cond_0

    return-void

    .line 571
    :cond_0
    invoke-interface {p0, v0, p1}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    return-void
.end method


# virtual methods
.method public clearAllSettings()V
    .locals 0

    .line 346
    iget-object p0, p0, Lcom/sonymobile/cinemapro/research/ResearchUtil;->mAllSettingsVideo:Ljava/util/Map;

    invoke-interface {p0}, Ljava/util/Map;->clear()V

    return-void
.end method

.method public clearAutoShutterSpeed()V
    .locals 1

    const/4 v0, 0x0

    .line 1021
    iput-boolean v0, p0, Lcom/sonymobile/cinemapro/research/ResearchUtil;->mAutoShutterSpeed:Z

    return-void
.end method

.method public clearDropInfoForFramedrop()V
    .locals 1

    const/4 v0, 0x0

    .line 934
    iput-object v0, p0, Lcom/sonymobile/cinemapro/research/ResearchUtil;->mDropInfoForFramedrop:Ljava/lang/String;

    return-void
.end method

.method public clearHistogramForFramedrop()V
    .locals 1

    const/4 v0, 0x0

    .line 931
    iput-object v0, p0, Lcom/sonymobile/cinemapro/research/ResearchUtil;->mHistogramForFramedrop:Ljava/lang/String;

    return-void
.end method

.method public clearPullFocusTimes()V
    .locals 1

    const/4 v0, 0x0

    .line 729
    iput v0, p0, Lcom/sonymobile/cinemapro/research/ResearchUtil;->mPullFocusTimes:I

    return-void
.end method

.method public clearZoomTimes()V
    .locals 1

    const/4 v0, 0x0

    .line 744
    iput v0, p0, Lcom/sonymobile/cinemapro/research/ResearchUtil;->mZoomTimes:I

    return-void
.end method

.method public init()V
    .locals 3

    .line 94
    sget-boolean v0, Lcom/sonymobile/cinemapro/common/util/CamLog;->VERBOSE:Z

    if-eqz v0, :cond_0

    const-string v0, "init()"

    filled-new-array {v0}, [Ljava/lang/String;

    move-result-object v0

    invoke-static {v0}, Lcom/sonymobile/cinemapro/common/util/CamLog;->d([Ljava/lang/String;)V

    .line 97
    :cond_0
    iget-object v0, p0, Lcom/sonymobile/cinemapro/research/ResearchUtil;->mBackWorker:Ljava/util/concurrent/ExecutorService;

    if-nez v0, :cond_1

    .line 98
    invoke-static {}, Lcom/sonymobile/cinemapro/CinemaProApplication;->getContext()Landroid/content/Context;

    move-result-object v0

    const-string v1, "R-Thread"

    const/4 v2, 0x1

    invoke-static {v0, v1, v2}, Lcom/sonymobile/cinemapro/common/util/ThreadUtil;->buildExecutor(Landroid/content/Context;Ljava/lang/String;I)Ljava/util/concurrent/ExecutorService;

    move-result-object v0

    iput-object v0, p0, Lcom/sonymobile/cinemapro/research/ResearchUtil;->mBackWorker:Ljava/util/concurrent/ExecutorService;

    .line 102
    :cond_1
    invoke-static {}, Lcom/sonymobile/cinemapro/setting/CinemaSettings;->getInstance()Lcom/sonymobile/cinemapro/setting/CinemaSettings;

    move-result-object p0

    sget-object v0, Lcom/sonymobile/cinemapro/setting/CinemaSettingKeys;->KEY_ACCEPT_CTA_PRIVACY_POLICY:Lcom/sonymobile/cinemapro/setting/CinemaSettingKeys$Key;

    invoke-virtual {p0, v0}, Lcom/sonymobile/cinemapro/setting/CinemaSettings;->get(Lcom/sonymobile/cinemapro/setting/CinemaSettingKeys$Key;)Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Ljava/lang/Boolean;

    invoke-virtual {p0}, Ljava/lang/Boolean;->booleanValue()Z

    move-result p0

    invoke-static {p0}, Lcom/sonymobile/cinemapro/research/idd/IddUtil;->setIddEnabled(Z)V

    return-void
.end method

.method public initMeteredManual(Lcom/sonymobile/cinemapro/configuration/parameters/MeteredManual;)V
    .locals 0

    .line 1217
    invoke-virtual {p1}, Lcom/sonymobile/cinemapro/configuration/parameters/MeteredManual;->toString()Ljava/lang/String;

    move-result-object p1

    iput-object p1, p0, Lcom/sonymobile/cinemapro/research/ResearchUtil;->mMeteredManual:Ljava/lang/String;

    return-void
.end method

.method public isAbGmChanged()Z
    .locals 0

    .line 1051
    iget-boolean p0, p0, Lcom/sonymobile/cinemapro/research/ResearchUtil;->mChangeAbGm:Z

    return p0
.end method

.method public recordPullFocusTimes()V
    .locals 1

    .line 725
    iget v0, p0, Lcom/sonymobile/cinemapro/research/ResearchUtil;->mPullFocusTimes:I

    add-int/lit8 v0, v0, 0x1

    iput v0, p0, Lcom/sonymobile/cinemapro/research/ResearchUtil;->mPullFocusTimes:I

    return-void
.end method

.method public recordZoomTimes()V
    .locals 1

    .line 740
    iget v0, p0, Lcom/sonymobile/cinemapro/research/ResearchUtil;->mZoomTimes:I

    add-int/lit8 v0, v0, 0x1

    iput v0, p0, Lcom/sonymobile/cinemapro/research/ResearchUtil;->mZoomTimes:I

    return-void
.end method

.method public sendAutoPowerOffEvent(Z)V
    .locals 3

    .line 759
    iget-boolean v0, p0, Lcom/sonymobile/cinemapro/research/ResearchUtil;->mAutoPowerOffWarning:Z

    if-eqz v0, :cond_0

    .line 760
    iget-object v0, p0, Lcom/sonymobile/cinemapro/research/ResearchUtil;->mBackWorker:Ljava/util/concurrent/ExecutorService;

    new-instance v1, Lcom/sonymobile/cinemapro/research/ResearchUtil$sendAutoPowerOffEventTask;

    const/4 v2, 0x0

    invoke-direct {v1, p0, p1, v2}, Lcom/sonymobile/cinemapro/research/ResearchUtil$sendAutoPowerOffEventTask;-><init>(Lcom/sonymobile/cinemapro/research/ResearchUtil;ZLcom/sonymobile/cinemapro/research/ResearchUtil$sendAutoPowerOffEventTask-IA;)V

    invoke-interface {v0, v1}, Ljava/util/concurrent/ExecutorService;->execute(Ljava/lang/Runnable;)V

    :cond_0
    return-void
.end method

.method public sendAwbLockEvent()V
    .locals 2

    .line 692
    iget-object p0, p0, Lcom/sonymobile/cinemapro/research/ResearchUtil;->mBackWorker:Ljava/util/concurrent/ExecutorService;

    new-instance v0, Lcom/sonymobile/cinemapro/research/ResearchUtil$sendAwbLockEventTask;

    const/4 v1, 0x0

    invoke-direct {v0, v1}, Lcom/sonymobile/cinemapro/research/ResearchUtil$sendAwbLockEventTask;-><init>(Lcom/sonymobile/cinemapro/research/ResearchUtil$sendAwbLockEventTask-IA;)V

    invoke-interface {p0, v0}, Ljava/util/concurrent/ExecutorService;->execute(Ljava/lang/Runnable;)V

    return-void
.end method

.method public sendCalibrationFinishEvent()V
    .locals 3

    .line 1000
    iget-object v0, p0, Lcom/sonymobile/cinemapro/research/ResearchUtil;->mBackWorker:Ljava/util/concurrent/ExecutorService;

    new-instance v1, Lcom/sonymobile/cinemapro/research/ResearchUtil$sendCalibrationFinishEventTask;

    const/4 v2, 0x0

    invoke-direct {v1, p0, v2}, Lcom/sonymobile/cinemapro/research/ResearchUtil$sendCalibrationFinishEventTask;-><init>(Lcom/sonymobile/cinemapro/research/ResearchUtil;Lcom/sonymobile/cinemapro/research/ResearchUtil$sendCalibrationFinishEventTask-IA;)V

    invoke-interface {v0, v1}, Ljava/util/concurrent/ExecutorService;->execute(Ljava/lang/Runnable;)V

    return-void
.end method

.method public sendCameraKeyChangeEvent(Ljava/lang/String;Lcom/sonymobile/cinemapro/setting/parameters/CameraKey;Lcom/sonymobile/cinemapro/setting/parameters/CameraKey;Lcom/sonymobile/cinemapro/research/parameters/Event$ChangeLocation;)V
    .locals 6

    .line 841
    invoke-static {}, Lcom/sonymobile/cinemapro/research/ResearchUtil;->getInstance()Lcom/sonymobile/cinemapro/research/ResearchUtil;

    move-result-object v0

    .line 842
    invoke-virtual {p2}, Lcom/sonymobile/cinemapro/setting/parameters/CameraKey;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {p3}, Lcom/sonymobile/cinemapro/setting/parameters/CameraKey;->toString()Ljava/lang/String;

    move-result-object v3

    sget-object p0, Lcom/sonymobile/cinemapro/research/parameters/Event$ChangeSettingAction;->SET:Lcom/sonymobile/cinemapro/research/parameters/Event$ChangeSettingAction;

    invoke-virtual {p0}, Lcom/sonymobile/cinemapro/research/parameters/Event$ChangeSettingAction;->toString()Ljava/lang/String;

    move-result-object v4

    .line 843
    invoke-virtual {p4}, Lcom/sonymobile/cinemapro/research/parameters/Event$ChangeLocation;->toString()Ljava/lang/String;

    move-result-object v5

    move-object v1, p1

    .line 841
    invoke-direct/range {v0 .. v5}, Lcom/sonymobile/cinemapro/research/ResearchUtil;->sendEventChangedSetting(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V

    return-void
.end method

.method public sendChangeAbGmEvent([FLcom/sonymobile/cinemapro/configuration/parameters/UserSettingValue;)V
    .locals 3

    .line 1089
    iget-object v0, p0, Lcom/sonymobile/cinemapro/research/ResearchUtil;->mBackWorker:Ljava/util/concurrent/ExecutorService;

    new-instance v1, Lcom/sonymobile/cinemapro/research/ResearchUtil$sendChangeAbGmEventTask;

    const/4 v2, 0x0

    invoke-direct {v1, p0, p1, p2, v2}, Lcom/sonymobile/cinemapro/research/ResearchUtil$sendChangeAbGmEventTask;-><init>(Lcom/sonymobile/cinemapro/research/ResearchUtil;[FLcom/sonymobile/cinemapro/configuration/parameters/UserSettingValue;Lcom/sonymobile/cinemapro/research/ResearchUtil$sendChangeAbGmEventTask-IA;)V

    invoke-interface {v0, v1}, Ljava/util/concurrent/ExecutorService;->execute(Ljava/lang/Runnable;)V

    const/4 p1, 0x0

    .line 1090
    iput-boolean p1, p0, Lcom/sonymobile/cinemapro/research/ResearchUtil;->mChangeAbGm:Z

    return-void
.end method

.method public sendChangeDispEvent(Ljava/lang/String;Lcom/sonymobile/cinemapro/setting/parameters/Disp;Lcom/sonymobile/cinemapro/setting/parameters/Disp;Lcom/sonymobile/cinemapro/research/parameters/Event$ChangeLocation;)V
    .locals 6

    .line 1363
    invoke-static {}, Lcom/sonymobile/cinemapro/research/ResearchUtil;->getInstance()Lcom/sonymobile/cinemapro/research/ResearchUtil;

    move-result-object v0

    .line 1364
    invoke-virtual {p2}, Lcom/sonymobile/cinemapro/setting/parameters/Disp;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {p3}, Lcom/sonymobile/cinemapro/setting/parameters/Disp;->toString()Ljava/lang/String;

    move-result-object v3

    sget-object p0, Lcom/sonymobile/cinemapro/research/parameters/Event$ChangeSettingAction;->SET:Lcom/sonymobile/cinemapro/research/parameters/Event$ChangeSettingAction;

    invoke-virtual {p0}, Lcom/sonymobile/cinemapro/research/parameters/Event$ChangeSettingAction;->toString()Ljava/lang/String;

    move-result-object v4

    .line 1365
    invoke-virtual {p4}, Lcom/sonymobile/cinemapro/research/parameters/Event$ChangeLocation;->toString()Ljava/lang/String;

    move-result-object v5

    move-object v1, p1

    .line 1363
    invoke-direct/range {v0 .. v5}, Lcom/sonymobile/cinemapro/research/ResearchUtil;->sendEventChangedSetting(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V

    return-void
.end method

.method public sendChangeMeteredManualEvent(Ljava/lang/String;Lcom/sonymobile/cinemapro/configuration/parameters/MeteredManual;Lcom/sonymobile/cinemapro/configuration/parameters/MeteredManual;)V
    .locals 6

    .line 1223
    invoke-virtual {p2}, Lcom/sonymobile/cinemapro/configuration/parameters/MeteredManual;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {p3}, Lcom/sonymobile/cinemapro/configuration/parameters/MeteredManual;->toString()Ljava/lang/String;

    move-result-object v3

    sget-object p2, Lcom/sonymobile/cinemapro/research/parameters/Event$ChangeSettingAction;->SET:Lcom/sonymobile/cinemapro/research/parameters/Event$ChangeSettingAction;

    invoke-virtual {p2}, Lcom/sonymobile/cinemapro/research/parameters/Event$ChangeSettingAction;->toString()Ljava/lang/String;

    move-result-object v4

    sget-object p2, Lcom/sonymobile/cinemapro/research/parameters/Event$ChangeLocation;->MENU:Lcom/sonymobile/cinemapro/research/parameters/Event$ChangeLocation;

    .line 1224
    invoke-virtual {p2}, Lcom/sonymobile/cinemapro/research/parameters/Event$ChangeLocation;->toString()Ljava/lang/String;

    move-result-object v5

    move-object v0, p0

    move-object v1, p1

    .line 1222
    invoke-direct/range {v0 .. v5}, Lcom/sonymobile/cinemapro/research/ResearchUtil;->sendEventChangedSetting(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V

    .line 1225
    invoke-virtual {p3}, Lcom/sonymobile/cinemapro/configuration/parameters/MeteredManual;->toString()Ljava/lang/String;

    move-result-object p1

    iput-object p1, p0, Lcom/sonymobile/cinemapro/research/ResearchUtil;->mMeteredManual:Ljava/lang/String;

    return-void
.end method

.method public sendChangeTipsEvent()V
    .locals 7

    .line 1233
    sget-object v0, Lcom/sonymobile/cinemapro/research/parameters/Event$GlobalMenuSetting;->TIPS:Lcom/sonymobile/cinemapro/research/parameters/Event$GlobalMenuSetting;

    .line 1234
    invoke-virtual {v0}, Lcom/sonymobile/cinemapro/research/parameters/Event$GlobalMenuSetting;->toString()Ljava/lang/String;

    move-result-object v2

    sget-object v0, Lcom/sonymobile/cinemapro/research/parameters/Event$Tips;->START:Lcom/sonymobile/cinemapro/research/parameters/Event$Tips;

    invoke-virtual {v0}, Lcom/sonymobile/cinemapro/research/parameters/Event$Tips;->toString()Ljava/lang/String;

    move-result-object v3

    sget-object v0, Lcom/sonymobile/cinemapro/research/parameters/Event$Tips;->START:Lcom/sonymobile/cinemapro/research/parameters/Event$Tips;

    .line 1235
    invoke-virtual {v0}, Lcom/sonymobile/cinemapro/research/parameters/Event$Tips;->toString()Ljava/lang/String;

    move-result-object v4

    sget-object v0, Lcom/sonymobile/cinemapro/research/parameters/Event$ChangeSettingAction;->SET:Lcom/sonymobile/cinemapro/research/parameters/Event$ChangeSettingAction;

    invoke-virtual {v0}, Lcom/sonymobile/cinemapro/research/parameters/Event$ChangeSettingAction;->toString()Ljava/lang/String;

    move-result-object v5

    sget-object v0, Lcom/sonymobile/cinemapro/research/parameters/Event$ChangeLocation;->MENU:Lcom/sonymobile/cinemapro/research/parameters/Event$ChangeLocation;

    .line 1236
    invoke-virtual {v0}, Lcom/sonymobile/cinemapro/research/parameters/Event$ChangeLocation;->toString()Ljava/lang/String;

    move-result-object v6

    move-object v1, p0

    .line 1233
    invoke-direct/range {v1 .. v6}, Lcom/sonymobile/cinemapro/research/ResearchUtil;->sendEventChangedSetting(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V

    return-void
.end method

.method public sendChangeWindNoiseEvent()V
    .locals 7

    .line 1181
    sget-object v0, Lcom/sonymobile/cinemapro/research/parameters/Event$GlobalMenuSetting;->WIND_NOISE_REDUCTION:Lcom/sonymobile/cinemapro/research/parameters/Event$GlobalMenuSetting;

    .line 1182
    invoke-virtual {v0}, Lcom/sonymobile/cinemapro/research/parameters/Event$GlobalMenuSetting;->toString()Ljava/lang/String;

    move-result-object v2

    sget-object v0, Lcom/sonymobile/cinemapro/research/parameters/Event$WindNoiseReduction;->START:Lcom/sonymobile/cinemapro/research/parameters/Event$WindNoiseReduction;

    .line 1183
    invoke-virtual {v0}, Lcom/sonymobile/cinemapro/research/parameters/Event$WindNoiseReduction;->toString()Ljava/lang/String;

    move-result-object v3

    sget-object v0, Lcom/sonymobile/cinemapro/research/parameters/Event$WindNoiseReduction;->START:Lcom/sonymobile/cinemapro/research/parameters/Event$WindNoiseReduction;

    .line 1184
    invoke-virtual {v0}, Lcom/sonymobile/cinemapro/research/parameters/Event$WindNoiseReduction;->toString()Ljava/lang/String;

    move-result-object v4

    sget-object v0, Lcom/sonymobile/cinemapro/research/parameters/Event$ChangeSettingAction;->SET:Lcom/sonymobile/cinemapro/research/parameters/Event$ChangeSettingAction;

    .line 1185
    invoke-virtual {v0}, Lcom/sonymobile/cinemapro/research/parameters/Event$ChangeSettingAction;->toString()Ljava/lang/String;

    move-result-object v5

    sget-object v0, Lcom/sonymobile/cinemapro/research/parameters/Event$ChangeLocation;->MENU:Lcom/sonymobile/cinemapro/research/parameters/Event$ChangeLocation;

    .line 1186
    invoke-virtual {v0}, Lcom/sonymobile/cinemapro/research/parameters/Event$ChangeLocation;->toString()Ljava/lang/String;

    move-result-object v6

    move-object v1, p0

    .line 1181
    invoke-direct/range {v1 .. v6}, Lcom/sonymobile/cinemapro/research/ResearchUtil;->sendEventChangedSetting(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V

    .line 1187
    sget-object v0, Lcom/sonymobile/cinemapro/research/parameters/Event$WindNoiseReduction;->START:Lcom/sonymobile/cinemapro/research/parameters/Event$WindNoiseReduction;

    invoke-virtual {v0}, Lcom/sonymobile/cinemapro/research/parameters/Event$WindNoiseReduction;->toString()Ljava/lang/String;

    move-result-object v0

    iput-object v0, p0, Lcom/sonymobile/cinemapro/research/ResearchUtil;->mWindNoiseReduction:Ljava/lang/String;

    return-void
.end method

.method public sendCreateProjectEvent(Lcom/sonymobile/cinemapro/research/parameters/Event$CreateProjectAction;Lcom/sonymobile/cinemapro/common/util/storage/StorageType;)V
    .locals 3

    .line 291
    sget-object v0, Lcom/sonymobile/cinemapro/research/parameters/Event$CreateProjectAction;->CANCEL:Lcom/sonymobile/cinemapro/research/parameters/Event$CreateProjectAction;

    const/4 v1, 0x0

    if-ne p1, v0, :cond_0

    .line 292
    iget-object v0, p0, Lcom/sonymobile/cinemapro/research/ResearchUtil;->mBackWorker:Ljava/util/concurrent/ExecutorService;

    new-instance v2, Lcom/sonymobile/cinemapro/research/ResearchUtil$SendCreateProjectEventTask;

    .line 293
    invoke-virtual {p1}, Lcom/sonymobile/cinemapro/research/parameters/Event$CreateProjectAction;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-virtual {p2}, Lcom/sonymobile/cinemapro/common/util/storage/StorageType;->toString()Ljava/lang/String;

    move-result-object p2

    invoke-direct {v2, p1, p2, v1}, Lcom/sonymobile/cinemapro/research/ResearchUtil$SendCreateProjectEventTask;-><init>(Ljava/lang/String;Ljava/lang/String;Lcom/sonymobile/cinemapro/research/ResearchUtil$SendCreateProjectEventTask-IA;)V

    .line 292
    invoke-interface {v0, v2}, Ljava/util/concurrent/ExecutorService;->execute(Ljava/lang/Runnable;)V

    goto :goto_0

    .line 294
    :cond_0
    iget-boolean v0, p0, Lcom/sonymobile/cinemapro/research/ResearchUtil;->mCreateProjectStatus:Z

    if-eqz v0, :cond_1

    .line 295
    iget-object v0, p0, Lcom/sonymobile/cinemapro/research/ResearchUtil;->mBackWorker:Ljava/util/concurrent/ExecutorService;

    new-instance v2, Lcom/sonymobile/cinemapro/research/ResearchUtil$SendCreateProjectEventTask;

    .line 296
    invoke-virtual {p1}, Lcom/sonymobile/cinemapro/research/parameters/Event$CreateProjectAction;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-virtual {p2}, Lcom/sonymobile/cinemapro/common/util/storage/StorageType;->toString()Ljava/lang/String;

    move-result-object p2

    invoke-direct {v2, p1, p2, v1}, Lcom/sonymobile/cinemapro/research/ResearchUtil$SendCreateProjectEventTask;-><init>(Ljava/lang/String;Ljava/lang/String;Lcom/sonymobile/cinemapro/research/ResearchUtil$SendCreateProjectEventTask-IA;)V

    .line 295
    invoke-interface {v0, v2}, Ljava/util/concurrent/ExecutorService;->execute(Ljava/lang/Runnable;)V

    :cond_1
    :goto_0
    const/4 p1, 0x0

    .line 298
    invoke-virtual {p0, p1}, Lcom/sonymobile/cinemapro/research/ResearchUtil;->updateCreateProjectStatus(Z)V

    return-void
.end method

.method public sendDialogClosedEvent(I)V
    .locals 3

    .line 1195
    iget-object v0, p0, Lcom/sonymobile/cinemapro/research/ResearchUtil;->mBackWorker:Ljava/util/concurrent/ExecutorService;

    new-instance v1, Lcom/sonymobile/cinemapro/research/ResearchUtil$sendDialogClosedEventTask;

    const/4 v2, 0x0

    invoke-direct {v1, p0, p1, v2}, Lcom/sonymobile/cinemapro/research/ResearchUtil$sendDialogClosedEventTask;-><init>(Lcom/sonymobile/cinemapro/research/ResearchUtil;ILcom/sonymobile/cinemapro/research/ResearchUtil$sendDialogClosedEventTask-IA;)V

    invoke-interface {v0, v1}, Ljava/util/concurrent/ExecutorService;->execute(Ljava/lang/Runnable;)V

    return-void
.end method

.method public sendFocusChangedEvent(Lcom/sonymobile/cinemapro/research/parameters/Event$Afkey;)V
    .locals 2

    .line 1245
    iget-object p0, p0, Lcom/sonymobile/cinemapro/research/ResearchUtil;->mBackWorker:Ljava/util/concurrent/ExecutorService;

    new-instance v0, Lcom/sonymobile/cinemapro/research/ResearchUtil$sendFocusChangedEventTask;

    const/4 v1, 0x0

    invoke-direct {v0, p1, v1}, Lcom/sonymobile/cinemapro/research/ResearchUtil$sendFocusChangedEventTask;-><init>(Lcom/sonymobile/cinemapro/research/parameters/Event$Afkey;Lcom/sonymobile/cinemapro/research/ResearchUtil$sendFocusChangedEventTask-IA;)V

    invoke-interface {p0, v0}, Ljava/util/concurrent/ExecutorService;->execute(Ljava/lang/Runnable;)V

    return-void
.end method

.method public sendFocusMarkerChangeEvent(ZZLcom/sonymobile/cinemapro/research/parameters/Event$ChangeSettingAction;Lcom/sonymobile/cinemapro/research/parameters/Event$ChangeLocation;)V
    .locals 7

    if-ne p1, p2, :cond_0

    return-void

    .line 806
    :cond_0
    const-string p0, "On"

    const-string v0, "Off"

    if-eqz p1, :cond_1

    move-object v3, p0

    goto :goto_0

    :cond_1
    move-object v3, v0

    :goto_0
    if-eqz p2, :cond_2

    move-object v4, p0

    goto :goto_1

    :cond_2
    move-object v4, v0

    .line 808
    :goto_1
    invoke-static {}, Lcom/sonymobile/cinemapro/research/ResearchUtil;->getInstance()Lcom/sonymobile/cinemapro/research/ResearchUtil;

    move-result-object v1

    .line 809
    invoke-virtual {p3}, Lcom/sonymobile/cinemapro/research/parameters/Event$ChangeSettingAction;->toString()Ljava/lang/String;

    move-result-object v5

    .line 810
    invoke-virtual {p4}, Lcom/sonymobile/cinemapro/research/parameters/Event$ChangeLocation;->toString()Ljava/lang/String;

    move-result-object v6

    .line 808
    const-string v2, "focus_marker"

    invoke-direct/range {v1 .. v6}, Lcom/sonymobile/cinemapro/research/ResearchUtil;->sendEventChangedSetting(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V

    return-void
.end method

.method public sendFrameLineChangeEvent(Ljava/lang/String;Lcom/sonymobile/cinemapro/setting/parameters/FrameLine;Lcom/sonymobile/cinemapro/setting/parameters/FrameLine;Lcom/sonymobile/cinemapro/research/parameters/Event$ChangeLocation;)V
    .locals 6

    .line 819
    invoke-static {}, Lcom/sonymobile/cinemapro/research/ResearchUtil;->getInstance()Lcom/sonymobile/cinemapro/research/ResearchUtil;

    move-result-object v0

    .line 820
    invoke-virtual {p2}, Lcom/sonymobile/cinemapro/setting/parameters/FrameLine;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {p3}, Lcom/sonymobile/cinemapro/setting/parameters/FrameLine;->toString()Ljava/lang/String;

    move-result-object v3

    sget-object p0, Lcom/sonymobile/cinemapro/research/parameters/Event$ChangeSettingAction;->SET:Lcom/sonymobile/cinemapro/research/parameters/Event$ChangeSettingAction;

    invoke-virtual {p0}, Lcom/sonymobile/cinemapro/research/parameters/Event$ChangeSettingAction;->toString()Ljava/lang/String;

    move-result-object v4

    .line 821
    invoke-virtual {p4}, Lcom/sonymobile/cinemapro/research/parameters/Event$ChangeLocation;->toString()Ljava/lang/String;

    move-result-object v5

    move-object v1, p1

    .line 819
    invoke-direct/range {v0 .. v5}, Lcom/sonymobile/cinemapro/research/ResearchUtil;->sendEventChangedSetting(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V

    return-void
.end method

.method public sendGrabEvent()V
    .locals 3

    .line 212
    iget-object v0, p0, Lcom/sonymobile/cinemapro/research/ResearchUtil;->mBackWorker:Ljava/util/concurrent/ExecutorService;

    new-instance v1, Lcom/sonymobile/cinemapro/research/ResearchUtil$SendGrabEventTask;

    invoke-direct {p0}, Lcom/sonymobile/cinemapro/research/ResearchUtil;->getAllSettingsMapString()Ljava/util/Map;

    move-result-object p0

    const/4 v2, 0x0

    invoke-direct {v1, p0, v2}, Lcom/sonymobile/cinemapro/research/ResearchUtil$SendGrabEventTask;-><init>(Ljava/util/Map;Lcom/sonymobile/cinemapro/research/ResearchUtil$SendGrabEventTask-IA;)V

    invoke-interface {v0, v1}, Ljava/util/concurrent/ExecutorService;->execute(Ljava/lang/Runnable;)V

    return-void
.end method

.method public sendGridLineChangeEvent(Ljava/lang/String;Lcom/sonymobile/cinemapro/setting/parameters/GridLine;Lcom/sonymobile/cinemapro/setting/parameters/GridLine;Lcom/sonymobile/cinemapro/research/parameters/Event$ChangeLocation;)V
    .locals 6

    .line 830
    invoke-static {}, Lcom/sonymobile/cinemapro/research/ResearchUtil;->getInstance()Lcom/sonymobile/cinemapro/research/ResearchUtil;

    move-result-object v0

    .line 831
    invoke-virtual {p2}, Lcom/sonymobile/cinemapro/setting/parameters/GridLine;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {p3}, Lcom/sonymobile/cinemapro/setting/parameters/GridLine;->toString()Ljava/lang/String;

    move-result-object v3

    sget-object p0, Lcom/sonymobile/cinemapro/research/parameters/Event$ChangeSettingAction;->SET:Lcom/sonymobile/cinemapro/research/parameters/Event$ChangeSettingAction;

    invoke-virtual {p0}, Lcom/sonymobile/cinemapro/research/parameters/Event$ChangeSettingAction;->toString()Ljava/lang/String;

    move-result-object v4

    .line 832
    invoke-virtual {p4}, Lcom/sonymobile/cinemapro/research/parameters/Event$ChangeLocation;->toString()Ljava/lang/String;

    move-result-object v5

    move-object v1, p1

    .line 830
    invoke-direct/range {v0 .. v5}, Lcom/sonymobile/cinemapro/research/ResearchUtil;->sendEventChangedSetting(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V

    return-void
.end method

.method public sendLaunchEvent(Lcom/sonymobile/cinemapro/research/parameters/Event$LaunchedBy;Ljava/lang/String;)V
    .locals 0

    .line 112
    invoke-virtual {p1}, Lcom/sonymobile/cinemapro/research/parameters/Event$LaunchedBy;->toString()Ljava/lang/String;

    move-result-object p0

    invoke-static {p0, p2}, Lcom/sonymobile/cinemapro/research/idd/IddUtil;->sendLaunchEvent(Ljava/lang/String;Ljava/lang/String;)V

    return-void
.end method

.method public sendMemoryEvent(Ljava/lang/String;Ljava/lang/String;)V
    .locals 3

    .line 1324
    iget-object v0, p0, Lcom/sonymobile/cinemapro/research/ResearchUtil;->mBackWorker:Ljava/util/concurrent/ExecutorService;

    new-instance v1, Lcom/sonymobile/cinemapro/research/ResearchUtil$sendMemoryEventTask;

    invoke-direct {p0}, Lcom/sonymobile/cinemapro/research/ResearchUtil;->getAllSettingsMapString()Ljava/util/Map;

    move-result-object p0

    const/4 v2, 0x0

    invoke-direct {v1, p0, p1, p2, v2}, Lcom/sonymobile/cinemapro/research/ResearchUtil$sendMemoryEventTask;-><init>(Ljava/util/Map;Ljava/lang/String;Ljava/lang/String;Lcom/sonymobile/cinemapro/research/ResearchUtil$sendMemoryEventTask-IA;)V

    invoke-interface {v0, v1}, Ljava/util/concurrent/ExecutorService;->execute(Ljava/lang/Runnable;)V

    return-void
.end method

.method public sendMicChangeEvent(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Lcom/sonymobile/cinemapro/research/parameters/Event$ChangeLocation;)V
    .locals 6

    .line 887
    invoke-static {}, Lcom/sonymobile/cinemapro/research/ResearchUtil;->getInstance()Lcom/sonymobile/cinemapro/research/ResearchUtil;

    move-result-object v0

    sget-object p0, Lcom/sonymobile/cinemapro/research/parameters/Event$ChangeSettingAction;->SET:Lcom/sonymobile/cinemapro/research/parameters/Event$ChangeSettingAction;

    .line 888
    invoke-virtual {p0}, Lcom/sonymobile/cinemapro/research/parameters/Event$ChangeSettingAction;->toString()Ljava/lang/String;

    move-result-object v4

    invoke-virtual {p4}, Lcom/sonymobile/cinemapro/research/parameters/Event$ChangeLocation;->toString()Ljava/lang/String;

    move-result-object v5

    move-object v1, p1

    move-object v2, p2

    move-object v3, p3

    .line 887
    invoke-direct/range {v0 .. v5}, Lcom/sonymobile/cinemapro/research/ResearchUtil;->sendEventChangedSetting(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V

    return-void
.end method

.method public sendRecordButtonPositionChangeEvent(Ljava/lang/String;Lcom/sonymobile/cinemapro/setting/parameters/RecordButtonPosition;Lcom/sonymobile/cinemapro/setting/parameters/RecordButtonPosition;Lcom/sonymobile/cinemapro/research/parameters/Event$ChangeLocation;)V
    .locals 6

    .line 864
    invoke-static {}, Lcom/sonymobile/cinemapro/research/ResearchUtil;->getInstance()Lcom/sonymobile/cinemapro/research/ResearchUtil;

    move-result-object v0

    .line 865
    invoke-virtual {p2}, Lcom/sonymobile/cinemapro/setting/parameters/RecordButtonPosition;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {p3}, Lcom/sonymobile/cinemapro/setting/parameters/RecordButtonPosition;->toString()Ljava/lang/String;

    move-result-object v3

    sget-object p0, Lcom/sonymobile/cinemapro/research/parameters/Event$ChangeSettingAction;->SET:Lcom/sonymobile/cinemapro/research/parameters/Event$ChangeSettingAction;

    invoke-virtual {p0}, Lcom/sonymobile/cinemapro/research/parameters/Event$ChangeSettingAction;->toString()Ljava/lang/String;

    move-result-object v4

    .line 866
    invoke-virtual {p4}, Lcom/sonymobile/cinemapro/research/parameters/Event$ChangeLocation;->toString()Ljava/lang/String;

    move-result-object v5

    move-object v1, p1

    .line 864
    invoke-direct/range {v0 .. v5}, Lcom/sonymobile/cinemapro/research/ResearchUtil;->sendEventChangedSetting(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V

    return-void
.end method

.method public sendRecordingEvent(Lcom/sonymobile/cinemapro/research/parameters/Event$StopOperation;I)V
    .locals 3

    .line 157
    iget-object v0, p0, Lcom/sonymobile/cinemapro/research/ResearchUtil;->mBackWorker:Ljava/util/concurrent/ExecutorService;

    new-instance v1, Lcom/sonymobile/cinemapro/research/ResearchUtil$SendRecordingEventTask;

    .line 160
    invoke-direct {p0}, Lcom/sonymobile/cinemapro/research/ResearchUtil;->getAllSettingsMapString()Ljava/util/Map;

    move-result-object p0

    const/4 v2, 0x0

    invoke-direct {v1, p1, p2, p0, v2}, Lcom/sonymobile/cinemapro/research/ResearchUtil$SendRecordingEventTask;-><init>(Lcom/sonymobile/cinemapro/research/parameters/Event$StopOperation;ILjava/util/Map;Lcom/sonymobile/cinemapro/research/ResearchUtil$SendRecordingEventTask-IA;)V

    .line 157
    invoke-interface {v0, v1}, Ljava/util/concurrent/ExecutorService;->execute(Ljava/lang/Runnable;)V

    return-void
.end method

.method public sendRemainingMemoryFormatChangeEvent(Ljava/lang/String;Lcom/sonymobile/cinemapro/setting/parameters/RemainingMemoryFormat;Lcom/sonymobile/cinemapro/setting/parameters/RemainingMemoryFormat;Lcom/sonymobile/cinemapro/research/parameters/Event$ChangeLocation;)V
    .locals 6

    .line 876
    invoke-static {}, Lcom/sonymobile/cinemapro/research/ResearchUtil;->getInstance()Lcom/sonymobile/cinemapro/research/ResearchUtil;

    move-result-object v0

    .line 877
    invoke-virtual {p2}, Lcom/sonymobile/cinemapro/setting/parameters/RemainingMemoryFormat;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {p3}, Lcom/sonymobile/cinemapro/setting/parameters/RemainingMemoryFormat;->toString()Ljava/lang/String;

    move-result-object v3

    sget-object p0, Lcom/sonymobile/cinemapro/research/parameters/Event$ChangeSettingAction;->SET:Lcom/sonymobile/cinemapro/research/parameters/Event$ChangeSettingAction;

    invoke-virtual {p0}, Lcom/sonymobile/cinemapro/research/parameters/Event$ChangeSettingAction;->toString()Ljava/lang/String;

    move-result-object v4

    .line 878
    invoke-virtual {p4}, Lcom/sonymobile/cinemapro/research/parameters/Event$ChangeLocation;->toString()Ljava/lang/String;

    move-result-object v5

    move-object v1, p1

    .line 876
    invoke-direct/range {v0 .. v5}, Lcom/sonymobile/cinemapro/research/ResearchUtil;->sendEventChangedSetting(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V

    return-void
.end method

.method public sendResetAbGmEvent()V
    .locals 3

    .line 1160
    iget-object v0, p0, Lcom/sonymobile/cinemapro/research/ResearchUtil;->mBackWorker:Ljava/util/concurrent/ExecutorService;

    new-instance v1, Lcom/sonymobile/cinemapro/research/ResearchUtil$sendResetAbGmEventTask;

    const/4 v2, 0x0

    invoke-direct {v1, p0, v2}, Lcom/sonymobile/cinemapro/research/ResearchUtil$sendResetAbGmEventTask;-><init>(Lcom/sonymobile/cinemapro/research/ResearchUtil;Lcom/sonymobile/cinemapro/research/ResearchUtil$sendResetAbGmEventTask-IA;)V

    invoke-interface {v0, v1}, Ljava/util/concurrent/ExecutorService;->execute(Ljava/lang/Runnable;)V

    return-void
.end method

.method public sendSetCwbEvent()V
    .locals 2

    .line 1029
    iget-object p0, p0, Lcom/sonymobile/cinemapro/research/ResearchUtil;->mBackWorker:Ljava/util/concurrent/ExecutorService;

    new-instance v0, Lcom/sonymobile/cinemapro/research/ResearchUtil$sendSetCwbEventTask;

    const/4 v1, 0x0

    invoke-direct {v0, v1}, Lcom/sonymobile/cinemapro/research/ResearchUtil$sendSetCwbEventTask;-><init>(Lcom/sonymobile/cinemapro/research/ResearchUtil$sendSetCwbEventTask-IA;)V

    invoke-interface {p0, v0}, Ljava/util/concurrent/ExecutorService;->execute(Ljava/lang/Runnable;)V

    return-void
.end method

.method public sendTemperatureChangeEvent(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Lcom/sonymobile/cinemapro/research/parameters/Event$ChangeLocation;)V
    .locals 6

    .line 908
    invoke-static {}, Lcom/sonymobile/cinemapro/research/ResearchUtil;->getInstance()Lcom/sonymobile/cinemapro/research/ResearchUtil;

    move-result-object v0

    sget-object p0, Lcom/sonymobile/cinemapro/research/parameters/Event$ChangeSettingAction;->SET:Lcom/sonymobile/cinemapro/research/parameters/Event$ChangeSettingAction;

    .line 909
    invoke-virtual {p0}, Lcom/sonymobile/cinemapro/research/parameters/Event$ChangeSettingAction;->toString()Ljava/lang/String;

    move-result-object v4

    invoke-virtual {p4}, Lcom/sonymobile/cinemapro/research/parameters/Event$ChangeLocation;->toString()Ljava/lang/String;

    move-result-object v5

    move-object v1, p1

    move-object v2, p2

    move-object v3, p3

    .line 908
    invoke-direct/range {v0 .. v5}, Lcom/sonymobile/cinemapro/research/ResearchUtil;->sendEventChangedSetting(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V

    return-void
.end method

.method public sendThermalEvent(Lcom/sonymobile/cinemapro/research/parameters/Event$ThermalMitigation;Z)V
    .locals 2

    .line 122
    invoke-static {p2}, Lcom/sonymobile/cinemapro/research/parameters/Event$ForceQuit;->getType(Z)Lcom/sonymobile/cinemapro/research/parameters/Event$ForceQuit;

    move-result-object p2

    .line 125
    iget-object p0, p0, Lcom/sonymobile/cinemapro/research/ResearchUtil;->mBackWorker:Ljava/util/concurrent/ExecutorService;

    new-instance v0, Lcom/sonymobile/cinemapro/research/ResearchUtil$SendThermalEventTask;

    const/4 v1, 0x0

    invoke-direct {v0, p1, p2, v1}, Lcom/sonymobile/cinemapro/research/ResearchUtil$SendThermalEventTask;-><init>(Lcom/sonymobile/cinemapro/research/parameters/Event$ThermalMitigation;Lcom/sonymobile/cinemapro/research/parameters/Event$ForceQuit;Lcom/sonymobile/cinemapro/research/ResearchUtil$SendThermalEventTask-IA;)V

    invoke-interface {p0, v0}, Ljava/util/concurrent/ExecutorService;->execute(Ljava/lang/Runnable;)V

    return-void
.end method

.method public sendVolumeKeyChangeEvent(Ljava/lang/String;Lcom/sonymobile/cinemapro/setting/parameters/VolumeKey;Lcom/sonymobile/cinemapro/setting/parameters/VolumeKey;Lcom/sonymobile/cinemapro/research/parameters/Event$ChangeLocation;)V
    .locals 6

    .line 852
    invoke-static {}, Lcom/sonymobile/cinemapro/research/ResearchUtil;->getInstance()Lcom/sonymobile/cinemapro/research/ResearchUtil;

    move-result-object v0

    .line 853
    invoke-virtual {p2}, Lcom/sonymobile/cinemapro/setting/parameters/VolumeKey;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {p3}, Lcom/sonymobile/cinemapro/setting/parameters/VolumeKey;->toString()Ljava/lang/String;

    move-result-object v3

    sget-object p0, Lcom/sonymobile/cinemapro/research/parameters/Event$ChangeSettingAction;->SET:Lcom/sonymobile/cinemapro/research/parameters/Event$ChangeSettingAction;

    invoke-virtual {p0}, Lcom/sonymobile/cinemapro/research/parameters/Event$ChangeSettingAction;->toString()Ljava/lang/String;

    move-result-object v4

    .line 854
    invoke-virtual {p4}, Lcom/sonymobile/cinemapro/research/parameters/Event$ChangeLocation;->toString()Ljava/lang/String;

    move-result-object v5

    move-object v1, p1

    .line 852
    invoke-direct/range {v0 .. v5}, Lcom/sonymobile/cinemapro/research/ResearchUtil;->sendEventChangedSetting(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V

    return-void
.end method

.method public sendZoomChangeEvent(Ljava/lang/String;FFLcom/sonymobile/cinemapro/research/parameters/Event$ChangeLocation;)V
    .locals 6

    .line 897
    invoke-static {}, Lcom/sonymobile/cinemapro/research/ResearchUtil;->getInstance()Lcom/sonymobile/cinemapro/research/ResearchUtil;

    move-result-object v0

    sget-object p0, Ljava/util/Locale;->US:Ljava/util/Locale;

    .line 898
    invoke-static {p2}, Ljava/lang/Float;->valueOf(F)Ljava/lang/Float;

    move-result-object p2

    filled-new-array {p2}, [Ljava/lang/Object;

    move-result-object p2

    const-string v1, "%.2f"

    invoke-static {p0, v1, p2}, Ljava/lang/String;->format(Ljava/util/Locale;Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v2

    sget-object p0, Ljava/util/Locale;->US:Ljava/util/Locale;

    invoke-static {p3}, Ljava/lang/Float;->valueOf(F)Ljava/lang/Float;

    move-result-object p2

    filled-new-array {p2}, [Ljava/lang/Object;

    move-result-object p2

    invoke-static {p0, v1, p2}, Ljava/lang/String;->format(Ljava/util/Locale;Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v3

    sget-object p0, Lcom/sonymobile/cinemapro/research/parameters/Event$ChangeSettingAction;->SET:Lcom/sonymobile/cinemapro/research/parameters/Event$ChangeSettingAction;

    .line 899
    invoke-virtual {p0}, Lcom/sonymobile/cinemapro/research/parameters/Event$ChangeSettingAction;->toString()Ljava/lang/String;

    move-result-object v4

    invoke-virtual {p4}, Lcom/sonymobile/cinemapro/research/parameters/Event$ChangeLocation;->toString()Ljava/lang/String;

    move-result-object v5

    move-object v1, p1

    .line 897
    invoke-direct/range {v0 .. v5}, Lcom/sonymobile/cinemapro/research/ResearchUtil;->sendEventChangedSetting(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V

    return-void
.end method

.method public setAdditionalSettingsValue(Lcom/sonymobile/cinemapro/configuration/UserSettingKey;Lcom/sonymobile/cinemapro/configuration/parameters/UserSettingValue;Ljava/lang/Object;)V
    .locals 2

    .line 544
    sget-object v0, Lcom/sonymobile/cinemapro/research/ResearchUtil$1;->$SwitchMap$com$sonymobile$cinemapro$configuration$UserSettingKey:[I

    invoke-virtual {p1}, Lcom/sonymobile/cinemapro/configuration/UserSettingKey;->ordinal()I

    move-result v1

    aget v0, v0, v1

    const/4 v1, 0x6

    if-eq v0, v1, :cond_0

    .line 558
    sget-boolean p0, Lcom/sonymobile/cinemapro/common/util/CamLog;->VERBOSE:Z

    if-eqz p0, :cond_1

    new-instance p0, Ljava/lang/StringBuilder;

    const-string p2, "setAdditionalSettingsValue() : Not supported : "

    invoke-direct {p0, p2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {p0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    filled-new-array {p0}, [Ljava/lang/String;

    move-result-object p0

    invoke-static {p0}, Lcom/sonymobile/cinemapro/common/util/CamLog;->d([Ljava/lang/String;)V

    goto :goto_0

    .line 547
    :cond_0
    check-cast p3, Lcom/sonymobile/cinemapro/configuration/parameters/WbExtensionData;

    .line 548
    invoke-interface {p2}, Lcom/sonymobile/cinemapro/configuration/parameters/UserSettingValue;->getValue()Ljava/lang/String;

    move-result-object p1

    invoke-virtual {p3, p1}, Lcom/sonymobile/cinemapro/configuration/parameters/WbExtensionData;->getAbGmValue(Ljava/lang/String;)[F

    move-result-object p1

    .line 549
    invoke-direct {p0, p1}, Lcom/sonymobile/cinemapro/research/ResearchUtil;->convertAbValue([F)Ljava/lang/String;

    move-result-object v0

    .line 550
    invoke-direct {p0, p1}, Lcom/sonymobile/cinemapro/research/ResearchUtil;->convertGmValue([F)Ljava/lang/String;

    move-result-object p1

    .line 551
    sget-object v1, Ljava/util/Locale;->US:Ljava/util/Locale;

    .line 552
    invoke-interface {p2}, Lcom/sonymobile/cinemapro/configuration/parameters/UserSettingValue;->getValue()Ljava/lang/String;

    move-result-object p2

    invoke-virtual {p3, p2}, Lcom/sonymobile/cinemapro/configuration/parameters/WbExtensionData;->getTemperature(Ljava/lang/String;)F

    move-result p2

    invoke-static {p2}, Ljava/lang/Float;->valueOf(F)Ljava/lang/Float;

    move-result-object p2

    filled-new-array {p2}, [Ljava/lang/Object;

    move-result-object p2

    .line 551
    const-string p3, "%1$.0f"

    invoke-static {v1, p3, p2}, Ljava/lang/String;->format(Ljava/util/Locale;Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object p2

    .line 553
    invoke-direct {p0}, Lcom/sonymobile/cinemapro/research/ResearchUtil;->getAdditionalSettingsMap()Ljava/util/Map;

    move-result-object p3

    const-string v1, "white_balance_ab"

    invoke-interface {p3, v1, v0}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 554
    invoke-direct {p0}, Lcom/sonymobile/cinemapro/research/ResearchUtil;->getAdditionalSettingsMap()Ljava/util/Map;

    move-result-object p3

    const-string v0, "white_balance_gm"

    invoke-interface {p3, v0, p1}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 555
    invoke-direct {p0}, Lcom/sonymobile/cinemapro/research/ResearchUtil;->getAdditionalSettingsMap()Ljava/util/Map;

    move-result-object p0

    const-string p1, "temperature"

    invoke-interface {p0, p1, p2}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    :cond_1
    :goto_0
    return-void
.end method

.method public setAllSettingsValue(Lcom/sonymobile/cinemapro/configuration/parameters/UserSettingValue;)V
    .locals 3

    .line 514
    invoke-interface {p1}, Lcom/sonymobile/cinemapro/configuration/parameters/UserSettingValue;->getKey()Lcom/sonymobile/cinemapro/configuration/UserSettingKey;

    move-result-object v0

    .line 516
    sget-object v1, Lcom/sonymobile/cinemapro/research/ResearchUtil$1;->$SwitchMap$com$sonymobile$cinemapro$configuration$UserSettingKey:[I

    invoke-virtual {v0}, Lcom/sonymobile/cinemapro/configuration/UserSettingKey;->ordinal()I

    move-result v2

    aget v1, v1, v2

    packed-switch v1, :pswitch_data_0

    .line 536
    sget-boolean p0, Lcom/sonymobile/cinemapro/common/util/CamLog;->VERBOSE:Z

    if-eqz p0, :cond_0

    new-instance p0, Ljava/lang/StringBuilder;

    const-string p1, "setAllSettingsValue() : Not supported : "

    invoke-direct {p0, p1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {p0, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    filled-new-array {p0}, [Ljava/lang/String;

    move-result-object p0

    invoke-static {p0}, Lcom/sonymobile/cinemapro/common/util/CamLog;->d([Ljava/lang/String;)V

    goto :goto_0

    .line 532
    :pswitch_0
    invoke-direct {p0, p1}, Lcom/sonymobile/cinemapro/research/ResearchUtil;->setAllSettingsVideo(Lcom/sonymobile/cinemapro/configuration/parameters/UserSettingValue;)V

    :cond_0
    :goto_0
    return-void

    :pswitch_data_0
    .packed-switch 0x1
        :pswitch_0
        :pswitch_0
        :pswitch_0
        :pswitch_0
        :pswitch_0
        :pswitch_0
        :pswitch_0
        :pswitch_0
        :pswitch_0
        :pswitch_0
        :pswitch_0
        :pswitch_0
        :pswitch_0
        :pswitch_0
        :pswitch_0
    .end packed-switch
.end method

.method public setAudioLevelChange(Lcom/sonymobile/cinemapro/setting/parameters/AudioLevel;Lcom/sonymobile/cinemapro/setting/parameters/AudioLevel;Lcom/sonymobile/cinemapro/research/parameters/Event$ChangeSettingAction;Lcom/sonymobile/cinemapro/research/parameters/Event$ChangeLocation;)V
    .locals 6

    .line 788
    invoke-virtual {p1, p2}, Lcom/sonymobile/cinemapro/setting/parameters/AudioLevel;->equals(Ljava/lang/Object;)Z

    move-result p0

    if-eqz p0, :cond_0

    return-void

    .line 791
    :cond_0
    invoke-static {}, Lcom/sonymobile/cinemapro/research/ResearchUtil;->getInstance()Lcom/sonymobile/cinemapro/research/ResearchUtil;

    move-result-object v0

    .line 792
    invoke-virtual {p1}, Lcom/sonymobile/cinemapro/setting/parameters/AudioLevel;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {p2}, Lcom/sonymobile/cinemapro/setting/parameters/AudioLevel;->toString()Ljava/lang/String;

    move-result-object v3

    invoke-virtual {p3}, Lcom/sonymobile/cinemapro/research/parameters/Event$ChangeSettingAction;->toString()Ljava/lang/String;

    move-result-object v4

    .line 793
    invoke-virtual {p4}, Lcom/sonymobile/cinemapro/research/parameters/Event$ChangeLocation;->toString()Ljava/lang/String;

    move-result-object v5

    .line 791
    const-string v1, "audio_level"

    invoke-direct/range {v0 .. v5}, Lcom/sonymobile/cinemapro/research/ResearchUtil;->sendEventChangedSetting(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V

    return-void
.end method

.method public setAutoPowerOffWarning(Z)V
    .locals 0

    .line 755
    iput-boolean p1, p0, Lcom/sonymobile/cinemapro/research/ResearchUtil;->mAutoPowerOffWarning:Z

    return-void
.end method

.method public setAutoShutterSpeed()V
    .locals 1

    const/4 v0, 0x1

    .line 1018
    iput-boolean v0, p0, Lcom/sonymobile/cinemapro/research/ResearchUtil;->mAutoShutterSpeed:Z

    return-void
.end method

.method public setCaptureTrigger(Ljava/lang/String;)V
    .locals 1

    .line 1275
    iget-boolean v0, p0, Lcom/sonymobile/cinemapro/research/ResearchUtil;->mIsRecording:Z

    if-nez v0, :cond_0

    .line 1276
    iput-object p1, p0, Lcom/sonymobile/cinemapro/research/ResearchUtil;->mCaptureTrigger:Ljava/lang/String;

    :cond_0
    return-void
.end method

.method public setChangeAbGm()V
    .locals 1

    const/4 v0, 0x1

    .line 1047
    iput-boolean v0, p0, Lcom/sonymobile/cinemapro/research/ResearchUtil;->mChangeAbGm:Z

    return-void
.end method

.method public setFocusRange(Lcom/sonymobile/cinemapro/configuration/parameters/UserSettingValue;Lcom/sonymobile/cinemapro/configuration/parameters/UserSettingValue;IILcom/sonymobile/cinemapro/research/parameters/Event$ChangeSettingAction;Lcom/sonymobile/cinemapro/research/parameters/Event$ChangeLocation;)V
    .locals 8

    .line 363
    invoke-interface {p2}, Lcom/sonymobile/cinemapro/configuration/parameters/UserSettingValue;->getKey()Lcom/sonymobile/cinemapro/configuration/UserSettingKey;

    move-result-object v0

    if-nez p1, :cond_0

    .line 365
    invoke-direct {p0, v0}, Lcom/sonymobile/cinemapro/research/ResearchUtil;->getCurrentSetting(Lcom/sonymobile/cinemapro/configuration/UserSettingKey;)Lcom/sonymobile/cinemapro/configuration/parameters/UserSettingValue;

    move-result-object p1

    .line 368
    :cond_0
    new-instance v1, Lcom/sonymobile/cinemapro/research/ResearchUtil$BasisAndChange;

    const/4 v2, 0x0

    invoke-direct {v1, p1, p2, v2}, Lcom/sonymobile/cinemapro/research/ResearchUtil$BasisAndChange;-><init>(Ljava/lang/Object;Ljava/lang/Object;Lcom/sonymobile/cinemapro/research/ResearchUtil$BasisAndChange-IA;)V

    .line 371
    new-instance p1, Lcom/sonymobile/cinemapro/research/ResearchUtil$BasisAndChange;

    .line 373
    invoke-static {p3}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object p2

    invoke-static {p4}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v3

    invoke-direct {p1, p2, v3, v2}, Lcom/sonymobile/cinemapro/research/ResearchUtil$BasisAndChange;-><init>(Ljava/lang/Object;Ljava/lang/Object;Lcom/sonymobile/cinemapro/research/ResearchUtil$BasisAndChange-IA;)V

    .line 375
    invoke-virtual {v1}, Lcom/sonymobile/cinemapro/research/ResearchUtil$BasisAndChange;->hasChange()Z

    move-result p2

    if-nez p2, :cond_2

    invoke-virtual {p1}, Lcom/sonymobile/cinemapro/research/ResearchUtil$BasisAndChange;->hasChange()Z

    move-result p1

    if-nez p1, :cond_2

    .line 376
    sget-boolean p0, Lcom/sonymobile/cinemapro/common/util/CamLog;->VERBOSE:Z

    if-eqz p0, :cond_1

    const-string p0, "setSettingsValue() : Not changed."

    filled-new-array {p0}, [Ljava/lang/String;

    move-result-object p0

    invoke-static {p0}, Lcom/sonymobile/cinemapro/common/util/CamLog;->d([Ljava/lang/String;)V

    :cond_1
    return-void

    .line 380
    :cond_2
    invoke-static {}, Lcom/sonymobile/cinemapro/research/ResearchUtil;->getInstance()Lcom/sonymobile/cinemapro/research/ResearchUtil;

    move-result-object v2

    invoke-virtual {v0}, Lcom/sonymobile/cinemapro/configuration/UserSettingKey;->toString()Ljava/lang/String;

    move-result-object v3

    .line 381
    invoke-static {v1}, Lcom/sonymobile/cinemapro/research/ResearchUtil$BasisAndChange;->-$$Nest$fgetmBasis(Lcom/sonymobile/cinemapro/research/ResearchUtil$BasisAndChange;)Ljava/lang/Object;

    move-result-object p1

    sget-object p2, Lcom/sonymobile/cinemapro/configuration/parameters/FocusRange;->MF:Lcom/sonymobile/cinemapro/configuration/parameters/FocusRange;

    if-ne p1, p2, :cond_3

    invoke-static {p3}, Ljava/lang/String;->valueOf(I)Ljava/lang/String;

    move-result-object p1

    goto :goto_0

    .line 382
    :cond_3
    invoke-static {v1}, Lcom/sonymobile/cinemapro/research/ResearchUtil$BasisAndChange;->-$$Nest$fgetmBasis(Lcom/sonymobile/cinemapro/research/ResearchUtil$BasisAndChange;)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Lcom/sonymobile/cinemapro/configuration/parameters/UserSettingValue;

    invoke-virtual {p1}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object p1

    :goto_0
    move-object v4, p1

    .line 383
    invoke-static {v1}, Lcom/sonymobile/cinemapro/research/ResearchUtil$BasisAndChange;->-$$Nest$fgetmChange(Lcom/sonymobile/cinemapro/research/ResearchUtil$BasisAndChange;)Ljava/lang/Object;

    move-result-object p1

    sget-object p2, Lcom/sonymobile/cinemapro/configuration/parameters/FocusRange;->MF:Lcom/sonymobile/cinemapro/configuration/parameters/FocusRange;

    if-ne p1, p2, :cond_4

    invoke-static {p4}, Ljava/lang/String;->valueOf(I)Ljava/lang/String;

    move-result-object p1

    goto :goto_1

    .line 384
    :cond_4
    invoke-static {v1}, Lcom/sonymobile/cinemapro/research/ResearchUtil$BasisAndChange;->-$$Nest$fgetmChange(Lcom/sonymobile/cinemapro/research/ResearchUtil$BasisAndChange;)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Lcom/sonymobile/cinemapro/configuration/parameters/UserSettingValue;

    invoke-virtual {p1}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object p1

    :goto_1
    move-object v5, p1

    .line 385
    invoke-virtual {p5}, Lcom/sonymobile/cinemapro/research/parameters/Event$ChangeSettingAction;->toString()Ljava/lang/String;

    move-result-object v6

    invoke-virtual {p6}, Lcom/sonymobile/cinemapro/research/parameters/Event$ChangeLocation;->toString()Ljava/lang/String;

    move-result-object v7

    .line 380
    invoke-direct/range {v2 .. v7}, Lcom/sonymobile/cinemapro/research/ResearchUtil;->sendEventChangedSetting(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V

    .line 387
    sget-object p1, Lcom/sonymobile/cinemapro/research/parameters/Event$ChangeSettingAction;->SET:Lcom/sonymobile/cinemapro/research/parameters/Event$ChangeSettingAction;

    if-ne p5, p1, :cond_5

    .line 388
    invoke-static {v1}, Lcom/sonymobile/cinemapro/research/ResearchUtil$BasisAndChange;->-$$Nest$fgetmChange(Lcom/sonymobile/cinemapro/research/ResearchUtil$BasisAndChange;)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Lcom/sonymobile/cinemapro/configuration/parameters/UserSettingValue;

    invoke-virtual {p0, p1}, Lcom/sonymobile/cinemapro/research/ResearchUtil;->setAllSettingsValue(Lcom/sonymobile/cinemapro/configuration/parameters/UserSettingValue;)V

    :cond_5
    return-void
.end method

.method public setFocusRangeIntValue(I)V
    .locals 0

    .line 169
    iput p1, p0, Lcom/sonymobile/cinemapro/research/ResearchUtil;->mCurrentFocusRangeIntValue:I

    return-void
.end method

.method public setFramedropProfiler([JLjava/util/List;)V
    .locals 3
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "([J",
            "Ljava/util/List<",
            "Ljava/util/Map<",
            "Ljava/lang/String;",
            "Ljava/lang/Long;",
            ">;>;)V"
        }
    .end annotation

    .line 943
    iget-object v0, p0, Lcom/sonymobile/cinemapro/research/ResearchUtil;->mBackWorker:Ljava/util/concurrent/ExecutorService;

    new-instance v1, Lcom/sonymobile/cinemapro/research/ResearchUtil$SetFramedropProfilerTask;

    const/4 v2, 0x0

    invoke-direct {v1, p0, p1, p2, v2}, Lcom/sonymobile/cinemapro/research/ResearchUtil$SetFramedropProfilerTask;-><init>(Lcom/sonymobile/cinemapro/research/ResearchUtil;[JLjava/util/List;Lcom/sonymobile/cinemapro/research/ResearchUtil$SetFramedropProfilerTask-IA;)V

    invoke-interface {v0, v1}, Ljava/util/concurrent/ExecutorService;->execute(Ljava/lang/Runnable;)V

    return-void
.end method

.method public setIsDialogShown(Z)V
    .locals 0

    .line 1266
    iput-boolean p1, p0, Lcom/sonymobile/cinemapro/research/ResearchUtil;->mIsDialogShown:Z

    return-void
.end method

.method public setIsExternalMic(Z)V
    .locals 3

    .line 1295
    iput-boolean p1, p0, Lcom/sonymobile/cinemapro/research/ResearchUtil;->mIsExternalMic:Z

    .line 1296
    invoke-static {}, Lcom/sonymobile/cinemapro/setting/CinemaSettings;->getInstance()Lcom/sonymobile/cinemapro/setting/CinemaSettings;

    move-result-object p1

    sget-object v0, Lcom/sonymobile/cinemapro/setting/CinemaSettingKeys;->KEY_MIC:Lcom/sonymobile/cinemapro/setting/CinemaSettingKeys$Key;

    invoke-virtual {p1, v0}, Lcom/sonymobile/cinemapro/setting/CinemaSettings;->get(Lcom/sonymobile/cinemapro/setting/CinemaSettingKeys$Key;)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Lcom/sonymobile/cinemapro/setting/parameters/Mic;

    .line 1297
    iget-boolean p0, p0, Lcom/sonymobile/cinemapro/research/ResearchUtil;->mIsExternalMic:Z

    if-eqz p0, :cond_0

    .line 1298
    invoke-static {}, Lcom/sonymobile/cinemapro/research/ResearchUtil;->getInstance()Lcom/sonymobile/cinemapro/research/ResearchUtil;

    move-result-object p0

    sget-object v0, Lcom/sonymobile/cinemapro/research/parameters/Event$Mic;->MIC:Lcom/sonymobile/cinemapro/research/parameters/Event$Mic;

    .line 1299
    invoke-virtual {v0}, Lcom/sonymobile/cinemapro/research/parameters/Event$Mic;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p1}, Lcom/sonymobile/cinemapro/setting/parameters/Mic;->toString()Ljava/lang/String;

    move-result-object p1

    sget-object v1, Lcom/sonymobile/cinemapro/research/parameters/Event$Mic;->EXTERNAL:Lcom/sonymobile/cinemapro/research/parameters/Event$Mic;

    .line 1300
    invoke-virtual {v1}, Lcom/sonymobile/cinemapro/research/parameters/Event$Mic;->toString()Ljava/lang/String;

    move-result-object v1

    sget-object v2, Lcom/sonymobile/cinemapro/research/parameters/Event$ChangeLocation;->MENU:Lcom/sonymobile/cinemapro/research/parameters/Event$ChangeLocation;

    .line 1298
    invoke-virtual {p0, v0, p1, v1, v2}, Lcom/sonymobile/cinemapro/research/ResearchUtil;->sendMicChangeEvent(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Lcom/sonymobile/cinemapro/research/parameters/Event$ChangeLocation;)V

    goto :goto_0

    .line 1302
    :cond_0
    invoke-static {}, Lcom/sonymobile/cinemapro/research/ResearchUtil;->getInstance()Lcom/sonymobile/cinemapro/research/ResearchUtil;

    move-result-object p0

    sget-object v0, Lcom/sonymobile/cinemapro/research/parameters/Event$Mic;->MIC:Lcom/sonymobile/cinemapro/research/parameters/Event$Mic;

    .line 1303
    invoke-virtual {v0}, Lcom/sonymobile/cinemapro/research/parameters/Event$Mic;->toString()Ljava/lang/String;

    move-result-object v0

    sget-object v1, Lcom/sonymobile/cinemapro/research/parameters/Event$Mic;->EXTERNAL:Lcom/sonymobile/cinemapro/research/parameters/Event$Mic;

    invoke-virtual {v1}, Lcom/sonymobile/cinemapro/research/parameters/Event$Mic;->toString()Ljava/lang/String;

    move-result-object v1

    .line 1304
    invoke-virtual {p1}, Lcom/sonymobile/cinemapro/setting/parameters/Mic;->toString()Ljava/lang/String;

    move-result-object p1

    sget-object v2, Lcom/sonymobile/cinemapro/research/parameters/Event$ChangeLocation;->MENU:Lcom/sonymobile/cinemapro/research/parameters/Event$ChangeLocation;

    .line 1302
    invoke-virtual {p0, v0, v1, p1, v2}, Lcom/sonymobile/cinemapro/research/ResearchUtil;->sendMicChangeEvent(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Lcom/sonymobile/cinemapro/research/parameters/Event$ChangeLocation;)V

    :goto_0
    return-void
.end method

.method public setIsRecording(Z)V
    .locals 0

    .line 1286
    iput-boolean p1, p0, Lcom/sonymobile/cinemapro/research/ResearchUtil;->mIsRecording:Z

    return-void
.end method

.method public setSettingsValue(Lcom/sonymobile/cinemapro/configuration/parameters/UserSettingValue;Lcom/sonymobile/cinemapro/configuration/parameters/UserSettingValue;Lcom/sonymobile/cinemapro/research/parameters/Event$ChangeSettingAction;Lcom/sonymobile/cinemapro/research/parameters/Event$ChangeLocation;)V
    .locals 17

    move-object/from16 v0, p0

    move-object/from16 v1, p3

    .line 403
    invoke-interface/range {p2 .. p2}, Lcom/sonymobile/cinemapro/configuration/parameters/UserSettingValue;->getKey()Lcom/sonymobile/cinemapro/configuration/UserSettingKey;

    move-result-object v2

    if-nez p1, :cond_0

    .line 405
    invoke-direct {v0, v2}, Lcom/sonymobile/cinemapro/research/ResearchUtil;->getCurrentSetting(Lcom/sonymobile/cinemapro/configuration/UserSettingKey;)Lcom/sonymobile/cinemapro/configuration/parameters/UserSettingValue;

    move-result-object v3

    goto :goto_0

    :cond_0
    move-object/from16 v3, p1

    .line 408
    :goto_0
    new-instance v4, Lcom/sonymobile/cinemapro/research/ResearchUtil$BasisAndChange;

    const/4 v5, 0x0

    move-object/from16 v6, p2

    invoke-direct {v4, v3, v6, v5}, Lcom/sonymobile/cinemapro/research/ResearchUtil$BasisAndChange;-><init>(Ljava/lang/Object;Ljava/lang/Object;Lcom/sonymobile/cinemapro/research/ResearchUtil$BasisAndChange-IA;)V

    .line 411
    invoke-virtual {v4}, Lcom/sonymobile/cinemapro/research/ResearchUtil$BasisAndChange;->hasChange()Z

    move-result v3

    if-nez v3, :cond_2

    .line 412
    sget-boolean v0, Lcom/sonymobile/cinemapro/common/util/CamLog;->VERBOSE:Z

    if-eqz v0, :cond_1

    const-string v0, "setSettingsValue() : Not changed."

    filled-new-array {v0}, [Ljava/lang/String;

    move-result-object v0

    invoke-static {v0}, Lcom/sonymobile/cinemapro/common/util/CamLog;->d([Ljava/lang/String;)V

    :cond_1
    return-void

    .line 416
    :cond_2
    sget-object v3, Lcom/sonymobile/cinemapro/research/ResearchUtil$1;->$SwitchMap$com$sonymobile$cinemapro$configuration$UserSettingKey:[I

    invoke-virtual {v2}, Lcom/sonymobile/cinemapro/configuration/UserSettingKey;->ordinal()I

    move-result v5

    aget v3, v3, v5

    packed-switch v3, :pswitch_data_0

    .line 489
    sget-boolean v0, Lcom/sonymobile/cinemapro/common/util/CamLog;->VERBOSE:Z

    if-eqz v0, :cond_5

    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "setSettingsValue() : Not supported : "

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    filled-new-array {v0}, [Ljava/lang/String;

    move-result-object v0

    invoke-static {v0}, Lcom/sonymobile/cinemapro/common/util/CamLog;->d([Ljava/lang/String;)V

    goto/16 :goto_2

    .line 478
    :pswitch_0
    invoke-static {}, Lcom/sonymobile/cinemapro/research/ResearchUtil;->getInstance()Lcom/sonymobile/cinemapro/research/ResearchUtil;

    move-result-object v5

    invoke-virtual {v2}, Lcom/sonymobile/cinemapro/configuration/UserSettingKey;->toString()Ljava/lang/String;

    move-result-object v6

    invoke-static {v4}, Lcom/sonymobile/cinemapro/research/ResearchUtil$BasisAndChange;->-$$Nest$fgetmBasis(Lcom/sonymobile/cinemapro/research/ResearchUtil$BasisAndChange;)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Lcom/sonymobile/cinemapro/configuration/parameters/UserSettingValue;

    .line 479
    invoke-virtual {v2}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-direct {v0, v2}, Lcom/sonymobile/cinemapro/research/ResearchUtil;->convertLens(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v7

    invoke-static {v4}, Lcom/sonymobile/cinemapro/research/ResearchUtil$BasisAndChange;->-$$Nest$fgetmChange(Lcom/sonymobile/cinemapro/research/ResearchUtil$BasisAndChange;)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Lcom/sonymobile/cinemapro/configuration/parameters/UserSettingValue;

    .line 480
    invoke-virtual {v2}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-direct {v0, v2}, Lcom/sonymobile/cinemapro/research/ResearchUtil;->convertLens(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v8

    .line 481
    invoke-virtual/range {p3 .. p3}, Lcom/sonymobile/cinemapro/research/parameters/Event$ChangeSettingAction;->toString()Ljava/lang/String;

    move-result-object v9

    invoke-virtual/range {p4 .. p4}, Lcom/sonymobile/cinemapro/research/parameters/Event$ChangeLocation;->toString()Ljava/lang/String;

    move-result-object v10

    .line 478
    invoke-direct/range {v5 .. v10}, Lcom/sonymobile/cinemapro/research/ResearchUtil;->sendEventChangedSetting(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V

    .line 483
    sget-object v2, Lcom/sonymobile/cinemapro/research/parameters/Event$ChangeSettingAction;->SET:Lcom/sonymobile/cinemapro/research/parameters/Event$ChangeSettingAction;

    if-ne v1, v2, :cond_5

    .line 484
    invoke-static {v4}, Lcom/sonymobile/cinemapro/research/ResearchUtil$BasisAndChange;->-$$Nest$fgetmChange(Lcom/sonymobile/cinemapro/research/ResearchUtil$BasisAndChange;)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lcom/sonymobile/cinemapro/configuration/parameters/UserSettingValue;

    invoke-virtual {v0, v1}, Lcom/sonymobile/cinemapro/research/ResearchUtil;->setAllSettingsValue(Lcom/sonymobile/cinemapro/configuration/parameters/UserSettingValue;)V

    goto/16 :goto_2

    .line 457
    :pswitch_1
    iget-boolean v3, v0, Lcom/sonymobile/cinemapro/research/ResearchUtil;->mAutoShutterSpeed:Z

    if-nez v3, :cond_3

    .line 458
    invoke-static {}, Lcom/sonymobile/cinemapro/research/ResearchUtil;->getInstance()Lcom/sonymobile/cinemapro/research/ResearchUtil;

    move-result-object v5

    invoke-virtual {v2}, Lcom/sonymobile/cinemapro/configuration/UserSettingKey;->toString()Ljava/lang/String;

    move-result-object v6

    invoke-static {v4}, Lcom/sonymobile/cinemapro/research/ResearchUtil$BasisAndChange;->-$$Nest$fgetmBasis(Lcom/sonymobile/cinemapro/research/ResearchUtil$BasisAndChange;)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Lcom/sonymobile/cinemapro/configuration/parameters/UserSettingValue;

    .line 459
    invoke-virtual {v2}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object v7

    invoke-static {v4}, Lcom/sonymobile/cinemapro/research/ResearchUtil$BasisAndChange;->-$$Nest$fgetmChange(Lcom/sonymobile/cinemapro/research/ResearchUtil$BasisAndChange;)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Lcom/sonymobile/cinemapro/configuration/parameters/UserSettingValue;

    invoke-virtual {v2}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object v8

    .line 460
    invoke-virtual/range {p3 .. p3}, Lcom/sonymobile/cinemapro/research/parameters/Event$ChangeSettingAction;->toString()Ljava/lang/String;

    move-result-object v9

    invoke-virtual/range {p4 .. p4}, Lcom/sonymobile/cinemapro/research/parameters/Event$ChangeLocation;->toString()Ljava/lang/String;

    move-result-object v10

    .line 458
    invoke-direct/range {v5 .. v10}, Lcom/sonymobile/cinemapro/research/ResearchUtil;->sendEventChangedSetting(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V

    .line 462
    sget-object v2, Lcom/sonymobile/cinemapro/research/parameters/Event$ChangeSettingAction;->SET:Lcom/sonymobile/cinemapro/research/parameters/Event$ChangeSettingAction;

    if-ne v1, v2, :cond_5

    .line 463
    invoke-static {v4}, Lcom/sonymobile/cinemapro/research/ResearchUtil$BasisAndChange;->-$$Nest$fgetmChange(Lcom/sonymobile/cinemapro/research/ResearchUtil$BasisAndChange;)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lcom/sonymobile/cinemapro/configuration/parameters/UserSettingValue;

    invoke-virtual {v0, v1}, Lcom/sonymobile/cinemapro/research/ResearchUtil;->setAllSettingsValue(Lcom/sonymobile/cinemapro/configuration/parameters/UserSettingValue;)V

    goto/16 :goto_2

    .line 466
    :cond_3
    invoke-static {}, Lcom/sonymobile/cinemapro/research/ResearchUtil;->getInstance()Lcom/sonymobile/cinemapro/research/ResearchUtil;

    move-result-object v3

    invoke-virtual {v2}, Lcom/sonymobile/cinemapro/configuration/UserSettingKey;->toString()Ljava/lang/String;

    move-result-object v5

    invoke-static {v4}, Lcom/sonymobile/cinemapro/research/ResearchUtil$BasisAndChange;->-$$Nest$fgetmBasis(Lcom/sonymobile/cinemapro/research/ResearchUtil$BasisAndChange;)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Lcom/sonymobile/cinemapro/configuration/parameters/UserSettingValue;

    .line 467
    invoke-virtual {v2}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object v4

    sget-object v2, Lcom/sonymobile/cinemapro/research/parameters/Event$SetShutterSpeedType;->AUTO:Lcom/sonymobile/cinemapro/research/parameters/Event$SetShutterSpeedType;

    invoke-virtual {v2}, Lcom/sonymobile/cinemapro/research/parameters/Event$SetShutterSpeedType;->toString()Ljava/lang/String;

    move-result-object v6

    .line 468
    invoke-virtual/range {p3 .. p3}, Lcom/sonymobile/cinemapro/research/parameters/Event$ChangeSettingAction;->toString()Ljava/lang/String;

    move-result-object v7

    invoke-virtual/range {p4 .. p4}, Lcom/sonymobile/cinemapro/research/parameters/Event$ChangeLocation;->toString()Ljava/lang/String;

    move-result-object v8

    move-object v2, v3

    move-object v3, v5

    move-object v5, v6

    move-object v6, v7

    move-object v7, v8

    .line 466
    invoke-direct/range {v2 .. v7}, Lcom/sonymobile/cinemapro/research/ResearchUtil;->sendEventChangedSetting(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V

    .line 470
    sget-object v2, Lcom/sonymobile/cinemapro/research/parameters/Event$ChangeSettingAction;->SET:Lcom/sonymobile/cinemapro/research/parameters/Event$ChangeSettingAction;

    if-ne v1, v2, :cond_5

    .line 471
    sget-object v1, Lcom/sonymobile/cinemapro/configuration/parameters/ShutterSpeed;->AUTO:Lcom/sonymobile/cinemapro/configuration/parameters/ShutterSpeed;

    invoke-virtual {v0, v1}, Lcom/sonymobile/cinemapro/research/ResearchUtil;->setAllSettingsValue(Lcom/sonymobile/cinemapro/configuration/parameters/UserSettingValue;)V

    goto/16 :goto_2

    .line 440
    :pswitch_2
    invoke-static {v4}, Lcom/sonymobile/cinemapro/research/ResearchUtil$BasisAndChange;->-$$Nest$fgetmBasis(Lcom/sonymobile/cinemapro/research/ResearchUtil$BasisAndChange;)Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Lcom/sonymobile/cinemapro/configuration/parameters/UserSettingValue;

    invoke-virtual {v3}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object v3

    const-string v5, "LUMINANCE"

    invoke-virtual {v3, v5}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v3

    if-eqz v3, :cond_4

    .line 441
    invoke-static {}, Lcom/sonymobile/cinemapro/research/ResearchUtil;->getInstance()Lcom/sonymobile/cinemapro/research/ResearchUtil;

    move-result-object v5

    invoke-virtual {v2}, Lcom/sonymobile/cinemapro/configuration/UserSettingKey;->toString()Ljava/lang/String;

    move-result-object v6

    invoke-static {v4}, Lcom/sonymobile/cinemapro/research/ResearchUtil$BasisAndChange;->-$$Nest$fgetmChange(Lcom/sonymobile/cinemapro/research/ResearchUtil$BasisAndChange;)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Lcom/sonymobile/cinemapro/configuration/parameters/UserSettingValue;

    .line 442
    invoke-virtual {v2}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object v8

    .line 443
    invoke-virtual/range {p3 .. p3}, Lcom/sonymobile/cinemapro/research/parameters/Event$ChangeSettingAction;->toString()Ljava/lang/String;

    move-result-object v9

    invoke-virtual/range {p4 .. p4}, Lcom/sonymobile/cinemapro/research/parameters/Event$ChangeLocation;->toString()Ljava/lang/String;

    move-result-object v10

    .line 441
    const-string v7, "ON"

    invoke-direct/range {v5 .. v10}, Lcom/sonymobile/cinemapro/research/ResearchUtil;->sendEventChangedSetting(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V

    goto :goto_1

    .line 445
    :cond_4
    invoke-static {}, Lcom/sonymobile/cinemapro/research/ResearchUtil;->getInstance()Lcom/sonymobile/cinemapro/research/ResearchUtil;

    move-result-object v11

    invoke-virtual {v2}, Lcom/sonymobile/cinemapro/configuration/UserSettingKey;->toString()Ljava/lang/String;

    move-result-object v12

    invoke-static {v4}, Lcom/sonymobile/cinemapro/research/ResearchUtil$BasisAndChange;->-$$Nest$fgetmBasis(Lcom/sonymobile/cinemapro/research/ResearchUtil$BasisAndChange;)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Lcom/sonymobile/cinemapro/configuration/parameters/UserSettingValue;

    .line 446
    invoke-virtual {v2}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object v13

    .line 447
    invoke-virtual/range {p3 .. p3}, Lcom/sonymobile/cinemapro/research/parameters/Event$ChangeSettingAction;->toString()Ljava/lang/String;

    move-result-object v15

    invoke-virtual/range {p4 .. p4}, Lcom/sonymobile/cinemapro/research/parameters/Event$ChangeLocation;->toString()Ljava/lang/String;

    move-result-object v16

    .line 445
    const-string v14, "ON"

    invoke-direct/range {v11 .. v16}, Lcom/sonymobile/cinemapro/research/ResearchUtil;->sendEventChangedSetting(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V

    .line 450
    :goto_1
    sget-object v2, Lcom/sonymobile/cinemapro/research/parameters/Event$ChangeSettingAction;->SET:Lcom/sonymobile/cinemapro/research/parameters/Event$ChangeSettingAction;

    if-ne v1, v2, :cond_5

    .line 451
    invoke-static {v4}, Lcom/sonymobile/cinemapro/research/ResearchUtil$BasisAndChange;->-$$Nest$fgetmChange(Lcom/sonymobile/cinemapro/research/ResearchUtil$BasisAndChange;)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lcom/sonymobile/cinemapro/configuration/parameters/UserSettingValue;

    invoke-virtual {v0, v1}, Lcom/sonymobile/cinemapro/research/ResearchUtil;->setAllSettingsValue(Lcom/sonymobile/cinemapro/configuration/parameters/UserSettingValue;)V

    goto :goto_2

    .line 429
    :pswitch_3
    invoke-static {}, Lcom/sonymobile/cinemapro/research/ResearchUtil;->getInstance()Lcom/sonymobile/cinemapro/research/ResearchUtil;

    move-result-object v5

    invoke-virtual {v2}, Lcom/sonymobile/cinemapro/configuration/UserSettingKey;->toString()Ljava/lang/String;

    move-result-object v6

    invoke-static {v4}, Lcom/sonymobile/cinemapro/research/ResearchUtil$BasisAndChange;->-$$Nest$fgetmBasis(Lcom/sonymobile/cinemapro/research/ResearchUtil$BasisAndChange;)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Lcom/sonymobile/cinemapro/configuration/parameters/UserSettingValue;

    .line 430
    invoke-virtual {v2}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object v7

    invoke-static {v4}, Lcom/sonymobile/cinemapro/research/ResearchUtil$BasisAndChange;->-$$Nest$fgetmChange(Lcom/sonymobile/cinemapro/research/ResearchUtil$BasisAndChange;)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Lcom/sonymobile/cinemapro/configuration/parameters/UserSettingValue;

    invoke-virtual {v2}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object v8

    .line 431
    invoke-virtual/range {p3 .. p3}, Lcom/sonymobile/cinemapro/research/parameters/Event$ChangeSettingAction;->toString()Ljava/lang/String;

    move-result-object v9

    invoke-virtual/range {p4 .. p4}, Lcom/sonymobile/cinemapro/research/parameters/Event$ChangeLocation;->toString()Ljava/lang/String;

    move-result-object v10

    .line 429
    invoke-direct/range {v5 .. v10}, Lcom/sonymobile/cinemapro/research/ResearchUtil;->sendEventChangedSetting(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V

    .line 433
    sget-object v2, Lcom/sonymobile/cinemapro/research/parameters/Event$ChangeSettingAction;->SET:Lcom/sonymobile/cinemapro/research/parameters/Event$ChangeSettingAction;

    if-ne v1, v2, :cond_5

    .line 434
    invoke-static {v4}, Lcom/sonymobile/cinemapro/research/ResearchUtil$BasisAndChange;->-$$Nest$fgetmChange(Lcom/sonymobile/cinemapro/research/ResearchUtil$BasisAndChange;)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lcom/sonymobile/cinemapro/configuration/parameters/UserSettingValue;

    invoke-virtual {v0, v1}, Lcom/sonymobile/cinemapro/research/ResearchUtil;->setAllSettingsValue(Lcom/sonymobile/cinemapro/configuration/parameters/UserSettingValue;)V

    :cond_5
    :goto_2
    return-void

    nop

    :pswitch_data_0
    .packed-switch 0x1
        :pswitch_3
        :pswitch_3
        :pswitch_3
        :pswitch_3
        :pswitch_3
        :pswitch_3
        :pswitch_3
        :pswitch_3
        :pswitch_3
        :pswitch_3
        :pswitch_3
        :pswitch_2
        :pswitch_1
        :pswitch_0
    .end packed-switch
.end method

.method public setZoomRatio(Ljava/lang/Float;)V
    .locals 0

    .line 1314
    invoke-virtual {p1}, Ljava/lang/Float;->floatValue()F

    move-result p1

    iput p1, p0, Lcom/sonymobile/cinemapro/research/ResearchUtil;->mZoomRatio:F

    return-void
.end method

.method public updateAwbLockStatus(Z)V
    .locals 0

    .line 688
    iput-boolean p1, p0, Lcom/sonymobile/cinemapro/research/ResearchUtil;->mLock:Z

    return-void
.end method

.method public updateCreateProjectStatus(Z)V
    .locals 0

    .line 324
    iput-boolean p1, p0, Lcom/sonymobile/cinemapro/research/ResearchUtil;->mCreateProjectStatus:Z

    return-void
.end method

.method public updateDropInfoForFramedrop(Ljava/lang/String;)V
    .locals 0

    .line 923
    iput-object p1, p0, Lcom/sonymobile/cinemapro/research/ResearchUtil;->mDropInfoForFramedrop:Ljava/lang/String;

    return-void
.end method

.method public updateHistogramForFramedrop(Ljava/lang/String;)V
    .locals 0

    .line 920
    iput-object p1, p0, Lcom/sonymobile/cinemapro/research/ResearchUtil;->mHistogramForFramedrop:Ljava/lang/String;

    return-void
.end method

.method public updateMarkInFlag(Z)V
    .locals 0

    .line 714
    iput-boolean p1, p0, Lcom/sonymobile/cinemapro/research/ResearchUtil;->mMark:Z

    return-void
.end method
