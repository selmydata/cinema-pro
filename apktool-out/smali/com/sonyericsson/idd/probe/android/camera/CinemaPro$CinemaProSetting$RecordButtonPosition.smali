.class public final enum Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProSetting$RecordButtonPosition;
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
    name = "RecordButtonPosition"
.end annotation

.annotation system Ldalvik/annotation/Signature;
    value = {
        "Ljava/lang/Enum<",
        "Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProSetting$RecordButtonPosition;",
        ">;",
        "Lcom/google/protobuf/Internal$EnumLite;"
    }
.end annotation


# static fields
.field private static final synthetic $VALUES:[Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProSetting$RecordButtonPosition;

.field public static final enum LOWER:Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProSetting$RecordButtonPosition;

.field public static final enum UPPER:Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProSetting$RecordButtonPosition;

.field private static internalValueMap:Lcom/google/protobuf/Internal$EnumLiteMap;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Lcom/google/protobuf/Internal$EnumLiteMap<",
            "Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProSetting$RecordButtonPosition;",
            ">;"
        }
    .end annotation
.end field


# instance fields
.field private final index:I

.field private final value:I


# direct methods
.method private static synthetic $values()[Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProSetting$RecordButtonPosition;
    .locals 2

    .line 1041
    sget-object v0, Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProSetting$RecordButtonPosition;->LOWER:Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProSetting$RecordButtonPosition;

    sget-object v1, Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProSetting$RecordButtonPosition;->UPPER:Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProSetting$RecordButtonPosition;

    filled-new-array {v0, v1}, [Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProSetting$RecordButtonPosition;

    move-result-object v0

    return-object v0
.end method

.method static constructor <clinit>()V
    .locals 3

    .line 1043
    new-instance v0, Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProSetting$RecordButtonPosition;

    const-string v1, "LOWER"

    const/4 v2, 0x0

    invoke-direct {v0, v1, v2, v2, v2}, Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProSetting$RecordButtonPosition;-><init>(Ljava/lang/String;III)V

    sput-object v0, Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProSetting$RecordButtonPosition;->LOWER:Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProSetting$RecordButtonPosition;

    .line 1044
    new-instance v0, Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProSetting$RecordButtonPosition;

    const-string v1, "UPPER"

    const/4 v2, 0x1

    invoke-direct {v0, v1, v2, v2, v2}, Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProSetting$RecordButtonPosition;-><init>(Ljava/lang/String;III)V

    sput-object v0, Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProSetting$RecordButtonPosition;->UPPER:Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProSetting$RecordButtonPosition;

    .line 1041
    invoke-static {}, Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProSetting$RecordButtonPosition;->$values()[Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProSetting$RecordButtonPosition;

    move-result-object v0

    sput-object v0, Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProSetting$RecordButtonPosition;->$VALUES:[Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProSetting$RecordButtonPosition;

    .line 1063
    new-instance v0, Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProSetting$RecordButtonPosition$1;

    invoke-direct {v0}, Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProSetting$RecordButtonPosition$1;-><init>()V

    sput-object v0, Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProSetting$RecordButtonPosition;->internalValueMap:Lcom/google/protobuf/Internal$EnumLiteMap;

    return-void
.end method

.method private constructor <init>(Ljava/lang/String;III)V
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(II)V"
        }
    .end annotation

    .line 1072
    invoke-direct {p0, p1, p2}, Ljava/lang/Enum;-><init>(Ljava/lang/String;I)V

    .line 1073
    iput p3, p0, Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProSetting$RecordButtonPosition;->index:I

    .line 1074
    iput p4, p0, Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProSetting$RecordButtonPosition;->value:I

    return-void
.end method

.method public static internalGetValueMap()Lcom/google/protobuf/Internal$EnumLiteMap;
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Lcom/google/protobuf/Internal$EnumLiteMap<",
            "Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProSetting$RecordButtonPosition;",
            ">;"
        }
    .end annotation

    .line 1060
    sget-object v0, Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProSetting$RecordButtonPosition;->internalValueMap:Lcom/google/protobuf/Internal$EnumLiteMap;

    return-object v0
.end method

.method public static valueOf(I)Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProSetting$RecordButtonPosition;
    .locals 1

    if-eqz p0, :cond_1

    const/4 v0, 0x1

    if-eq p0, v0, :cond_0

    const/4 p0, 0x0

    return-object p0

    .line 1053
    :cond_0
    sget-object p0, Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProSetting$RecordButtonPosition;->UPPER:Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProSetting$RecordButtonPosition;

    return-object p0

    .line 1052
    :cond_1
    sget-object p0, Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProSetting$RecordButtonPosition;->LOWER:Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProSetting$RecordButtonPosition;

    return-object p0
.end method

.method public static valueOf(Ljava/lang/String;)Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProSetting$RecordButtonPosition;
    .locals 1

    .line 1041
    const-class v0, Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProSetting$RecordButtonPosition;

    invoke-static {v0, p0}, Ljava/lang/Enum;->valueOf(Ljava/lang/Class;Ljava/lang/String;)Ljava/lang/Enum;

    move-result-object p0

    check-cast p0, Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProSetting$RecordButtonPosition;

    return-object p0
.end method

.method public static values()[Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProSetting$RecordButtonPosition;
    .locals 1

    .line 1041
    sget-object v0, Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProSetting$RecordButtonPosition;->$VALUES:[Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProSetting$RecordButtonPosition;

    invoke-virtual {v0}, [Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProSetting$RecordButtonPosition;->clone()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, [Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProSetting$RecordButtonPosition;

    return-object v0
.end method


# virtual methods
.method public final getNumber()I
    .locals 0

    .line 1048
    iget p0, p0, Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProSetting$RecordButtonPosition;->value:I

    return p0
.end method
