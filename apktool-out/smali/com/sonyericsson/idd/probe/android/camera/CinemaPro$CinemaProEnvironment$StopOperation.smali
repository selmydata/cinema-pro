.class public final enum Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProEnvironment$StopOperation;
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
    name = "StopOperation"
.end annotation

.annotation system Ldalvik/annotation/Signature;
    value = {
        "Ljava/lang/Enum<",
        "Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProEnvironment$StopOperation;",
        ">;",
        "Lcom/google/protobuf/Internal$EnumLite;"
    }
.end annotation


# static fields
.field private static final synthetic $VALUES:[Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProEnvironment$StopOperation;

.field public static final enum THERMAL_STOP:Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProEnvironment$StopOperation;

.field public static final enum USER_STOP:Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProEnvironment$StopOperation;

.field private static internalValueMap:Lcom/google/protobuf/Internal$EnumLiteMap;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Lcom/google/protobuf/Internal$EnumLiteMap<",
            "Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProEnvironment$StopOperation;",
            ">;"
        }
    .end annotation
.end field


# instance fields
.field private final index:I

.field private final value:I


# direct methods
.method private static synthetic $values()[Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProEnvironment$StopOperation;
    .locals 2

    .line 3038
    sget-object v0, Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProEnvironment$StopOperation;->USER_STOP:Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProEnvironment$StopOperation;

    sget-object v1, Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProEnvironment$StopOperation;->THERMAL_STOP:Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProEnvironment$StopOperation;

    filled-new-array {v0, v1}, [Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProEnvironment$StopOperation;

    move-result-object v0

    return-object v0
.end method

.method static constructor <clinit>()V
    .locals 3

    .line 3040
    new-instance v0, Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProEnvironment$StopOperation;

    const-string v1, "USER_STOP"

    const/4 v2, 0x0

    invoke-direct {v0, v1, v2, v2, v2}, Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProEnvironment$StopOperation;-><init>(Ljava/lang/String;III)V

    sput-object v0, Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProEnvironment$StopOperation;->USER_STOP:Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProEnvironment$StopOperation;

    .line 3041
    new-instance v0, Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProEnvironment$StopOperation;

    const-string v1, "THERMAL_STOP"

    const/4 v2, 0x1

    invoke-direct {v0, v1, v2, v2, v2}, Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProEnvironment$StopOperation;-><init>(Ljava/lang/String;III)V

    sput-object v0, Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProEnvironment$StopOperation;->THERMAL_STOP:Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProEnvironment$StopOperation;

    .line 3038
    invoke-static {}, Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProEnvironment$StopOperation;->$values()[Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProEnvironment$StopOperation;

    move-result-object v0

    sput-object v0, Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProEnvironment$StopOperation;->$VALUES:[Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProEnvironment$StopOperation;

    .line 3060
    new-instance v0, Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProEnvironment$StopOperation$1;

    invoke-direct {v0}, Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProEnvironment$StopOperation$1;-><init>()V

    sput-object v0, Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProEnvironment$StopOperation;->internalValueMap:Lcom/google/protobuf/Internal$EnumLiteMap;

    return-void
.end method

.method private constructor <init>(Ljava/lang/String;III)V
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(II)V"
        }
    .end annotation

    .line 3069
    invoke-direct {p0, p1, p2}, Ljava/lang/Enum;-><init>(Ljava/lang/String;I)V

    .line 3070
    iput p3, p0, Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProEnvironment$StopOperation;->index:I

    .line 3071
    iput p4, p0, Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProEnvironment$StopOperation;->value:I

    return-void
.end method

.method public static internalGetValueMap()Lcom/google/protobuf/Internal$EnumLiteMap;
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Lcom/google/protobuf/Internal$EnumLiteMap<",
            "Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProEnvironment$StopOperation;",
            ">;"
        }
    .end annotation

    .line 3057
    sget-object v0, Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProEnvironment$StopOperation;->internalValueMap:Lcom/google/protobuf/Internal$EnumLiteMap;

    return-object v0
.end method

.method public static valueOf(I)Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProEnvironment$StopOperation;
    .locals 1

    if-eqz p0, :cond_1

    const/4 v0, 0x1

    if-eq p0, v0, :cond_0

    const/4 p0, 0x0

    return-object p0

    .line 3050
    :cond_0
    sget-object p0, Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProEnvironment$StopOperation;->THERMAL_STOP:Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProEnvironment$StopOperation;

    return-object p0

    .line 3049
    :cond_1
    sget-object p0, Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProEnvironment$StopOperation;->USER_STOP:Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProEnvironment$StopOperation;

    return-object p0
.end method

.method public static valueOf(Ljava/lang/String;)Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProEnvironment$StopOperation;
    .locals 1

    .line 3038
    const-class v0, Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProEnvironment$StopOperation;

    invoke-static {v0, p0}, Ljava/lang/Enum;->valueOf(Ljava/lang/Class;Ljava/lang/String;)Ljava/lang/Enum;

    move-result-object p0

    check-cast p0, Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProEnvironment$StopOperation;

    return-object p0
.end method

.method public static values()[Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProEnvironment$StopOperation;
    .locals 1

    .line 3038
    sget-object v0, Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProEnvironment$StopOperation;->$VALUES:[Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProEnvironment$StopOperation;

    invoke-virtual {v0}, [Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProEnvironment$StopOperation;->clone()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, [Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProEnvironment$StopOperation;

    return-object v0
.end method


# virtual methods
.method public final getNumber()I
    .locals 0

    .line 3045
    iget p0, p0, Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProEnvironment$StopOperation;->value:I

    return p0
.end method
