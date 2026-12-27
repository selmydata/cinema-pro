.class public final enum Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProSetting$VolumeKey;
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
    name = "VolumeKey"
.end annotation

.annotation system Ldalvik/annotation/Signature;
    value = {
        "Ljava/lang/Enum<",
        "Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProSetting$VolumeKey;",
        ">;",
        "Lcom/google/protobuf/Internal$EnumLite;"
    }
.end annotation


# static fields
.field private static final synthetic $VALUES:[Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProSetting$VolumeKey;

.field public static final enum VOLUMEKEY_FOCUS:Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProSetting$VolumeKey;

.field public static final enum VOLUMEKEY_OFF:Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProSetting$VolumeKey;

.field public static final enum VOLUMEKEY_RECORDING:Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProSetting$VolumeKey;

.field public static final enum VOLUMEKEY_VOLUME:Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProSetting$VolumeKey;

.field private static internalValueMap:Lcom/google/protobuf/Internal$EnumLiteMap;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Lcom/google/protobuf/Internal$EnumLiteMap<",
            "Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProSetting$VolumeKey;",
            ">;"
        }
    .end annotation
.end field


# instance fields
.field private final index:I

.field private final value:I


# direct methods
.method private static synthetic $values()[Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProSetting$VolumeKey;
    .locals 4

    .line 957
    sget-object v0, Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProSetting$VolumeKey;->VOLUMEKEY_RECORDING:Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProSetting$VolumeKey;

    sget-object v1, Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProSetting$VolumeKey;->VOLUMEKEY_VOLUME:Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProSetting$VolumeKey;

    sget-object v2, Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProSetting$VolumeKey;->VOLUMEKEY_OFF:Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProSetting$VolumeKey;

    sget-object v3, Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProSetting$VolumeKey;->VOLUMEKEY_FOCUS:Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProSetting$VolumeKey;

    filled-new-array {v0, v1, v2, v3}, [Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProSetting$VolumeKey;

    move-result-object v0

    return-object v0
.end method

.method static constructor <clinit>()V
    .locals 3

    .line 959
    new-instance v0, Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProSetting$VolumeKey;

    const-string v1, "VOLUMEKEY_RECORDING"

    const/4 v2, 0x0

    invoke-direct {v0, v1, v2, v2, v2}, Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProSetting$VolumeKey;-><init>(Ljava/lang/String;III)V

    sput-object v0, Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProSetting$VolumeKey;->VOLUMEKEY_RECORDING:Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProSetting$VolumeKey;

    .line 960
    new-instance v0, Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProSetting$VolumeKey;

    const-string v1, "VOLUMEKEY_VOLUME"

    const/4 v2, 0x1

    invoke-direct {v0, v1, v2, v2, v2}, Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProSetting$VolumeKey;-><init>(Ljava/lang/String;III)V

    sput-object v0, Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProSetting$VolumeKey;->VOLUMEKEY_VOLUME:Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProSetting$VolumeKey;

    .line 961
    new-instance v0, Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProSetting$VolumeKey;

    const-string v1, "VOLUMEKEY_OFF"

    const/4 v2, 0x2

    invoke-direct {v0, v1, v2, v2, v2}, Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProSetting$VolumeKey;-><init>(Ljava/lang/String;III)V

    sput-object v0, Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProSetting$VolumeKey;->VOLUMEKEY_OFF:Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProSetting$VolumeKey;

    .line 962
    new-instance v0, Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProSetting$VolumeKey;

    const-string v1, "VOLUMEKEY_FOCUS"

    const/4 v2, 0x3

    invoke-direct {v0, v1, v2, v2, v2}, Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProSetting$VolumeKey;-><init>(Ljava/lang/String;III)V

    sput-object v0, Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProSetting$VolumeKey;->VOLUMEKEY_FOCUS:Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProSetting$VolumeKey;

    .line 957
    invoke-static {}, Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProSetting$VolumeKey;->$values()[Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProSetting$VolumeKey;

    move-result-object v0

    sput-object v0, Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProSetting$VolumeKey;->$VALUES:[Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProSetting$VolumeKey;

    .line 983
    new-instance v0, Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProSetting$VolumeKey$1;

    invoke-direct {v0}, Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProSetting$VolumeKey$1;-><init>()V

    sput-object v0, Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProSetting$VolumeKey;->internalValueMap:Lcom/google/protobuf/Internal$EnumLiteMap;

    return-void
.end method

.method private constructor <init>(Ljava/lang/String;III)V
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(II)V"
        }
    .end annotation

    .line 992
    invoke-direct {p0, p1, p2}, Ljava/lang/Enum;-><init>(Ljava/lang/String;I)V

    .line 993
    iput p3, p0, Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProSetting$VolumeKey;->index:I

    .line 994
    iput p4, p0, Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProSetting$VolumeKey;->value:I

    return-void
.end method

.method public static internalGetValueMap()Lcom/google/protobuf/Internal$EnumLiteMap;
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Lcom/google/protobuf/Internal$EnumLiteMap<",
            "Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProSetting$VolumeKey;",
            ">;"
        }
    .end annotation

    .line 980
    sget-object v0, Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProSetting$VolumeKey;->internalValueMap:Lcom/google/protobuf/Internal$EnumLiteMap;

    return-object v0
.end method

.method public static valueOf(I)Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProSetting$VolumeKey;
    .locals 1

    if-eqz p0, :cond_3

    const/4 v0, 0x1

    if-eq p0, v0, :cond_2

    const/4 v0, 0x2

    if-eq p0, v0, :cond_1

    const/4 v0, 0x3

    if-eq p0, v0, :cond_0

    const/4 p0, 0x0

    return-object p0

    .line 973
    :cond_0
    sget-object p0, Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProSetting$VolumeKey;->VOLUMEKEY_FOCUS:Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProSetting$VolumeKey;

    return-object p0

    .line 972
    :cond_1
    sget-object p0, Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProSetting$VolumeKey;->VOLUMEKEY_OFF:Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProSetting$VolumeKey;

    return-object p0

    .line 971
    :cond_2
    sget-object p0, Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProSetting$VolumeKey;->VOLUMEKEY_VOLUME:Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProSetting$VolumeKey;

    return-object p0

    .line 970
    :cond_3
    sget-object p0, Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProSetting$VolumeKey;->VOLUMEKEY_RECORDING:Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProSetting$VolumeKey;

    return-object p0
.end method

.method public static valueOf(Ljava/lang/String;)Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProSetting$VolumeKey;
    .locals 1

    .line 957
    const-class v0, Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProSetting$VolumeKey;

    invoke-static {v0, p0}, Ljava/lang/Enum;->valueOf(Ljava/lang/Class;Ljava/lang/String;)Ljava/lang/Enum;

    move-result-object p0

    check-cast p0, Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProSetting$VolumeKey;

    return-object p0
.end method

.method public static values()[Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProSetting$VolumeKey;
    .locals 1

    .line 957
    sget-object v0, Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProSetting$VolumeKey;->$VALUES:[Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProSetting$VolumeKey;

    invoke-virtual {v0}, [Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProSetting$VolumeKey;->clone()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, [Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProSetting$VolumeKey;

    return-object v0
.end method


# virtual methods
.method public final getNumber()I
    .locals 0

    .line 966
    iget p0, p0, Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProSetting$VolumeKey;->value:I

    return p0
.end method
