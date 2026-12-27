.class public final enum Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProSetting$FrameLine;
.super Ljava/lang/Enum;
.source "CinemaPro.java"

# interfaces
.implements Lcom/google/protobuf/Internal$EnumLite;


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProSetting;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x4019
    name = "FrameLine"
.end annotation

.annotation system Ldalvik/annotation/Signature;
    value = {
        "Ljava/lang/Enum<",
        "Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProSetting$FrameLine;",
        ">;",
        "Lcom/google/protobuf/Internal$EnumLite;"
    }
.end annotation


# static fields
.field private static final synthetic $VALUES:[Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProSetting$FrameLine;

.field public static final enum FRAMELINE_OFF:Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProSetting$FrameLine;

.field public static final enum _16_9:Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProSetting$FrameLine;

.field public static final enum _2_00_1:Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProSetting$FrameLine;

.field public static final enum _2_39_1:Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProSetting$FrameLine;

.field public static final enum _4_3:Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProSetting$FrameLine;

.field private static internalValueMap:Lcom/google/protobuf/Internal$EnumLiteMap;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Lcom/google/protobuf/Internal$EnumLiteMap<",
            "Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProSetting$FrameLine;",
            ">;"
        }
    .end annotation
.end field


# instance fields
.field private final index:I

.field private final value:I


# direct methods
.method private static synthetic $values()[Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProSetting$FrameLine;
    .locals 5

    .line 415
    sget-object v0, Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProSetting$FrameLine;->_2_39_1:Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProSetting$FrameLine;

    sget-object v1, Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProSetting$FrameLine;->_2_00_1:Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProSetting$FrameLine;

    sget-object v2, Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProSetting$FrameLine;->_16_9:Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProSetting$FrameLine;

    sget-object v3, Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProSetting$FrameLine;->_4_3:Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProSetting$FrameLine;

    sget-object v4, Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProSetting$FrameLine;->FRAMELINE_OFF:Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProSetting$FrameLine;

    filled-new-array {v0, v1, v2, v3, v4}, [Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProSetting$FrameLine;

    move-result-object v0

    return-object v0
.end method

.method static constructor <clinit>()V
    .locals 3

    .line 417
    new-instance v0, Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProSetting$FrameLine;

    const-string v1, "_2_39_1"

    const/4 v2, 0x0

    invoke-direct {v0, v1, v2, v2, v2}, Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProSetting$FrameLine;-><init>(Ljava/lang/String;III)V

    sput-object v0, Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProSetting$FrameLine;->_2_39_1:Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProSetting$FrameLine;

    .line 418
    new-instance v0, Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProSetting$FrameLine;

    const-string v1, "_2_00_1"

    const/4 v2, 0x1

    invoke-direct {v0, v1, v2, v2, v2}, Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProSetting$FrameLine;-><init>(Ljava/lang/String;III)V

    sput-object v0, Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProSetting$FrameLine;->_2_00_1:Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProSetting$FrameLine;

    .line 419
    new-instance v0, Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProSetting$FrameLine;

    const-string v1, "_16_9"

    const/4 v2, 0x2

    invoke-direct {v0, v1, v2, v2, v2}, Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProSetting$FrameLine;-><init>(Ljava/lang/String;III)V

    sput-object v0, Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProSetting$FrameLine;->_16_9:Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProSetting$FrameLine;

    .line 420
    new-instance v0, Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProSetting$FrameLine;

    const-string v1, "_4_3"

    const/4 v2, 0x3

    invoke-direct {v0, v1, v2, v2, v2}, Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProSetting$FrameLine;-><init>(Ljava/lang/String;III)V

    sput-object v0, Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProSetting$FrameLine;->_4_3:Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProSetting$FrameLine;

    .line 421
    new-instance v0, Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProSetting$FrameLine;

    const-string v1, "FRAMELINE_OFF"

    const/4 v2, 0x4

    invoke-direct {v0, v1, v2, v2, v2}, Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProSetting$FrameLine;-><init>(Ljava/lang/String;III)V

    sput-object v0, Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProSetting$FrameLine;->FRAMELINE_OFF:Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProSetting$FrameLine;

    .line 415
    invoke-static {}, Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProSetting$FrameLine;->$values()[Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProSetting$FrameLine;

    move-result-object v0

    sput-object v0, Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProSetting$FrameLine;->$VALUES:[Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProSetting$FrameLine;

    .line 443
    new-instance v0, Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProSetting$FrameLine$1;

    invoke-direct {v0}, Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProSetting$FrameLine$1;-><init>()V

    sput-object v0, Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProSetting$FrameLine;->internalValueMap:Lcom/google/protobuf/Internal$EnumLiteMap;

    return-void
.end method

.method private constructor <init>(Ljava/lang/String;III)V
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(II)V"
        }
    .end annotation

    .line 452
    invoke-direct {p0, p1, p2}, Ljava/lang/Enum;-><init>(Ljava/lang/String;I)V

    .line 453
    iput p3, p0, Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProSetting$FrameLine;->index:I

    .line 454
    iput p4, p0, Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProSetting$FrameLine;->value:I

    return-void
.end method

.method public static internalGetValueMap()Lcom/google/protobuf/Internal$EnumLiteMap;
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Lcom/google/protobuf/Internal$EnumLiteMap<",
            "Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProSetting$FrameLine;",
            ">;"
        }
    .end annotation

    .line 440
    sget-object v0, Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProSetting$FrameLine;->internalValueMap:Lcom/google/protobuf/Internal$EnumLiteMap;

    return-object v0
.end method

.method public static valueOf(I)Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProSetting$FrameLine;
    .locals 1

    if-eqz p0, :cond_4

    const/4 v0, 0x1

    if-eq p0, v0, :cond_3

    const/4 v0, 0x2

    if-eq p0, v0, :cond_2

    const/4 v0, 0x3

    if-eq p0, v0, :cond_1

    const/4 v0, 0x4

    if-eq p0, v0, :cond_0

    const/4 p0, 0x0

    return-object p0

    .line 433
    :cond_0
    sget-object p0, Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProSetting$FrameLine;->FRAMELINE_OFF:Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProSetting$FrameLine;

    return-object p0

    .line 432
    :cond_1
    sget-object p0, Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProSetting$FrameLine;->_4_3:Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProSetting$FrameLine;

    return-object p0

    .line 431
    :cond_2
    sget-object p0, Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProSetting$FrameLine;->_16_9:Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProSetting$FrameLine;

    return-object p0

    .line 430
    :cond_3
    sget-object p0, Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProSetting$FrameLine;->_2_00_1:Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProSetting$FrameLine;

    return-object p0

    .line 429
    :cond_4
    sget-object p0, Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProSetting$FrameLine;->_2_39_1:Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProSetting$FrameLine;

    return-object p0
.end method

.method public static valueOf(Ljava/lang/String;)Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProSetting$FrameLine;
    .locals 1

    .line 415
    const-class v0, Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProSetting$FrameLine;

    invoke-static {v0, p0}, Ljava/lang/Enum;->valueOf(Ljava/lang/Class;Ljava/lang/String;)Ljava/lang/Enum;

    move-result-object p0

    check-cast p0, Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProSetting$FrameLine;

    return-object p0
.end method

.method public static values()[Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProSetting$FrameLine;
    .locals 1

    .line 415
    sget-object v0, Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProSetting$FrameLine;->$VALUES:[Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProSetting$FrameLine;

    invoke-virtual {v0}, [Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProSetting$FrameLine;->clone()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, [Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProSetting$FrameLine;

    return-object v0
.end method


# virtual methods
.method public final getNumber()I
    .locals 0

    .line 425
    iget p0, p0, Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProSetting$FrameLine;->value:I

    return p0
.end method
