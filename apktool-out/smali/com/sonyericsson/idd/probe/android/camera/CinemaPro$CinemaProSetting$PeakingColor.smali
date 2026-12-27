.class public final enum Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProSetting$PeakingColor;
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
    name = "PeakingColor"
.end annotation

.annotation system Ldalvik/annotation/Signature;
    value = {
        "Ljava/lang/Enum<",
        "Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProSetting$PeakingColor;",
        ">;",
        "Lcom/google/protobuf/Internal$EnumLite;"
    }
.end annotation


# static fields
.field private static final synthetic $VALUES:[Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProSetting$PeakingColor;

.field public static final enum BLUE:Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProSetting$PeakingColor;

.field public static final enum RED:Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProSetting$PeakingColor;

.field public static final enum WHITE:Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProSetting$PeakingColor;

.field public static final enum YELLOW:Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProSetting$PeakingColor;

.field private static internalValueMap:Lcom/google/protobuf/Internal$EnumLiteMap;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Lcom/google/protobuf/Internal$EnumLiteMap<",
            "Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProSetting$PeakingColor;",
            ">;"
        }
    .end annotation
.end field


# instance fields
.field private final index:I

.field private final value:I


# direct methods
.method private static synthetic $values()[Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProSetting$PeakingColor;
    .locals 4

    .line 1217
    sget-object v0, Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProSetting$PeakingColor;->WHITE:Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProSetting$PeakingColor;

    sget-object v1, Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProSetting$PeakingColor;->RED:Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProSetting$PeakingColor;

    sget-object v2, Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProSetting$PeakingColor;->YELLOW:Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProSetting$PeakingColor;

    sget-object v3, Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProSetting$PeakingColor;->BLUE:Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProSetting$PeakingColor;

    filled-new-array {v0, v1, v2, v3}, [Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProSetting$PeakingColor;

    move-result-object v0

    return-object v0
.end method

.method static constructor <clinit>()V
    .locals 3

    .line 1219
    new-instance v0, Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProSetting$PeakingColor;

    const-string v1, "WHITE"

    const/4 v2, 0x0

    invoke-direct {v0, v1, v2, v2, v2}, Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProSetting$PeakingColor;-><init>(Ljava/lang/String;III)V

    sput-object v0, Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProSetting$PeakingColor;->WHITE:Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProSetting$PeakingColor;

    .line 1220
    new-instance v0, Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProSetting$PeakingColor;

    const-string v1, "RED"

    const/4 v2, 0x1

    invoke-direct {v0, v1, v2, v2, v2}, Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProSetting$PeakingColor;-><init>(Ljava/lang/String;III)V

    sput-object v0, Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProSetting$PeakingColor;->RED:Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProSetting$PeakingColor;

    .line 1221
    new-instance v0, Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProSetting$PeakingColor;

    const-string v1, "YELLOW"

    const/4 v2, 0x2

    invoke-direct {v0, v1, v2, v2, v2}, Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProSetting$PeakingColor;-><init>(Ljava/lang/String;III)V

    sput-object v0, Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProSetting$PeakingColor;->YELLOW:Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProSetting$PeakingColor;

    .line 1222
    new-instance v0, Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProSetting$PeakingColor;

    const-string v1, "BLUE"

    const/4 v2, 0x3

    invoke-direct {v0, v1, v2, v2, v2}, Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProSetting$PeakingColor;-><init>(Ljava/lang/String;III)V

    sput-object v0, Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProSetting$PeakingColor;->BLUE:Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProSetting$PeakingColor;

    .line 1217
    invoke-static {}, Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProSetting$PeakingColor;->$values()[Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProSetting$PeakingColor;

    move-result-object v0

    sput-object v0, Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProSetting$PeakingColor;->$VALUES:[Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProSetting$PeakingColor;

    .line 1243
    new-instance v0, Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProSetting$PeakingColor$1;

    invoke-direct {v0}, Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProSetting$PeakingColor$1;-><init>()V

    sput-object v0, Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProSetting$PeakingColor;->internalValueMap:Lcom/google/protobuf/Internal$EnumLiteMap;

    return-void
.end method

.method private constructor <init>(Ljava/lang/String;III)V
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(II)V"
        }
    .end annotation

    .line 1252
    invoke-direct {p0, p1, p2}, Ljava/lang/Enum;-><init>(Ljava/lang/String;I)V

    .line 1253
    iput p3, p0, Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProSetting$PeakingColor;->index:I

    .line 1254
    iput p4, p0, Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProSetting$PeakingColor;->value:I

    return-void
.end method

.method public static internalGetValueMap()Lcom/google/protobuf/Internal$EnumLiteMap;
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Lcom/google/protobuf/Internal$EnumLiteMap<",
            "Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProSetting$PeakingColor;",
            ">;"
        }
    .end annotation

    .line 1240
    sget-object v0, Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProSetting$PeakingColor;->internalValueMap:Lcom/google/protobuf/Internal$EnumLiteMap;

    return-object v0
.end method

.method public static valueOf(I)Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProSetting$PeakingColor;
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

    .line 1233
    :cond_0
    sget-object p0, Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProSetting$PeakingColor;->BLUE:Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProSetting$PeakingColor;

    return-object p0

    .line 1232
    :cond_1
    sget-object p0, Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProSetting$PeakingColor;->YELLOW:Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProSetting$PeakingColor;

    return-object p0

    .line 1231
    :cond_2
    sget-object p0, Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProSetting$PeakingColor;->RED:Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProSetting$PeakingColor;

    return-object p0

    .line 1230
    :cond_3
    sget-object p0, Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProSetting$PeakingColor;->WHITE:Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProSetting$PeakingColor;

    return-object p0
.end method

.method public static valueOf(Ljava/lang/String;)Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProSetting$PeakingColor;
    .locals 1

    .line 1217
    const-class v0, Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProSetting$PeakingColor;

    invoke-static {v0, p0}, Ljava/lang/Enum;->valueOf(Ljava/lang/Class;Ljava/lang/String;)Ljava/lang/Enum;

    move-result-object p0

    check-cast p0, Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProSetting$PeakingColor;

    return-object p0
.end method

.method public static values()[Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProSetting$PeakingColor;
    .locals 1

    .line 1217
    sget-object v0, Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProSetting$PeakingColor;->$VALUES:[Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProSetting$PeakingColor;

    invoke-virtual {v0}, [Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProSetting$PeakingColor;->clone()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, [Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProSetting$PeakingColor;

    return-object v0
.end method


# virtual methods
.method public final getNumber()I
    .locals 0

    .line 1226
    iget p0, p0, Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProSetting$PeakingColor;->value:I

    return p0
.end method
