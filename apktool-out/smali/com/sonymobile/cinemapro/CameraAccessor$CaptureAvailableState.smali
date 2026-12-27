.class public final enum Lcom/sonymobile/cinemapro/CameraAccessor$CaptureAvailableState;
.super Ljava/lang/Enum;
.source "CameraAccessor.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/sonymobile/cinemapro/CameraAccessor;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x4019
    name = "CaptureAvailableState"
.end annotation

.annotation system Ldalvik/annotation/Signature;
    value = {
        "Ljava/lang/Enum<",
        "Lcom/sonymobile/cinemapro/CameraAccessor$CaptureAvailableState;",
        ">;"
    }
.end annotation


# static fields
.field private static final synthetic $VALUES:[Lcom/sonymobile/cinemapro/CameraAccessor$CaptureAvailableState;

.field public static final enum AVAILABLE:Lcom/sonymobile/cinemapro/CameraAccessor$CaptureAvailableState;

.field public static final enum UNAVAILABLE_CAMERA_NOT_PREPARE:Lcom/sonymobile/cinemapro/CameraAccessor$CaptureAvailableState;

.field public static final enum UNAVAILABLE_CAPTURE_PREPARING:Lcom/sonymobile/cinemapro/CameraAccessor$CaptureAvailableState;

.field public static final enum UNAVAILABLE_CAPTURING:Lcom/sonymobile/cinemapro/CameraAccessor$CaptureAvailableState;

.field public static final enum UNAVAILABLE_CLIP_MAX_GRAB:Lcom/sonymobile/cinemapro/CameraAccessor$CaptureAvailableState;

.field public static final enum UNAVAILABLE_CLIP_MAX_RECORD:Lcom/sonymobile/cinemapro/CameraAccessor$CaptureAvailableState;

.field public static final enum UNAVAILABLE_INTERNAL_STORAGE_FULL:Lcom/sonymobile/cinemapro/CameraAccessor$CaptureAvailableState;

.field public static final enum UNAVAILABLE_INTERNAL_STORAGE_REMOVED:Lcom/sonymobile/cinemapro/CameraAccessor$CaptureAvailableState;

.field public static final enum UNAVAILABLE_PEAKING_ON:Lcom/sonymobile/cinemapro/CameraAccessor$CaptureAvailableState;

.field public static final enum UNAVAILABLE_SD_STORAGE_FULL:Lcom/sonymobile/cinemapro/CameraAccessor$CaptureAvailableState;

.field public static final enum UNAVAILABLE_SD_STORAGE_REMOVED:Lcom/sonymobile/cinemapro/CameraAccessor$CaptureAvailableState;

.field public static final enum UNAVAILABLE_UNKNOWN:Lcom/sonymobile/cinemapro/CameraAccessor$CaptureAvailableState;


# direct methods
.method private static synthetic $values()[Lcom/sonymobile/cinemapro/CameraAccessor$CaptureAvailableState;
    .locals 12

    .line 485
    sget-object v0, Lcom/sonymobile/cinemapro/CameraAccessor$CaptureAvailableState;->AVAILABLE:Lcom/sonymobile/cinemapro/CameraAccessor$CaptureAvailableState;

    sget-object v1, Lcom/sonymobile/cinemapro/CameraAccessor$CaptureAvailableState;->UNAVAILABLE_UNKNOWN:Lcom/sonymobile/cinemapro/CameraAccessor$CaptureAvailableState;

    sget-object v2, Lcom/sonymobile/cinemapro/CameraAccessor$CaptureAvailableState;->UNAVAILABLE_CAMERA_NOT_PREPARE:Lcom/sonymobile/cinemapro/CameraAccessor$CaptureAvailableState;

    sget-object v3, Lcom/sonymobile/cinemapro/CameraAccessor$CaptureAvailableState;->UNAVAILABLE_CLIP_MAX_GRAB:Lcom/sonymobile/cinemapro/CameraAccessor$CaptureAvailableState;

    sget-object v4, Lcom/sonymobile/cinemapro/CameraAccessor$CaptureAvailableState;->UNAVAILABLE_CLIP_MAX_RECORD:Lcom/sonymobile/cinemapro/CameraAccessor$CaptureAvailableState;

    sget-object v5, Lcom/sonymobile/cinemapro/CameraAccessor$CaptureAvailableState;->UNAVAILABLE_INTERNAL_STORAGE_FULL:Lcom/sonymobile/cinemapro/CameraAccessor$CaptureAvailableState;

    sget-object v6, Lcom/sonymobile/cinemapro/CameraAccessor$CaptureAvailableState;->UNAVAILABLE_INTERNAL_STORAGE_REMOVED:Lcom/sonymobile/cinemapro/CameraAccessor$CaptureAvailableState;

    sget-object v7, Lcom/sonymobile/cinemapro/CameraAccessor$CaptureAvailableState;->UNAVAILABLE_SD_STORAGE_FULL:Lcom/sonymobile/cinemapro/CameraAccessor$CaptureAvailableState;

    sget-object v8, Lcom/sonymobile/cinemapro/CameraAccessor$CaptureAvailableState;->UNAVAILABLE_SD_STORAGE_REMOVED:Lcom/sonymobile/cinemapro/CameraAccessor$CaptureAvailableState;

    sget-object v9, Lcom/sonymobile/cinemapro/CameraAccessor$CaptureAvailableState;->UNAVAILABLE_CAPTURE_PREPARING:Lcom/sonymobile/cinemapro/CameraAccessor$CaptureAvailableState;

    sget-object v10, Lcom/sonymobile/cinemapro/CameraAccessor$CaptureAvailableState;->UNAVAILABLE_CAPTURING:Lcom/sonymobile/cinemapro/CameraAccessor$CaptureAvailableState;

    sget-object v11, Lcom/sonymobile/cinemapro/CameraAccessor$CaptureAvailableState;->UNAVAILABLE_PEAKING_ON:Lcom/sonymobile/cinemapro/CameraAccessor$CaptureAvailableState;

    filled-new-array/range {v0 .. v11}, [Lcom/sonymobile/cinemapro/CameraAccessor$CaptureAvailableState;

    move-result-object v0

    return-object v0
.end method

.method static constructor <clinit>()V
    .locals 3

    .line 486
    new-instance v0, Lcom/sonymobile/cinemapro/CameraAccessor$CaptureAvailableState;

    const-string v1, "AVAILABLE"

    const/4 v2, 0x0

    invoke-direct {v0, v1, v2}, Lcom/sonymobile/cinemapro/CameraAccessor$CaptureAvailableState;-><init>(Ljava/lang/String;I)V

    sput-object v0, Lcom/sonymobile/cinemapro/CameraAccessor$CaptureAvailableState;->AVAILABLE:Lcom/sonymobile/cinemapro/CameraAccessor$CaptureAvailableState;

    .line 487
    new-instance v0, Lcom/sonymobile/cinemapro/CameraAccessor$CaptureAvailableState;

    const-string v1, "UNAVAILABLE_UNKNOWN"

    const/4 v2, 0x1

    invoke-direct {v0, v1, v2}, Lcom/sonymobile/cinemapro/CameraAccessor$CaptureAvailableState;-><init>(Ljava/lang/String;I)V

    sput-object v0, Lcom/sonymobile/cinemapro/CameraAccessor$CaptureAvailableState;->UNAVAILABLE_UNKNOWN:Lcom/sonymobile/cinemapro/CameraAccessor$CaptureAvailableState;

    .line 488
    new-instance v0, Lcom/sonymobile/cinemapro/CameraAccessor$CaptureAvailableState;

    const-string v1, "UNAVAILABLE_CAMERA_NOT_PREPARE"

    const/4 v2, 0x2

    invoke-direct {v0, v1, v2}, Lcom/sonymobile/cinemapro/CameraAccessor$CaptureAvailableState;-><init>(Ljava/lang/String;I)V

    sput-object v0, Lcom/sonymobile/cinemapro/CameraAccessor$CaptureAvailableState;->UNAVAILABLE_CAMERA_NOT_PREPARE:Lcom/sonymobile/cinemapro/CameraAccessor$CaptureAvailableState;

    .line 489
    new-instance v0, Lcom/sonymobile/cinemapro/CameraAccessor$CaptureAvailableState;

    const-string v1, "UNAVAILABLE_CLIP_MAX_GRAB"

    const/4 v2, 0x3

    invoke-direct {v0, v1, v2}, Lcom/sonymobile/cinemapro/CameraAccessor$CaptureAvailableState;-><init>(Ljava/lang/String;I)V

    sput-object v0, Lcom/sonymobile/cinemapro/CameraAccessor$CaptureAvailableState;->UNAVAILABLE_CLIP_MAX_GRAB:Lcom/sonymobile/cinemapro/CameraAccessor$CaptureAvailableState;

    .line 490
    new-instance v0, Lcom/sonymobile/cinemapro/CameraAccessor$CaptureAvailableState;

    const-string v1, "UNAVAILABLE_CLIP_MAX_RECORD"

    const/4 v2, 0x4

    invoke-direct {v0, v1, v2}, Lcom/sonymobile/cinemapro/CameraAccessor$CaptureAvailableState;-><init>(Ljava/lang/String;I)V

    sput-object v0, Lcom/sonymobile/cinemapro/CameraAccessor$CaptureAvailableState;->UNAVAILABLE_CLIP_MAX_RECORD:Lcom/sonymobile/cinemapro/CameraAccessor$CaptureAvailableState;

    .line 491
    new-instance v0, Lcom/sonymobile/cinemapro/CameraAccessor$CaptureAvailableState;

    const-string v1, "UNAVAILABLE_INTERNAL_STORAGE_FULL"

    const/4 v2, 0x5

    invoke-direct {v0, v1, v2}, Lcom/sonymobile/cinemapro/CameraAccessor$CaptureAvailableState;-><init>(Ljava/lang/String;I)V

    sput-object v0, Lcom/sonymobile/cinemapro/CameraAccessor$CaptureAvailableState;->UNAVAILABLE_INTERNAL_STORAGE_FULL:Lcom/sonymobile/cinemapro/CameraAccessor$CaptureAvailableState;

    .line 492
    new-instance v0, Lcom/sonymobile/cinemapro/CameraAccessor$CaptureAvailableState;

    const-string v1, "UNAVAILABLE_INTERNAL_STORAGE_REMOVED"

    const/4 v2, 0x6

    invoke-direct {v0, v1, v2}, Lcom/sonymobile/cinemapro/CameraAccessor$CaptureAvailableState;-><init>(Ljava/lang/String;I)V

    sput-object v0, Lcom/sonymobile/cinemapro/CameraAccessor$CaptureAvailableState;->UNAVAILABLE_INTERNAL_STORAGE_REMOVED:Lcom/sonymobile/cinemapro/CameraAccessor$CaptureAvailableState;

    .line 493
    new-instance v0, Lcom/sonymobile/cinemapro/CameraAccessor$CaptureAvailableState;

    const-string v1, "UNAVAILABLE_SD_STORAGE_FULL"

    const/4 v2, 0x7

    invoke-direct {v0, v1, v2}, Lcom/sonymobile/cinemapro/CameraAccessor$CaptureAvailableState;-><init>(Ljava/lang/String;I)V

    sput-object v0, Lcom/sonymobile/cinemapro/CameraAccessor$CaptureAvailableState;->UNAVAILABLE_SD_STORAGE_FULL:Lcom/sonymobile/cinemapro/CameraAccessor$CaptureAvailableState;

    .line 494
    new-instance v0, Lcom/sonymobile/cinemapro/CameraAccessor$CaptureAvailableState;

    const-string v1, "UNAVAILABLE_SD_STORAGE_REMOVED"

    const/16 v2, 0x8

    invoke-direct {v0, v1, v2}, Lcom/sonymobile/cinemapro/CameraAccessor$CaptureAvailableState;-><init>(Ljava/lang/String;I)V

    sput-object v0, Lcom/sonymobile/cinemapro/CameraAccessor$CaptureAvailableState;->UNAVAILABLE_SD_STORAGE_REMOVED:Lcom/sonymobile/cinemapro/CameraAccessor$CaptureAvailableState;

    .line 495
    new-instance v0, Lcom/sonymobile/cinemapro/CameraAccessor$CaptureAvailableState;

    const-string v1, "UNAVAILABLE_CAPTURE_PREPARING"

    const/16 v2, 0x9

    invoke-direct {v0, v1, v2}, Lcom/sonymobile/cinemapro/CameraAccessor$CaptureAvailableState;-><init>(Ljava/lang/String;I)V

    sput-object v0, Lcom/sonymobile/cinemapro/CameraAccessor$CaptureAvailableState;->UNAVAILABLE_CAPTURE_PREPARING:Lcom/sonymobile/cinemapro/CameraAccessor$CaptureAvailableState;

    .line 496
    new-instance v0, Lcom/sonymobile/cinemapro/CameraAccessor$CaptureAvailableState;

    const-string v1, "UNAVAILABLE_CAPTURING"

    const/16 v2, 0xa

    invoke-direct {v0, v1, v2}, Lcom/sonymobile/cinemapro/CameraAccessor$CaptureAvailableState;-><init>(Ljava/lang/String;I)V

    sput-object v0, Lcom/sonymobile/cinemapro/CameraAccessor$CaptureAvailableState;->UNAVAILABLE_CAPTURING:Lcom/sonymobile/cinemapro/CameraAccessor$CaptureAvailableState;

    .line 497
    new-instance v0, Lcom/sonymobile/cinemapro/CameraAccessor$CaptureAvailableState;

    const-string v1, "UNAVAILABLE_PEAKING_ON"

    const/16 v2, 0xb

    invoke-direct {v0, v1, v2}, Lcom/sonymobile/cinemapro/CameraAccessor$CaptureAvailableState;-><init>(Ljava/lang/String;I)V

    sput-object v0, Lcom/sonymobile/cinemapro/CameraAccessor$CaptureAvailableState;->UNAVAILABLE_PEAKING_ON:Lcom/sonymobile/cinemapro/CameraAccessor$CaptureAvailableState;

    .line 485
    invoke-static {}, Lcom/sonymobile/cinemapro/CameraAccessor$CaptureAvailableState;->$values()[Lcom/sonymobile/cinemapro/CameraAccessor$CaptureAvailableState;

    move-result-object v0

    sput-object v0, Lcom/sonymobile/cinemapro/CameraAccessor$CaptureAvailableState;->$VALUES:[Lcom/sonymobile/cinemapro/CameraAccessor$CaptureAvailableState;

    return-void
.end method

.method private constructor <init>(Ljava/lang/String;I)V
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()V"
        }
    .end annotation

    .line 485
    invoke-direct {p0, p1, p2}, Ljava/lang/Enum;-><init>(Ljava/lang/String;I)V

    return-void
.end method

.method public static valueOf(Ljava/lang/String;)Lcom/sonymobile/cinemapro/CameraAccessor$CaptureAvailableState;
    .locals 1

    .line 485
    const-class v0, Lcom/sonymobile/cinemapro/CameraAccessor$CaptureAvailableState;

    invoke-static {v0, p0}, Ljava/lang/Enum;->valueOf(Ljava/lang/Class;Ljava/lang/String;)Ljava/lang/Enum;

    move-result-object p0

    check-cast p0, Lcom/sonymobile/cinemapro/CameraAccessor$CaptureAvailableState;

    return-object p0
.end method

.method public static values()[Lcom/sonymobile/cinemapro/CameraAccessor$CaptureAvailableState;
    .locals 1

    .line 485
    sget-object v0, Lcom/sonymobile/cinemapro/CameraAccessor$CaptureAvailableState;->$VALUES:[Lcom/sonymobile/cinemapro/CameraAccessor$CaptureAvailableState;

    invoke-virtual {v0}, [Lcom/sonymobile/cinemapro/CameraAccessor$CaptureAvailableState;->clone()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, [Lcom/sonymobile/cinemapro/CameraAccessor$CaptureAvailableState;

    return-object v0
.end method


# virtual methods
.method public isAvailable()Z
    .locals 1

    .line 501
    sget-object v0, Lcom/sonymobile/cinemapro/CameraAccessor$CaptureAvailableState;->AVAILABLE:Lcom/sonymobile/cinemapro/CameraAccessor$CaptureAvailableState;

    if-ne p0, v0, :cond_0

    const/4 p0, 0x1

    goto :goto_0

    :cond_0
    const/4 p0, 0x0

    :goto_0
    return p0
.end method
