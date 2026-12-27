.class public final enum Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProEnvironment$CaptureTrigger;
.super Ljava/lang/Enum;
.source "CinemaPro.java"

# interfaces
.implements Lcom/google/protobuf/Internal$EnumLite;


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProEnvironment;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x4019
    name = "CaptureTrigger"
.end annotation

.annotation system Ldalvik/annotation/Signature;
    value = {
        "Ljava/lang/Enum<",
        "Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProEnvironment$CaptureTrigger;",
        ">;",
        "Lcom/google/protobuf/Internal$EnumLite;"
    }
.end annotation


# static fields
.field private static final synthetic $VALUES:[Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProEnvironment$CaptureTrigger;

.field public static final enum CAMERA_KEY:Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProEnvironment$CaptureTrigger;

.field public static final enum SW_BUTTON:Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProEnvironment$CaptureTrigger;

.field public static final enum VOLUME_KEY:Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProEnvironment$CaptureTrigger;

.field private static internalValueMap:Lcom/google/protobuf/Internal$EnumLiteMap;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Lcom/google/protobuf/Internal$EnumLiteMap<",
            "Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProEnvironment$CaptureTrigger;",
            ">;"
        }
    .end annotation
.end field


# instance fields
.field private final index:I

.field private final value:I


# direct methods
.method private static synthetic $values()[Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProEnvironment$CaptureTrigger;
    .locals 3

    .line 3077
    sget-object v0, Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProEnvironment$CaptureTrigger;->SW_BUTTON:Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProEnvironment$CaptureTrigger;

    sget-object v1, Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProEnvironment$CaptureTrigger;->CAMERA_KEY:Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProEnvironment$CaptureTrigger;

    sget-object v2, Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProEnvironment$CaptureTrigger;->VOLUME_KEY:Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProEnvironment$CaptureTrigger;

    filled-new-array {v0, v1, v2}, [Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProEnvironment$CaptureTrigger;

    move-result-object v0

    return-object v0
.end method

.method static constructor <clinit>()V
    .locals 3

    .line 3079
    new-instance v0, Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProEnvironment$CaptureTrigger;

    const-string v1, "SW_BUTTON"

    const/4 v2, 0x0

    invoke-direct {v0, v1, v2, v2, v2}, Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProEnvironment$CaptureTrigger;-><init>(Ljava/lang/String;III)V

    sput-object v0, Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProEnvironment$CaptureTrigger;->SW_BUTTON:Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProEnvironment$CaptureTrigger;

    .line 3080
    new-instance v0, Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProEnvironment$CaptureTrigger;

    const-string v1, "CAMERA_KEY"

    const/4 v2, 0x1

    invoke-direct {v0, v1, v2, v2, v2}, Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProEnvironment$CaptureTrigger;-><init>(Ljava/lang/String;III)V

    sput-object v0, Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProEnvironment$CaptureTrigger;->CAMERA_KEY:Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProEnvironment$CaptureTrigger;

    .line 3081
    new-instance v0, Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProEnvironment$CaptureTrigger;

    const-string v1, "VOLUME_KEY"

    const/4 v2, 0x2

    invoke-direct {v0, v1, v2, v2, v2}, Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProEnvironment$CaptureTrigger;-><init>(Ljava/lang/String;III)V

    sput-object v0, Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProEnvironment$CaptureTrigger;->VOLUME_KEY:Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProEnvironment$CaptureTrigger;

    .line 3077
    invoke-static {}, Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProEnvironment$CaptureTrigger;->$values()[Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProEnvironment$CaptureTrigger;

    move-result-object v0

    sput-object v0, Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProEnvironment$CaptureTrigger;->$VALUES:[Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProEnvironment$CaptureTrigger;

    .line 3101
    new-instance v0, Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProEnvironment$CaptureTrigger$1;

    invoke-direct {v0}, Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProEnvironment$CaptureTrigger$1;-><init>()V

    sput-object v0, Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProEnvironment$CaptureTrigger;->internalValueMap:Lcom/google/protobuf/Internal$EnumLiteMap;

    return-void
.end method

.method private constructor <init>(Ljava/lang/String;III)V
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(II)V"
        }
    .end annotation

    .line 3110
    invoke-direct {p0, p1, p2}, Ljava/lang/Enum;-><init>(Ljava/lang/String;I)V

    .line 3111
    iput p3, p0, Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProEnvironment$CaptureTrigger;->index:I

    .line 3112
    iput p4, p0, Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProEnvironment$CaptureTrigger;->value:I

    return-void
.end method

.method public static internalGetValueMap()Lcom/google/protobuf/Internal$EnumLiteMap;
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Lcom/google/protobuf/Internal$EnumLiteMap<",
            "Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProEnvironment$CaptureTrigger;",
            ">;"
        }
    .end annotation

    .line 3098
    sget-object v0, Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProEnvironment$CaptureTrigger;->internalValueMap:Lcom/google/protobuf/Internal$EnumLiteMap;

    return-object v0
.end method

.method public static valueOf(I)Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProEnvironment$CaptureTrigger;
    .locals 1

    if-eqz p0, :cond_2

    const/4 v0, 0x1

    if-eq p0, v0, :cond_1

    const/4 v0, 0x2

    if-eq p0, v0, :cond_0

    const/4 p0, 0x0

    return-object p0

    .line 3091
    :cond_0
    sget-object p0, Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProEnvironment$CaptureTrigger;->VOLUME_KEY:Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProEnvironment$CaptureTrigger;

    return-object p0

    .line 3090
    :cond_1
    sget-object p0, Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProEnvironment$CaptureTrigger;->CAMERA_KEY:Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProEnvironment$CaptureTrigger;

    return-object p0

    .line 3089
    :cond_2
    sget-object p0, Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProEnvironment$CaptureTrigger;->SW_BUTTON:Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProEnvironment$CaptureTrigger;

    return-object p0
.end method

.method public static valueOf(Ljava/lang/String;)Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProEnvironment$CaptureTrigger;
    .locals 1

    .line 3077
    const-class v0, Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProEnvironment$CaptureTrigger;

    invoke-static {v0, p0}, Ljava/lang/Enum;->valueOf(Ljava/lang/Class;Ljava/lang/String;)Ljava/lang/Enum;

    move-result-object p0

    check-cast p0, Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProEnvironment$CaptureTrigger;

    return-object p0
.end method

.method public static values()[Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProEnvironment$CaptureTrigger;
    .locals 1

    .line 3077
    sget-object v0, Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProEnvironment$CaptureTrigger;->$VALUES:[Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProEnvironment$CaptureTrigger;

    invoke-virtual {v0}, [Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProEnvironment$CaptureTrigger;->clone()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, [Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProEnvironment$CaptureTrigger;

    return-object v0
.end method


# virtual methods
.method public final getNumber()I
    .locals 0

    .line 3085
    iget p0, p0, Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProEnvironment$CaptureTrigger;->value:I

    return p0
.end method
