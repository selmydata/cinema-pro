.class public final enum Lcom/sonymobile/cinemapro/controller/StateMachine$CaptureState;
.super Ljava/lang/Enum;
.source "StateMachine.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/sonymobile/cinemapro/controller/StateMachine;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x4019
    name = "CaptureState"
.end annotation

.annotation system Ldalvik/annotation/Signature;
    value = {
        "Ljava/lang/Enum<",
        "Lcom/sonymobile/cinemapro/controller/StateMachine$CaptureState;",
        ">;"
    }
.end annotation


# static fields
.field private static final synthetic $VALUES:[Lcom/sonymobile/cinemapro/controller/StateMachine$CaptureState;

.field public static final enum STATE_AWAIT_CAMERA_CLOSE_TO_SWITCH:Lcom/sonymobile/cinemapro/controller/StateMachine$CaptureState;

.field public static final enum STATE_CAMERA_SWITCHING:Lcom/sonymobile/cinemapro/controller/StateMachine$CaptureState;

.field public static final enum STATE_FATAL:Lcom/sonymobile/cinemapro/controller/StateMachine$CaptureState;

.field public static final enum STATE_FINALIZE:Lcom/sonymobile/cinemapro/controller/StateMachine$CaptureState;

.field public static final enum STATE_INITIALIZE:Lcom/sonymobile/cinemapro/controller/StateMachine$CaptureState;

.field public static final enum STATE_NONE:Lcom/sonymobile/cinemapro/controller/StateMachine$CaptureState;

.field public static final enum STATE_PAUSE:Lcom/sonymobile/cinemapro/controller/StateMachine$CaptureState;

.field public static final enum STATE_PREPARE_FOR_RECORDING:Lcom/sonymobile/cinemapro/controller/StateMachine$CaptureState;

.field public static final enum STATE_RESUME:Lcom/sonymobile/cinemapro/controller/StateMachine$CaptureState;

.field public static final enum STATE_VIDEO_READY:Lcom/sonymobile/cinemapro/controller/StateMachine$CaptureState;

.field public static final enum STATE_VIDEO_RECORDING:Lcom/sonymobile/cinemapro/controller/StateMachine$CaptureState;

.field public static final enum STATE_VIDEO_RECORDING_PAUSING:Lcom/sonymobile/cinemapro/controller/StateMachine$CaptureState;

.field public static final enum STATE_VIDEO_STOPPING:Lcom/sonymobile/cinemapro/controller/StateMachine$CaptureState;

.field public static final enum STATE_VIDEO_STORE:Lcom/sonymobile/cinemapro/controller/StateMachine$CaptureState;

.field public static final enum STATE_WARNING:Lcom/sonymobile/cinemapro/controller/StateMachine$CaptureState;


# instance fields
.field private final mIsRecordingState:Z


# direct methods
.method private static synthetic $values()[Lcom/sonymobile/cinemapro/controller/StateMachine$CaptureState;
    .locals 15

    .line 441
    sget-object v0, Lcom/sonymobile/cinemapro/controller/StateMachine$CaptureState;->STATE_NONE:Lcom/sonymobile/cinemapro/controller/StateMachine$CaptureState;

    sget-object v1, Lcom/sonymobile/cinemapro/controller/StateMachine$CaptureState;->STATE_INITIALIZE:Lcom/sonymobile/cinemapro/controller/StateMachine$CaptureState;

    sget-object v2, Lcom/sonymobile/cinemapro/controller/StateMachine$CaptureState;->STATE_RESUME:Lcom/sonymobile/cinemapro/controller/StateMachine$CaptureState;

    sget-object v3, Lcom/sonymobile/cinemapro/controller/StateMachine$CaptureState;->STATE_AWAIT_CAMERA_CLOSE_TO_SWITCH:Lcom/sonymobile/cinemapro/controller/StateMachine$CaptureState;

    sget-object v4, Lcom/sonymobile/cinemapro/controller/StateMachine$CaptureState;->STATE_CAMERA_SWITCHING:Lcom/sonymobile/cinemapro/controller/StateMachine$CaptureState;

    sget-object v5, Lcom/sonymobile/cinemapro/controller/StateMachine$CaptureState;->STATE_PREPARE_FOR_RECORDING:Lcom/sonymobile/cinemapro/controller/StateMachine$CaptureState;

    sget-object v6, Lcom/sonymobile/cinemapro/controller/StateMachine$CaptureState;->STATE_VIDEO_RECORDING:Lcom/sonymobile/cinemapro/controller/StateMachine$CaptureState;

    sget-object v7, Lcom/sonymobile/cinemapro/controller/StateMachine$CaptureState;->STATE_VIDEO_STORE:Lcom/sonymobile/cinemapro/controller/StateMachine$CaptureState;

    sget-object v8, Lcom/sonymobile/cinemapro/controller/StateMachine$CaptureState;->STATE_VIDEO_STOPPING:Lcom/sonymobile/cinemapro/controller/StateMachine$CaptureState;

    sget-object v9, Lcom/sonymobile/cinemapro/controller/StateMachine$CaptureState;->STATE_PAUSE:Lcom/sonymobile/cinemapro/controller/StateMachine$CaptureState;

    sget-object v10, Lcom/sonymobile/cinemapro/controller/StateMachine$CaptureState;->STATE_WARNING:Lcom/sonymobile/cinemapro/controller/StateMachine$CaptureState;

    sget-object v11, Lcom/sonymobile/cinemapro/controller/StateMachine$CaptureState;->STATE_FINALIZE:Lcom/sonymobile/cinemapro/controller/StateMachine$CaptureState;

    sget-object v12, Lcom/sonymobile/cinemapro/controller/StateMachine$CaptureState;->STATE_VIDEO_RECORDING_PAUSING:Lcom/sonymobile/cinemapro/controller/StateMachine$CaptureState;

    sget-object v13, Lcom/sonymobile/cinemapro/controller/StateMachine$CaptureState;->STATE_VIDEO_READY:Lcom/sonymobile/cinemapro/controller/StateMachine$CaptureState;

    sget-object v14, Lcom/sonymobile/cinemapro/controller/StateMachine$CaptureState;->STATE_FATAL:Lcom/sonymobile/cinemapro/controller/StateMachine$CaptureState;

    filled-new-array/range {v0 .. v14}, [Lcom/sonymobile/cinemapro/controller/StateMachine$CaptureState;

    move-result-object v0

    return-object v0
.end method

.method static bridge synthetic -$$Nest$misRecording(Lcom/sonymobile/cinemapro/controller/StateMachine$CaptureState;)Z
    .locals 0

    invoke-direct {p0}, Lcom/sonymobile/cinemapro/controller/StateMachine$CaptureState;->isRecording()Z

    move-result p0

    return p0
.end method

.method static constructor <clinit>()V
    .locals 5

    .line 442
    new-instance v0, Lcom/sonymobile/cinemapro/controller/StateMachine$CaptureState;

    const-string v1, "STATE_NONE"

    const/4 v2, 0x0

    invoke-direct {v0, v1, v2, v2}, Lcom/sonymobile/cinemapro/controller/StateMachine$CaptureState;-><init>(Ljava/lang/String;IZ)V

    sput-object v0, Lcom/sonymobile/cinemapro/controller/StateMachine$CaptureState;->STATE_NONE:Lcom/sonymobile/cinemapro/controller/StateMachine$CaptureState;

    .line 443
    new-instance v0, Lcom/sonymobile/cinemapro/controller/StateMachine$CaptureState;

    const-string v1, "STATE_INITIALIZE"

    const/4 v3, 0x1

    invoke-direct {v0, v1, v3, v2}, Lcom/sonymobile/cinemapro/controller/StateMachine$CaptureState;-><init>(Ljava/lang/String;IZ)V

    sput-object v0, Lcom/sonymobile/cinemapro/controller/StateMachine$CaptureState;->STATE_INITIALIZE:Lcom/sonymobile/cinemapro/controller/StateMachine$CaptureState;

    .line 444
    new-instance v0, Lcom/sonymobile/cinemapro/controller/StateMachine$CaptureState;

    const-string v1, "STATE_RESUME"

    const/4 v4, 0x2

    invoke-direct {v0, v1, v4, v2}, Lcom/sonymobile/cinemapro/controller/StateMachine$CaptureState;-><init>(Ljava/lang/String;IZ)V

    sput-object v0, Lcom/sonymobile/cinemapro/controller/StateMachine$CaptureState;->STATE_RESUME:Lcom/sonymobile/cinemapro/controller/StateMachine$CaptureState;

    .line 445
    new-instance v0, Lcom/sonymobile/cinemapro/controller/StateMachine$CaptureState;

    const-string v1, "STATE_AWAIT_CAMERA_CLOSE_TO_SWITCH"

    const/4 v4, 0x3

    invoke-direct {v0, v1, v4, v2}, Lcom/sonymobile/cinemapro/controller/StateMachine$CaptureState;-><init>(Ljava/lang/String;IZ)V

    sput-object v0, Lcom/sonymobile/cinemapro/controller/StateMachine$CaptureState;->STATE_AWAIT_CAMERA_CLOSE_TO_SWITCH:Lcom/sonymobile/cinemapro/controller/StateMachine$CaptureState;

    .line 446
    new-instance v0, Lcom/sonymobile/cinemapro/controller/StateMachine$CaptureState;

    const-string v1, "STATE_CAMERA_SWITCHING"

    const/4 v4, 0x4

    invoke-direct {v0, v1, v4, v2}, Lcom/sonymobile/cinemapro/controller/StateMachine$CaptureState;-><init>(Ljava/lang/String;IZ)V

    sput-object v0, Lcom/sonymobile/cinemapro/controller/StateMachine$CaptureState;->STATE_CAMERA_SWITCHING:Lcom/sonymobile/cinemapro/controller/StateMachine$CaptureState;

    .line 447
    new-instance v0, Lcom/sonymobile/cinemapro/controller/StateMachine$CaptureState;

    const-string v1, "STATE_PREPARE_FOR_RECORDING"

    const/4 v4, 0x5

    invoke-direct {v0, v1, v4, v3}, Lcom/sonymobile/cinemapro/controller/StateMachine$CaptureState;-><init>(Ljava/lang/String;IZ)V

    sput-object v0, Lcom/sonymobile/cinemapro/controller/StateMachine$CaptureState;->STATE_PREPARE_FOR_RECORDING:Lcom/sonymobile/cinemapro/controller/StateMachine$CaptureState;

    .line 448
    new-instance v0, Lcom/sonymobile/cinemapro/controller/StateMachine$CaptureState;

    const-string v1, "STATE_VIDEO_RECORDING"

    const/4 v4, 0x6

    invoke-direct {v0, v1, v4, v3}, Lcom/sonymobile/cinemapro/controller/StateMachine$CaptureState;-><init>(Ljava/lang/String;IZ)V

    sput-object v0, Lcom/sonymobile/cinemapro/controller/StateMachine$CaptureState;->STATE_VIDEO_RECORDING:Lcom/sonymobile/cinemapro/controller/StateMachine$CaptureState;

    .line 449
    new-instance v0, Lcom/sonymobile/cinemapro/controller/StateMachine$CaptureState;

    const-string v1, "STATE_VIDEO_STORE"

    const/4 v4, 0x7

    invoke-direct {v0, v1, v4, v3}, Lcom/sonymobile/cinemapro/controller/StateMachine$CaptureState;-><init>(Ljava/lang/String;IZ)V

    sput-object v0, Lcom/sonymobile/cinemapro/controller/StateMachine$CaptureState;->STATE_VIDEO_STORE:Lcom/sonymobile/cinemapro/controller/StateMachine$CaptureState;

    .line 450
    new-instance v0, Lcom/sonymobile/cinemapro/controller/StateMachine$CaptureState;

    const-string v1, "STATE_VIDEO_STOPPING"

    const/16 v4, 0x8

    invoke-direct {v0, v1, v4, v3}, Lcom/sonymobile/cinemapro/controller/StateMachine$CaptureState;-><init>(Ljava/lang/String;IZ)V

    sput-object v0, Lcom/sonymobile/cinemapro/controller/StateMachine$CaptureState;->STATE_VIDEO_STOPPING:Lcom/sonymobile/cinemapro/controller/StateMachine$CaptureState;

    .line 451
    new-instance v0, Lcom/sonymobile/cinemapro/controller/StateMachine$CaptureState;

    const-string v1, "STATE_PAUSE"

    const/16 v4, 0x9

    invoke-direct {v0, v1, v4, v2}, Lcom/sonymobile/cinemapro/controller/StateMachine$CaptureState;-><init>(Ljava/lang/String;IZ)V

    sput-object v0, Lcom/sonymobile/cinemapro/controller/StateMachine$CaptureState;->STATE_PAUSE:Lcom/sonymobile/cinemapro/controller/StateMachine$CaptureState;

    .line 452
    new-instance v0, Lcom/sonymobile/cinemapro/controller/StateMachine$CaptureState;

    const-string v1, "STATE_WARNING"

    const/16 v4, 0xa

    invoke-direct {v0, v1, v4, v2}, Lcom/sonymobile/cinemapro/controller/StateMachine$CaptureState;-><init>(Ljava/lang/String;IZ)V

    sput-object v0, Lcom/sonymobile/cinemapro/controller/StateMachine$CaptureState;->STATE_WARNING:Lcom/sonymobile/cinemapro/controller/StateMachine$CaptureState;

    .line 453
    new-instance v0, Lcom/sonymobile/cinemapro/controller/StateMachine$CaptureState;

    const-string v1, "STATE_FINALIZE"

    const/16 v4, 0xb

    invoke-direct {v0, v1, v4, v2}, Lcom/sonymobile/cinemapro/controller/StateMachine$CaptureState;-><init>(Ljava/lang/String;IZ)V

    sput-object v0, Lcom/sonymobile/cinemapro/controller/StateMachine$CaptureState;->STATE_FINALIZE:Lcom/sonymobile/cinemapro/controller/StateMachine$CaptureState;

    .line 454
    new-instance v0, Lcom/sonymobile/cinemapro/controller/StateMachine$CaptureState;

    const-string v1, "STATE_VIDEO_RECORDING_PAUSING"

    const/16 v4, 0xc

    invoke-direct {v0, v1, v4, v3}, Lcom/sonymobile/cinemapro/controller/StateMachine$CaptureState;-><init>(Ljava/lang/String;IZ)V

    sput-object v0, Lcom/sonymobile/cinemapro/controller/StateMachine$CaptureState;->STATE_VIDEO_RECORDING_PAUSING:Lcom/sonymobile/cinemapro/controller/StateMachine$CaptureState;

    .line 455
    new-instance v0, Lcom/sonymobile/cinemapro/controller/StateMachine$CaptureState;

    const-string v1, "STATE_VIDEO_READY"

    const/16 v3, 0xd

    invoke-direct {v0, v1, v3, v2}, Lcom/sonymobile/cinemapro/controller/StateMachine$CaptureState;-><init>(Ljava/lang/String;IZ)V

    sput-object v0, Lcom/sonymobile/cinemapro/controller/StateMachine$CaptureState;->STATE_VIDEO_READY:Lcom/sonymobile/cinemapro/controller/StateMachine$CaptureState;

    .line 456
    new-instance v0, Lcom/sonymobile/cinemapro/controller/StateMachine$CaptureState;

    const-string v1, "STATE_FATAL"

    const/16 v3, 0xe

    invoke-direct {v0, v1, v3, v2}, Lcom/sonymobile/cinemapro/controller/StateMachine$CaptureState;-><init>(Ljava/lang/String;IZ)V

    sput-object v0, Lcom/sonymobile/cinemapro/controller/StateMachine$CaptureState;->STATE_FATAL:Lcom/sonymobile/cinemapro/controller/StateMachine$CaptureState;

    .line 441
    invoke-static {}, Lcom/sonymobile/cinemapro/controller/StateMachine$CaptureState;->$values()[Lcom/sonymobile/cinemapro/controller/StateMachine$CaptureState;

    move-result-object v0

    sput-object v0, Lcom/sonymobile/cinemapro/controller/StateMachine$CaptureState;->$VALUES:[Lcom/sonymobile/cinemapro/controller/StateMachine$CaptureState;

    return-void
.end method

.method private constructor <init>(Ljava/lang/String;IZ)V
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(Z)V"
        }
    .end annotation

    .line 462
    invoke-direct {p0, p1, p2}, Ljava/lang/Enum;-><init>(Ljava/lang/String;I)V

    .line 463
    iput-boolean p3, p0, Lcom/sonymobile/cinemapro/controller/StateMachine$CaptureState;->mIsRecordingState:Z

    return-void
.end method

.method private isRecording()Z
    .locals 0

    .line 467
    iget-boolean p0, p0, Lcom/sonymobile/cinemapro/controller/StateMachine$CaptureState;->mIsRecordingState:Z

    return p0
.end method

.method public static valueOf(Ljava/lang/String;)Lcom/sonymobile/cinemapro/controller/StateMachine$CaptureState;
    .locals 1

    .line 441
    const-class v0, Lcom/sonymobile/cinemapro/controller/StateMachine$CaptureState;

    invoke-static {v0, p0}, Ljava/lang/Enum;->valueOf(Ljava/lang/Class;Ljava/lang/String;)Ljava/lang/Enum;

    move-result-object p0

    check-cast p0, Lcom/sonymobile/cinemapro/controller/StateMachine$CaptureState;

    return-object p0
.end method

.method public static values()[Lcom/sonymobile/cinemapro/controller/StateMachine$CaptureState;
    .locals 1

    .line 441
    sget-object v0, Lcom/sonymobile/cinemapro/controller/StateMachine$CaptureState;->$VALUES:[Lcom/sonymobile/cinemapro/controller/StateMachine$CaptureState;

    invoke-virtual {v0}, [Lcom/sonymobile/cinemapro/controller/StateMachine$CaptureState;->clone()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, [Lcom/sonymobile/cinemapro/controller/StateMachine$CaptureState;

    return-object v0
.end method
