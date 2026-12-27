.class public Lcom/sonymobile/cinemapro/AutoPowerOffTimer;
.super Ljava/lang/Object;
.source "AutoPowerOffTimer.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/sonymobile/cinemapro/AutoPowerOffTimer$AutoPowerOffHandler;,
        Lcom/sonymobile/cinemapro/AutoPowerOffTimer$AutoPowerOffListener;,
        Lcom/sonymobile/cinemapro/AutoPowerOffTimer$AutoPowerOffWarningTask;,
        Lcom/sonymobile/cinemapro/AutoPowerOffTimer$AutoPowerOffTask;
    }
.end annotation


# static fields
.field private static final AUTO_POWER_OFF_RESTART_INTERVAL_MILLIS:J = 0x3e8L

.field private static final AUTO_POWER_OFF_TIME_OUT_DURATION_MILLIS:I = 0x927c0

.field private static final AUTO_POWER_OFF_TIME_OUT_OFFSET_MILLIS:I = 0x7530


# instance fields
.field private mContext:Landroid/content/Context;

.field private final mHandler:Lcom/sonymobile/cinemapro/AutoPowerOffTimer$AutoPowerOffHandler;

.field private mIsAutoPowerOffTimerEnabled:Z

.field private mListener:Lcom/sonymobile/cinemapro/AutoPowerOffTimer$AutoPowerOffListener;

.field private mStartTimeMillis:J

.field private mTimer:Ljava/util/Timer;


# direct methods
.method static bridge synthetic -$$Nest$fgetmHandler(Lcom/sonymobile/cinemapro/AutoPowerOffTimer;)Lcom/sonymobile/cinemapro/AutoPowerOffTimer$AutoPowerOffHandler;
    .locals 0

    iget-object p0, p0, Lcom/sonymobile/cinemapro/AutoPowerOffTimer;->mHandler:Lcom/sonymobile/cinemapro/AutoPowerOffTimer$AutoPowerOffHandler;

    return-object p0
.end method

.method static bridge synthetic -$$Nest$fgetmListener(Lcom/sonymobile/cinemapro/AutoPowerOffTimer;)Lcom/sonymobile/cinemapro/AutoPowerOffTimer$AutoPowerOffListener;
    .locals 0

    iget-object p0, p0, Lcom/sonymobile/cinemapro/AutoPowerOffTimer;->mListener:Lcom/sonymobile/cinemapro/AutoPowerOffTimer$AutoPowerOffListener;

    return-object p0
.end method

.method static bridge synthetic -$$Nest$mstartAutoPowerOff(Lcom/sonymobile/cinemapro/AutoPowerOffTimer;I)Z
    .locals 0

    invoke-direct {p0, p1}, Lcom/sonymobile/cinemapro/AutoPowerOffTimer;->startAutoPowerOff(I)Z

    move-result p0

    return p0
.end method

.method static bridge synthetic -$$Nest$mstopAutoPowerOffTimer(Lcom/sonymobile/cinemapro/AutoPowerOffTimer;)V
    .locals 0

    invoke-direct {p0}, Lcom/sonymobile/cinemapro/AutoPowerOffTimer;->stopAutoPowerOffTimer()V

    return-void
.end method

.method public constructor <init>(Landroid/content/Context;Lcom/sonymobile/cinemapro/AutoPowerOffTimer$AutoPowerOffListener;)V
    .locals 2

    .line 42
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    const-wide/16 v0, 0x0

    .line 35
    iput-wide v0, p0, Lcom/sonymobile/cinemapro/AutoPowerOffTimer;->mStartTimeMillis:J

    const/4 v0, 0x0

    .line 36
    iput-boolean v0, p0, Lcom/sonymobile/cinemapro/AutoPowerOffTimer;->mIsAutoPowerOffTimerEnabled:Z

    .line 40
    new-instance v0, Lcom/sonymobile/cinemapro/AutoPowerOffTimer$AutoPowerOffHandler;

    invoke-static {}, Landroid/os/Looper;->getMainLooper()Landroid/os/Looper;

    move-result-object v1

    invoke-direct {v0, p0, v1}, Lcom/sonymobile/cinemapro/AutoPowerOffTimer$AutoPowerOffHandler;-><init>(Lcom/sonymobile/cinemapro/AutoPowerOffTimer;Landroid/os/Looper;)V

    iput-object v0, p0, Lcom/sonymobile/cinemapro/AutoPowerOffTimer;->mHandler:Lcom/sonymobile/cinemapro/AutoPowerOffTimer$AutoPowerOffHandler;

    .line 43
    iput-object p1, p0, Lcom/sonymobile/cinemapro/AutoPowerOffTimer;->mContext:Landroid/content/Context;

    .line 44
    iput-object p2, p0, Lcom/sonymobile/cinemapro/AutoPowerOffTimer;->mListener:Lcom/sonymobile/cinemapro/AutoPowerOffTimer$AutoPowerOffListener;

    return-void
.end method

.method private declared-synchronized startAutoPowerOff(I)Z
    .locals 5

    monitor-enter p0

    .line 136
    :try_start_0
    iget-object v0, p0, Lcom/sonymobile/cinemapro/AutoPowerOffTimer;->mTimer:Ljava/util/Timer;

    if-nez v0, :cond_0

    .line 138
    new-instance v0, Ljava/util/Timer;

    const/4 v1, 0x1

    invoke-direct {v0, v1}, Ljava/util/Timer;-><init>(Z)V

    iput-object v0, p0, Lcom/sonymobile/cinemapro/AutoPowerOffTimer;->mTimer:Ljava/util/Timer;

    .line 141
    new-instance v2, Lcom/sonymobile/cinemapro/AutoPowerOffTimer$AutoPowerOffTask;

    const/4 v3, 0x0

    invoke-direct {v2, p0, v3}, Lcom/sonymobile/cinemapro/AutoPowerOffTimer$AutoPowerOffTask;-><init>(Lcom/sonymobile/cinemapro/AutoPowerOffTimer;Lcom/sonymobile/cinemapro/AutoPowerOffTimer$AutoPowerOffTask-IA;)V

    int-to-long v3, p1

    invoke-virtual {v0, v2, v3, v4}, Ljava/util/Timer;->schedule(Ljava/util/TimerTask;J)V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 142
    monitor-exit p0

    return v1

    .line 144
    :cond_0
    monitor-exit p0

    const/4 p0, 0x0

    return p0

    :catchall_0
    move-exception p1

    monitor-exit p0

    throw p1
.end method

.method private final declared-synchronized startAutoPowerOffTimer()V
    .locals 2

    monitor-enter p0

    .line 85
    :try_start_0
    sget-object v0, Lcom/sonymobile/cinemapro/common/util/debug/DebugParameterUtils;->INSTANCE:Lcom/sonymobile/cinemapro/common/util/debug/DebugParameterUtils;

    iget-object v1, p0, Lcom/sonymobile/cinemapro/AutoPowerOffTimer;->mContext:Landroid/content/Context;

    invoke-virtual {v0, v1}, Lcom/sonymobile/cinemapro/common/util/debug/DebugParameterUtils;->isAutoPowerOffDisabled(Landroid/content/Context;)Z

    move-result v0
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    if-eqz v0, :cond_0

    .line 86
    monitor-exit p0

    return-void

    .line 89
    :cond_0
    :try_start_1
    iget-boolean v0, p0, Lcom/sonymobile/cinemapro/AutoPowerOffTimer;->mIsAutoPowerOffTimerEnabled:Z
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    if-nez v0, :cond_1

    .line 90
    monitor-exit p0

    return-void

    .line 93
    :cond_1
    :try_start_2
    invoke-static {}, Landroid/os/SystemClock;->uptimeMillis()J

    move-result-wide v0

    iput-wide v0, p0, Lcom/sonymobile/cinemapro/AutoPowerOffTimer;->mStartTimeMillis:J

    const v0, 0x8b290

    .line 98
    invoke-direct {p0, v0}, Lcom/sonymobile/cinemapro/AutoPowerOffTimer;->startAutoPowerOffWarning(I)Z
    :try_end_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_0

    .line 101
    monitor-exit p0

    return-void

    :catchall_0
    move-exception v0

    monitor-exit p0

    throw v0
.end method

.method private declared-synchronized startAutoPowerOffWarning(I)Z
    .locals 5

    monitor-enter p0

    .line 114
    :try_start_0
    iget-object v0, p0, Lcom/sonymobile/cinemapro/AutoPowerOffTimer;->mTimer:Ljava/util/Timer;

    if-nez v0, :cond_0

    .line 116
    new-instance v0, Ljava/util/Timer;

    const/4 v1, 0x1

    invoke-direct {v0, v1}, Ljava/util/Timer;-><init>(Z)V

    iput-object v0, p0, Lcom/sonymobile/cinemapro/AutoPowerOffTimer;->mTimer:Ljava/util/Timer;

    .line 119
    new-instance v2, Lcom/sonymobile/cinemapro/AutoPowerOffTimer$AutoPowerOffWarningTask;

    const/4 v3, 0x0

    invoke-direct {v2, p0, v3}, Lcom/sonymobile/cinemapro/AutoPowerOffTimer$AutoPowerOffWarningTask;-><init>(Lcom/sonymobile/cinemapro/AutoPowerOffTimer;Lcom/sonymobile/cinemapro/AutoPowerOffTimer$AutoPowerOffWarningTask-IA;)V

    int-to-long v3, p1

    invoke-virtual {v0, v2, v3, v4}, Ljava/util/Timer;->schedule(Ljava/util/TimerTask;J)V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 120
    monitor-exit p0

    return v1

    .line 122
    :cond_0
    monitor-exit p0

    const/4 p0, 0x0

    return p0

    :catchall_0
    move-exception p1

    monitor-exit p0

    throw p1
.end method

.method private final declared-synchronized stopAutoPowerOffTimer()V
    .locals 1

    monitor-enter p0

    .line 104
    :try_start_0
    iget-object v0, p0, Lcom/sonymobile/cinemapro/AutoPowerOffTimer;->mTimer:Ljava/util/Timer;

    if-eqz v0, :cond_0

    .line 105
    invoke-virtual {v0}, Ljava/util/Timer;->cancel()V

    .line 106
    iget-object v0, p0, Lcom/sonymobile/cinemapro/AutoPowerOffTimer;->mTimer:Ljava/util/Timer;

    invoke-virtual {v0}, Ljava/util/Timer;->purge()I

    const/4 v0, 0x0

    .line 107
    iput-object v0, p0, Lcom/sonymobile/cinemapro/AutoPowerOffTimer;->mTimer:Ljava/util/Timer;
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 109
    :cond_0
    monitor-exit p0

    return-void

    :catchall_0
    move-exception v0

    monitor-exit p0

    throw v0
.end method


# virtual methods
.method public final disableAutoPowerOffTimer()V
    .locals 1

    .line 60
    sget-boolean v0, Lcom/sonymobile/cinemapro/common/util/CamLog;->VERBOSE:Z

    if-eqz v0, :cond_0

    const-string v0, "disableAutoPowerOffTimer()"

    filled-new-array {v0}, [Ljava/lang/String;

    move-result-object v0

    invoke-static {v0}, Lcom/sonymobile/cinemapro/common/util/CamLog;->d([Ljava/lang/String;)V

    .line 61
    :cond_0
    iget-object v0, p0, Lcom/sonymobile/cinemapro/AutoPowerOffTimer;->mHandler:Lcom/sonymobile/cinemapro/AutoPowerOffTimer$AutoPowerOffHandler;

    invoke-virtual {v0}, Lcom/sonymobile/cinemapro/AutoPowerOffTimer$AutoPowerOffHandler;->removeAllMessages()V

    .line 62
    invoke-direct {p0}, Lcom/sonymobile/cinemapro/AutoPowerOffTimer;->stopAutoPowerOffTimer()V

    const/4 v0, 0x0

    .line 63
    iput-boolean v0, p0, Lcom/sonymobile/cinemapro/AutoPowerOffTimer;->mIsAutoPowerOffTimerEnabled:Z

    return-void
.end method

.method public final enableAutoPowerOffTimer()V
    .locals 1

    .line 51
    sget-boolean v0, Lcom/sonymobile/cinemapro/common/util/CamLog;->VERBOSE:Z

    if-eqz v0, :cond_0

    const-string v0, "enableAutoPowerOffTimer()"

    filled-new-array {v0}, [Ljava/lang/String;

    move-result-object v0

    invoke-static {v0}, Lcom/sonymobile/cinemapro/common/util/CamLog;->d([Ljava/lang/String;)V

    :cond_0
    const/4 v0, 0x1

    .line 52
    iput-boolean v0, p0, Lcom/sonymobile/cinemapro/AutoPowerOffTimer;->mIsAutoPowerOffTimerEnabled:Z

    .line 53
    invoke-direct {p0}, Lcom/sonymobile/cinemapro/AutoPowerOffTimer;->startAutoPowerOffTimer()V

    return-void
.end method

.method public final declared-synchronized restartAutoPowerOffTimer()V
    .locals 4

    monitor-enter p0

    .line 72
    :try_start_0
    invoke-static {}, Landroid/os/SystemClock;->uptimeMillis()J

    move-result-wide v0

    iget-wide v2, p0, Lcom/sonymobile/cinemapro/AutoPowerOffTimer;->mStartTimeMillis:J
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    sub-long/2addr v0, v2

    const-wide/16 v2, 0x3e8

    cmp-long v0, v0, v2

    if-gez v0, :cond_0

    .line 74
    monitor-exit p0

    return-void

    .line 77
    :cond_0
    :try_start_1
    sget-boolean v0, Lcom/sonymobile/cinemapro/common/util/CamLog;->VERBOSE:Z

    if-eqz v0, :cond_1

    const/4 v0, 0x1

    new-array v0, v0, [Ljava/lang/String;

    const-string v1, "restartAutoPowerOffTimer()"

    const/4 v2, 0x0

    aput-object v1, v0, v2

    invoke-static {v0}, Lcom/sonymobile/cinemapro/common/util/CamLog;->d([Ljava/lang/String;)V

    .line 78
    :cond_1
    iget-object v0, p0, Lcom/sonymobile/cinemapro/AutoPowerOffTimer;->mHandler:Lcom/sonymobile/cinemapro/AutoPowerOffTimer$AutoPowerOffHandler;

    invoke-virtual {v0}, Lcom/sonymobile/cinemapro/AutoPowerOffTimer$AutoPowerOffHandler;->removeAllMessages()V

    .line 79
    invoke-direct {p0}, Lcom/sonymobile/cinemapro/AutoPowerOffTimer;->stopAutoPowerOffTimer()V

    .line 80
    invoke-direct {p0}, Lcom/sonymobile/cinemapro/AutoPowerOffTimer;->startAutoPowerOffTimer()V

    .line 81
    iget-object v0, p0, Lcom/sonymobile/cinemapro/AutoPowerOffTimer;->mListener:Lcom/sonymobile/cinemapro/AutoPowerOffTimer$AutoPowerOffListener;

    invoke-interface {v0}, Lcom/sonymobile/cinemapro/AutoPowerOffTimer$AutoPowerOffListener;->onAutoPowerOffTimerRestarted()V
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    .line 82
    monitor-exit p0

    return-void

    :catchall_0
    move-exception v0

    monitor-exit p0

    throw v0
.end method
