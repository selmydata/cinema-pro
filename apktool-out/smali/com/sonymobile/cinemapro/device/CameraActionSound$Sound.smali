.class Lcom/sonymobile/cinemapro/device/CameraActionSound$Sound;
.super Ljava/lang/Object;
.source "CameraActionSound.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/sonymobile/cinemapro/device/CameraActionSound;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0xa
    name = "Sound"
.end annotation

.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/sonymobile/cinemapro/device/CameraActionSound$Sound$State;
    }
.end annotation


# instance fields
.field private final applicationContext:Landroid/content/Context;

.field private sampleId:I

.field private final soundPool:Landroid/media/SoundPool;

.field private state:Lcom/sonymobile/cinemapro/device/CameraActionSound$Sound$State;

.field private final type:Lcom/sonymobile/cinemapro/device/CameraActionSound$Type;


# direct methods
.method static bridge synthetic -$$Nest$mgetSampleId(Lcom/sonymobile/cinemapro/device/CameraActionSound$Sound;)I
    .locals 0

    invoke-direct {p0}, Lcom/sonymobile/cinemapro/device/CameraActionSound$Sound;->getSampleId()I

    move-result p0

    return p0
.end method

.method static bridge synthetic -$$Nest$minitializeState(Lcom/sonymobile/cinemapro/device/CameraActionSound$Sound;)V
    .locals 0

    invoke-direct {p0}, Lcom/sonymobile/cinemapro/device/CameraActionSound$Sound;->initializeState()V

    return-void
.end method

.method static bridge synthetic -$$Nest$mload(Lcom/sonymobile/cinemapro/device/CameraActionSound$Sound;)V
    .locals 0

    invoke-direct {p0}, Lcom/sonymobile/cinemapro/device/CameraActionSound$Sound;->load()V

    return-void
.end method

.method static bridge synthetic -$$Nest$monLoadSuccess(Lcom/sonymobile/cinemapro/device/CameraActionSound$Sound;)V
    .locals 0

    invoke-direct {p0}, Lcom/sonymobile/cinemapro/device/CameraActionSound$Sound;->onLoadSuccess()V

    return-void
.end method

.method static bridge synthetic -$$Nest$mplay(Lcom/sonymobile/cinemapro/device/CameraActionSound$Sound;)V
    .locals 0

    invoke-direct {p0}, Lcom/sonymobile/cinemapro/device/CameraActionSound$Sound;->play()V

    return-void
.end method

.method private constructor <init>(Landroid/content/Context;Landroid/media/SoundPool;Lcom/sonymobile/cinemapro/device/CameraActionSound$Type;)V
    .locals 0

    .line 358
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 359
    iput-object p1, p0, Lcom/sonymobile/cinemapro/device/CameraActionSound$Sound;->applicationContext:Landroid/content/Context;

    .line 360
    iput-object p2, p0, Lcom/sonymobile/cinemapro/device/CameraActionSound$Sound;->soundPool:Landroid/media/SoundPool;

    .line 361
    iput-object p3, p0, Lcom/sonymobile/cinemapro/device/CameraActionSound$Sound;->type:Lcom/sonymobile/cinemapro/device/CameraActionSound$Type;

    .line 362
    invoke-direct {p0}, Lcom/sonymobile/cinemapro/device/CameraActionSound$Sound;->initializeState()V

    return-void
.end method

.method synthetic constructor <init>(Landroid/content/Context;Landroid/media/SoundPool;Lcom/sonymobile/cinemapro/device/CameraActionSound$Type;Lcom/sonymobile/cinemapro/device/CameraActionSound$Sound-IA;)V
    .locals 0

    invoke-direct {p0, p1, p2, p3}, Lcom/sonymobile/cinemapro/device/CameraActionSound$Sound;-><init>(Landroid/content/Context;Landroid/media/SoundPool;Lcom/sonymobile/cinemapro/device/CameraActionSound$Type;)V

    return-void
.end method

.method private declared-synchronized getSampleId()I
    .locals 1

    monitor-enter p0

    .line 366
    :try_start_0
    iget v0, p0, Lcom/sonymobile/cinemapro/device/CameraActionSound$Sound;->sampleId:I
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    monitor-exit p0

    return v0

    :catchall_0
    move-exception v0

    monitor-exit p0

    throw v0
.end method

.method private declared-synchronized initializeState()V
    .locals 1

    monitor-enter p0

    .line 445
    :try_start_0
    sget-object v0, Lcom/sonymobile/cinemapro/device/CameraActionSound$Sound$State;->NOT_LOADED:Lcom/sonymobile/cinemapro/device/CameraActionSound$Sound$State;

    iput-object v0, p0, Lcom/sonymobile/cinemapro/device/CameraActionSound$Sound;->state:Lcom/sonymobile/cinemapro/device/CameraActionSound$Sound$State;

    const/4 v0, 0x0

    .line 446
    iput v0, p0, Lcom/sonymobile/cinemapro/device/CameraActionSound$Sound;->sampleId:I
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 447
    monitor-exit p0

    return-void

    :catchall_0
    move-exception v0

    monitor-exit p0

    throw v0
.end method

.method private declared-synchronized load()V
    .locals 6

    const-string v0, "Failed to load: "

    const-string v1, "loadSound() called with unexpected state: "

    monitor-enter p0

    .line 373
    :try_start_0
    sget-object v2, Lcom/sonymobile/cinemapro/device/CameraActionSound$6;->$SwitchMap$com$sonymobile$cinemapro$device$CameraActionSound$Sound$State:[I

    iget-object v3, p0, Lcom/sonymobile/cinemapro/device/CameraActionSound$Sound;->state:Lcom/sonymobile/cinemapro/device/CameraActionSound$Sound$State;

    invoke-virtual {v3}, Lcom/sonymobile/cinemapro/device/CameraActionSound$Sound$State;->ordinal()I

    move-result v3

    aget v2, v2, v3

    const/4 v3, 0x0

    const/4 v4, 0x1

    if-eq v2, v4, :cond_0

    .line 394
    new-array v0, v4, [Ljava/lang/String;

    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    iget-object v1, p0, Lcom/sonymobile/cinemapro/device/CameraActionSound$Sound;->state:Lcom/sonymobile/cinemapro/device/CameraActionSound$Sound$State;

    invoke-virtual {v2, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object v1

    const-string v2, " for: "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    iget-object v2, p0, Lcom/sonymobile/cinemapro/device/CameraActionSound$Sound;->type:Lcom/sonymobile/cinemapro/device/CameraActionSound$Type;

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    aput-object v1, v0, v3

    invoke-static {v0}, Lcom/sonymobile/cinemapro/common/util/CamLog;->e([Ljava/lang/String;)V

    goto :goto_1

    .line 376
    :cond_0
    iget-object v1, p0, Lcom/sonymobile/cinemapro/device/CameraActionSound$Sound;->type:Lcom/sonymobile/cinemapro/device/CameraActionSound$Type;

    invoke-static {v1}, Lcom/sonymobile/cinemapro/device/CameraActionSound$Type;->-$$Nest$mgetSoundFile(Lcom/sonymobile/cinemapro/device/CameraActionSound$Type;)Ljava/lang/String;

    move-result-object v1

    if-eqz v1, :cond_1

    .line 378
    iget-object v2, p0, Lcom/sonymobile/cinemapro/device/CameraActionSound$Sound;->soundPool:Landroid/media/SoundPool;

    invoke-virtual {v2, v1, v4}, Landroid/media/SoundPool;->load(Ljava/lang/String;I)I

    move-result v1

    goto :goto_0

    .line 380
    :cond_1
    iget-object v1, p0, Lcom/sonymobile/cinemapro/device/CameraActionSound$Sound;->soundPool:Landroid/media/SoundPool;

    iget-object v2, p0, Lcom/sonymobile/cinemapro/device/CameraActionSound$Sound;->applicationContext:Landroid/content/Context;

    iget-object v5, p0, Lcom/sonymobile/cinemapro/device/CameraActionSound$Sound;->type:Lcom/sonymobile/cinemapro/device/CameraActionSound$Type;

    invoke-static {v5}, Lcom/sonymobile/cinemapro/device/CameraActionSound$Type;->-$$Nest$fgetresourceId(Lcom/sonymobile/cinemapro/device/CameraActionSound$Type;)I

    move-result v5

    invoke-virtual {v1, v2, v5, v4}, Landroid/media/SoundPool;->load(Landroid/content/Context;II)I

    move-result v1

    :goto_0
    if-gtz v1, :cond_2

    .line 385
    sget-boolean v1, Lcom/sonymobile/cinemapro/common/util/CamLog;->DEBUG:Z

    if-eqz v1, :cond_3

    new-array v1, v4, [Ljava/lang/String;

    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2, v0}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    iget-object v0, p0, Lcom/sonymobile/cinemapro/device/CameraActionSound$Sound;->type:Lcom/sonymobile/cinemapro/device/CameraActionSound$Type;

    invoke-virtual {v2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    aput-object v0, v1, v3

    invoke-static {v1}, Lcom/sonymobile/cinemapro/common/util/CamLog;->e([Ljava/lang/String;)V

    goto :goto_1

    .line 389
    :cond_2
    iput v1, p0, Lcom/sonymobile/cinemapro/device/CameraActionSound$Sound;->sampleId:I

    .line 390
    sget-object v0, Lcom/sonymobile/cinemapro/device/CameraActionSound$Sound$State;->LOADING:Lcom/sonymobile/cinemapro/device/CameraActionSound$Sound$State;

    iput-object v0, p0, Lcom/sonymobile/cinemapro/device/CameraActionSound$Sound;->state:Lcom/sonymobile/cinemapro/device/CameraActionSound$Sound$State;
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 398
    :cond_3
    :goto_1
    monitor-exit p0

    return-void

    :catchall_0
    move-exception v0

    monitor-exit p0

    throw v0
.end method

.method private declared-synchronized onLoadSuccess()V
    .locals 3

    const-string v0, "onLoaded() called in unexpected state:"

    monitor-enter p0

    .line 405
    :try_start_0
    sget-object v1, Lcom/sonymobile/cinemapro/device/CameraActionSound$6;->$SwitchMap$com$sonymobile$cinemapro$device$CameraActionSound$Sound$State:[I

    iget-object v2, p0, Lcom/sonymobile/cinemapro/device/CameraActionSound$Sound;->state:Lcom/sonymobile/cinemapro/device/CameraActionSound$Sound$State;

    invoke-virtual {v2}, Lcom/sonymobile/cinemapro/device/CameraActionSound$Sound$State;->ordinal()I

    move-result v2

    aget v1, v1, v2

    const/4 v2, 0x2

    if-eq v1, v2, :cond_1

    const/4 v2, 0x3

    if-eq v1, v2, :cond_0

    const/4 v1, 0x1

    .line 414
    new-array v1, v1, [Ljava/lang/String;

    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2, v0}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    iget-object v0, p0, Lcom/sonymobile/cinemapro/device/CameraActionSound$Sound;->state:Lcom/sonymobile/cinemapro/device/CameraActionSound$Sound$State;

    invoke-virtual {v2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    const/4 v2, 0x0

    aput-object v0, v1, v2

    invoke-static {v1}, Lcom/sonymobile/cinemapro/common/util/CamLog;->e([Ljava/lang/String;)V

    goto :goto_0

    .line 410
    :cond_0
    sget-object v0, Lcom/sonymobile/cinemapro/device/CameraActionSound$Sound$State;->LOADED:Lcom/sonymobile/cinemapro/device/CameraActionSound$Sound$State;

    iput-object v0, p0, Lcom/sonymobile/cinemapro/device/CameraActionSound$Sound;->state:Lcom/sonymobile/cinemapro/device/CameraActionSound$Sound$State;

    .line 411
    invoke-direct {p0}, Lcom/sonymobile/cinemapro/device/CameraActionSound$Sound;->play()V

    goto :goto_0

    .line 407
    :cond_1
    sget-object v0, Lcom/sonymobile/cinemapro/device/CameraActionSound$Sound$State;->LOADED:Lcom/sonymobile/cinemapro/device/CameraActionSound$Sound$State;

    iput-object v0, p0, Lcom/sonymobile/cinemapro/device/CameraActionSound$Sound;->state:Lcom/sonymobile/cinemapro/device/CameraActionSound$Sound$State;
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 417
    :goto_0
    monitor-exit p0

    return-void

    :catchall_0
    move-exception v0

    monitor-exit p0

    throw v0
.end method

.method private declared-synchronized play()V
    .locals 3

    const-string v0, "Failed to load sound: "

    monitor-enter p0

    .line 420
    :try_start_0
    sget-object v1, Lcom/sonymobile/cinemapro/device/CameraActionSound$6;->$SwitchMap$com$sonymobile$cinemapro$device$CameraActionSound$Sound$State:[I

    iget-object v2, p0, Lcom/sonymobile/cinemapro/device/CameraActionSound$Sound;->state:Lcom/sonymobile/cinemapro/device/CameraActionSound$Sound$State;

    invoke-virtual {v2}, Lcom/sonymobile/cinemapro/device/CameraActionSound$Sound$State;->ordinal()I

    move-result v2

    aget v1, v1, v2

    const/4 v2, 0x1

    if-eq v1, v2, :cond_2

    const/4 v0, 0x2

    if-eq v1, v0, :cond_1

    const/4 v0, 0x4

    if-eq v1, v0, :cond_0

    goto :goto_0

    .line 436
    :cond_0
    iget-object v0, p0, Lcom/sonymobile/cinemapro/device/CameraActionSound$Sound;->soundPool:Landroid/media/SoundPool;

    iget v1, p0, Lcom/sonymobile/cinemapro/device/CameraActionSound$Sound;->sampleId:I

    invoke-static {v0, v1}, Lcom/sonymobile/cinemapro/device/CameraActionSound;->-$$Nest$smplaySoundBySampleId(Landroid/media/SoundPool;I)V

    goto :goto_0

    .line 430
    :cond_1
    sget-object v0, Lcom/sonymobile/cinemapro/device/CameraActionSound$Sound$State;->LOADING_PLAY_REQUESTED:Lcom/sonymobile/cinemapro/device/CameraActionSound$Sound$State;

    iput-object v0, p0, Lcom/sonymobile/cinemapro/device/CameraActionSound$Sound;->state:Lcom/sonymobile/cinemapro/device/CameraActionSound$Sound$State;

    goto :goto_0

    .line 422
    :cond_2
    invoke-direct {p0}, Lcom/sonymobile/cinemapro/device/CameraActionSound$Sound;->load()V

    .line 423
    iget v1, p0, Lcom/sonymobile/cinemapro/device/CameraActionSound$Sound;->sampleId:I

    if-gtz v1, :cond_3

    .line 424
    new-array v1, v2, [Ljava/lang/String;

    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2, v0}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    iget-object v0, p0, Lcom/sonymobile/cinemapro/device/CameraActionSound$Sound;->type:Lcom/sonymobile/cinemapro/device/CameraActionSound$Type;

    invoke-virtual {v2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    const/4 v2, 0x0

    aput-object v0, v1, v2

    invoke-static {v1}, Lcom/sonymobile/cinemapro/common/util/CamLog;->e([Ljava/lang/String;)V

    goto :goto_0

    .line 426
    :cond_3
    sget-object v0, Lcom/sonymobile/cinemapro/device/CameraActionSound$Sound$State;->LOADING_PLAY_REQUESTED:Lcom/sonymobile/cinemapro/device/CameraActionSound$Sound$State;

    iput-object v0, p0, Lcom/sonymobile/cinemapro/device/CameraActionSound$Sound;->state:Lcom/sonymobile/cinemapro/device/CameraActionSound$Sound$State;
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 439
    :goto_0
    monitor-exit p0

    return-void

    :catchall_0
    move-exception v0

    monitor-exit p0

    throw v0
.end method
