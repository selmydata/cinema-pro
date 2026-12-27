.class public final enum Lcom/sonyericsson/idd/probe/android/camera/CinemaProArchive$CinemaArchiveContentsPlayed$LaunchAppName;
.super Ljava/lang/Enum;
.source "CinemaProArchive.java"

# interfaces
.implements Lcom/google/protobuf/Internal$EnumLite;


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/sonyericsson/idd/probe/android/camera/CinemaProArchive$CinemaArchiveContentsPlayed;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x4019
    name = "LaunchAppName"
.end annotation

.annotation system Ldalvik/annotation/Signature;
    value = {
        "Ljava/lang/Enum<",
        "Lcom/sonyericsson/idd/probe/android/camera/CinemaProArchive$CinemaArchiveContentsPlayed$LaunchAppName;",
        ">;",
        "Lcom/google/protobuf/Internal$EnumLite;"
    }
.end annotation


# static fields
.field private static final synthetic $VALUES:[Lcom/sonyericsson/idd/probe/android/camera/CinemaProArchive$CinemaArchiveContentsPlayed$LaunchAppName;

.field public static final enum CINEMA:Lcom/sonyericsson/idd/probe/android/camera/CinemaProArchive$CinemaArchiveContentsPlayed$LaunchAppName;

.field public static final enum OFFLINE_PHOTOS:Lcom/sonyericsson/idd/probe/android/camera/CinemaProArchive$CinemaArchiveContentsPlayed$LaunchAppName;

.field public static final enum PHOTOS:Lcom/sonyericsson/idd/probe/android/camera/CinemaProArchive$CinemaArchiveContentsPlayed$LaunchAppName;

.field public static final enum UNKNOWN:Lcom/sonyericsson/idd/probe/android/camera/CinemaProArchive$CinemaArchiveContentsPlayed$LaunchAppName;

.field private static internalValueMap:Lcom/google/protobuf/Internal$EnumLiteMap;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Lcom/google/protobuf/Internal$EnumLiteMap<",
            "Lcom/sonyericsson/idd/probe/android/camera/CinemaProArchive$CinemaArchiveContentsPlayed$LaunchAppName;",
            ">;"
        }
    .end annotation
.end field


# instance fields
.field private final index:I

.field private final value:I


# direct methods
.method private static synthetic $values()[Lcom/sonyericsson/idd/probe/android/camera/CinemaProArchive$CinemaArchiveContentsPlayed$LaunchAppName;
    .locals 4

    .line 2504
    sget-object v0, Lcom/sonyericsson/idd/probe/android/camera/CinemaProArchive$CinemaArchiveContentsPlayed$LaunchAppName;->CINEMA:Lcom/sonyericsson/idd/probe/android/camera/CinemaProArchive$CinemaArchiveContentsPlayed$LaunchAppName;

    sget-object v1, Lcom/sonyericsson/idd/probe/android/camera/CinemaProArchive$CinemaArchiveContentsPlayed$LaunchAppName;->PHOTOS:Lcom/sonyericsson/idd/probe/android/camera/CinemaProArchive$CinemaArchiveContentsPlayed$LaunchAppName;

    sget-object v2, Lcom/sonyericsson/idd/probe/android/camera/CinemaProArchive$CinemaArchiveContentsPlayed$LaunchAppName;->OFFLINE_PHOTOS:Lcom/sonyericsson/idd/probe/android/camera/CinemaProArchive$CinemaArchiveContentsPlayed$LaunchAppName;

    sget-object v3, Lcom/sonyericsson/idd/probe/android/camera/CinemaProArchive$CinemaArchiveContentsPlayed$LaunchAppName;->UNKNOWN:Lcom/sonyericsson/idd/probe/android/camera/CinemaProArchive$CinemaArchiveContentsPlayed$LaunchAppName;

    filled-new-array {v0, v1, v2, v3}, [Lcom/sonyericsson/idd/probe/android/camera/CinemaProArchive$CinemaArchiveContentsPlayed$LaunchAppName;

    move-result-object v0

    return-object v0
.end method

.method static constructor <clinit>()V
    .locals 3

    .line 2506
    new-instance v0, Lcom/sonyericsson/idd/probe/android/camera/CinemaProArchive$CinemaArchiveContentsPlayed$LaunchAppName;

    const-string v1, "CINEMA"

    const/4 v2, 0x0

    invoke-direct {v0, v1, v2, v2, v2}, Lcom/sonyericsson/idd/probe/android/camera/CinemaProArchive$CinemaArchiveContentsPlayed$LaunchAppName;-><init>(Ljava/lang/String;III)V

    sput-object v0, Lcom/sonyericsson/idd/probe/android/camera/CinemaProArchive$CinemaArchiveContentsPlayed$LaunchAppName;->CINEMA:Lcom/sonyericsson/idd/probe/android/camera/CinemaProArchive$CinemaArchiveContentsPlayed$LaunchAppName;

    .line 2507
    new-instance v0, Lcom/sonyericsson/idd/probe/android/camera/CinemaProArchive$CinemaArchiveContentsPlayed$LaunchAppName;

    const-string v1, "PHOTOS"

    const/4 v2, 0x1

    invoke-direct {v0, v1, v2, v2, v2}, Lcom/sonyericsson/idd/probe/android/camera/CinemaProArchive$CinemaArchiveContentsPlayed$LaunchAppName;-><init>(Ljava/lang/String;III)V

    sput-object v0, Lcom/sonyericsson/idd/probe/android/camera/CinemaProArchive$CinemaArchiveContentsPlayed$LaunchAppName;->PHOTOS:Lcom/sonyericsson/idd/probe/android/camera/CinemaProArchive$CinemaArchiveContentsPlayed$LaunchAppName;

    .line 2508
    new-instance v0, Lcom/sonyericsson/idd/probe/android/camera/CinemaProArchive$CinemaArchiveContentsPlayed$LaunchAppName;

    const-string v1, "OFFLINE_PHOTOS"

    const/4 v2, 0x2

    invoke-direct {v0, v1, v2, v2, v2}, Lcom/sonyericsson/idd/probe/android/camera/CinemaProArchive$CinemaArchiveContentsPlayed$LaunchAppName;-><init>(Ljava/lang/String;III)V

    sput-object v0, Lcom/sonyericsson/idd/probe/android/camera/CinemaProArchive$CinemaArchiveContentsPlayed$LaunchAppName;->OFFLINE_PHOTOS:Lcom/sonyericsson/idd/probe/android/camera/CinemaProArchive$CinemaArchiveContentsPlayed$LaunchAppName;

    .line 2509
    new-instance v0, Lcom/sonyericsson/idd/probe/android/camera/CinemaProArchive$CinemaArchiveContentsPlayed$LaunchAppName;

    const-string v1, "UNKNOWN"

    const/4 v2, 0x3

    invoke-direct {v0, v1, v2, v2, v2}, Lcom/sonyericsson/idd/probe/android/camera/CinemaProArchive$CinemaArchiveContentsPlayed$LaunchAppName;-><init>(Ljava/lang/String;III)V

    sput-object v0, Lcom/sonyericsson/idd/probe/android/camera/CinemaProArchive$CinemaArchiveContentsPlayed$LaunchAppName;->UNKNOWN:Lcom/sonyericsson/idd/probe/android/camera/CinemaProArchive$CinemaArchiveContentsPlayed$LaunchAppName;

    .line 2504
    invoke-static {}, Lcom/sonyericsson/idd/probe/android/camera/CinemaProArchive$CinemaArchiveContentsPlayed$LaunchAppName;->$values()[Lcom/sonyericsson/idd/probe/android/camera/CinemaProArchive$CinemaArchiveContentsPlayed$LaunchAppName;

    move-result-object v0

    sput-object v0, Lcom/sonyericsson/idd/probe/android/camera/CinemaProArchive$CinemaArchiveContentsPlayed$LaunchAppName;->$VALUES:[Lcom/sonyericsson/idd/probe/android/camera/CinemaProArchive$CinemaArchiveContentsPlayed$LaunchAppName;

    .line 2530
    new-instance v0, Lcom/sonyericsson/idd/probe/android/camera/CinemaProArchive$CinemaArchiveContentsPlayed$LaunchAppName$1;

    invoke-direct {v0}, Lcom/sonyericsson/idd/probe/android/camera/CinemaProArchive$CinemaArchiveContentsPlayed$LaunchAppName$1;-><init>()V

    sput-object v0, Lcom/sonyericsson/idd/probe/android/camera/CinemaProArchive$CinemaArchiveContentsPlayed$LaunchAppName;->internalValueMap:Lcom/google/protobuf/Internal$EnumLiteMap;

    return-void
.end method

.method private constructor <init>(Ljava/lang/String;III)V
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(II)V"
        }
    .end annotation

    .line 2539
    invoke-direct {p0, p1, p2}, Ljava/lang/Enum;-><init>(Ljava/lang/String;I)V

    .line 2540
    iput p3, p0, Lcom/sonyericsson/idd/probe/android/camera/CinemaProArchive$CinemaArchiveContentsPlayed$LaunchAppName;->index:I

    .line 2541
    iput p4, p0, Lcom/sonyericsson/idd/probe/android/camera/CinemaProArchive$CinemaArchiveContentsPlayed$LaunchAppName;->value:I

    return-void
.end method

.method public static internalGetValueMap()Lcom/google/protobuf/Internal$EnumLiteMap;
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Lcom/google/protobuf/Internal$EnumLiteMap<",
            "Lcom/sonyericsson/idd/probe/android/camera/CinemaProArchive$CinemaArchiveContentsPlayed$LaunchAppName;",
            ">;"
        }
    .end annotation

    .line 2527
    sget-object v0, Lcom/sonyericsson/idd/probe/android/camera/CinemaProArchive$CinemaArchiveContentsPlayed$LaunchAppName;->internalValueMap:Lcom/google/protobuf/Internal$EnumLiteMap;

    return-object v0
.end method

.method public static valueOf(I)Lcom/sonyericsson/idd/probe/android/camera/CinemaProArchive$CinemaArchiveContentsPlayed$LaunchAppName;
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

    .line 2520
    :cond_0
    sget-object p0, Lcom/sonyericsson/idd/probe/android/camera/CinemaProArchive$CinemaArchiveContentsPlayed$LaunchAppName;->UNKNOWN:Lcom/sonyericsson/idd/probe/android/camera/CinemaProArchive$CinemaArchiveContentsPlayed$LaunchAppName;

    return-object p0

    .line 2519
    :cond_1
    sget-object p0, Lcom/sonyericsson/idd/probe/android/camera/CinemaProArchive$CinemaArchiveContentsPlayed$LaunchAppName;->OFFLINE_PHOTOS:Lcom/sonyericsson/idd/probe/android/camera/CinemaProArchive$CinemaArchiveContentsPlayed$LaunchAppName;

    return-object p0

    .line 2518
    :cond_2
    sget-object p0, Lcom/sonyericsson/idd/probe/android/camera/CinemaProArchive$CinemaArchiveContentsPlayed$LaunchAppName;->PHOTOS:Lcom/sonyericsson/idd/probe/android/camera/CinemaProArchive$CinemaArchiveContentsPlayed$LaunchAppName;

    return-object p0

    .line 2517
    :cond_3
    sget-object p0, Lcom/sonyericsson/idd/probe/android/camera/CinemaProArchive$CinemaArchiveContentsPlayed$LaunchAppName;->CINEMA:Lcom/sonyericsson/idd/probe/android/camera/CinemaProArchive$CinemaArchiveContentsPlayed$LaunchAppName;

    return-object p0
.end method

.method public static valueOf(Ljava/lang/String;)Lcom/sonyericsson/idd/probe/android/camera/CinemaProArchive$CinemaArchiveContentsPlayed$LaunchAppName;
    .locals 1

    .line 2504
    const-class v0, Lcom/sonyericsson/idd/probe/android/camera/CinemaProArchive$CinemaArchiveContentsPlayed$LaunchAppName;

    invoke-static {v0, p0}, Ljava/lang/Enum;->valueOf(Ljava/lang/Class;Ljava/lang/String;)Ljava/lang/Enum;

    move-result-object p0

    check-cast p0, Lcom/sonyericsson/idd/probe/android/camera/CinemaProArchive$CinemaArchiveContentsPlayed$LaunchAppName;

    return-object p0
.end method

.method public static values()[Lcom/sonyericsson/idd/probe/android/camera/CinemaProArchive$CinemaArchiveContentsPlayed$LaunchAppName;
    .locals 1

    .line 2504
    sget-object v0, Lcom/sonyericsson/idd/probe/android/camera/CinemaProArchive$CinemaArchiveContentsPlayed$LaunchAppName;->$VALUES:[Lcom/sonyericsson/idd/probe/android/camera/CinemaProArchive$CinemaArchiveContentsPlayed$LaunchAppName;

    invoke-virtual {v0}, [Lcom/sonyericsson/idd/probe/android/camera/CinemaProArchive$CinemaArchiveContentsPlayed$LaunchAppName;->clone()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, [Lcom/sonyericsson/idd/probe/android/camera/CinemaProArchive$CinemaArchiveContentsPlayed$LaunchAppName;

    return-object v0
.end method


# virtual methods
.method public final getNumber()I
    .locals 0

    .line 2513
    iget p0, p0, Lcom/sonyericsson/idd/probe/android/camera/CinemaProArchive$CinemaArchiveContentsPlayed$LaunchAppName;->value:I

    return p0
.end method
