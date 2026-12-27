.class public final enum Lcom/sonyericsson/album/idd/IddCinemaLaunchAppName;
.super Ljava/lang/Enum;
.source "IddCinemaLaunchAppName.java"


# annotations
.annotation system Ldalvik/annotation/Signature;
    value = {
        "Ljava/lang/Enum<",
        "Lcom/sonyericsson/album/idd/IddCinemaLaunchAppName;",
        ">;"
    }
.end annotation


# static fields
.field private static final synthetic $VALUES:[Lcom/sonyericsson/album/idd/IddCinemaLaunchAppName;

.field public static final enum CINEMA:Lcom/sonyericsson/album/idd/IddCinemaLaunchAppName;

.field public static final enum OFFLINE_PHOTOS:Lcom/sonyericsson/album/idd/IddCinemaLaunchAppName;

.field public static final enum PHOTOS:Lcom/sonyericsson/album/idd/IddCinemaLaunchAppName;

.field public static final enum UNKNOWN:Lcom/sonyericsson/album/idd/IddCinemaLaunchAppName;


# instance fields
.field private final mString:Ljava/lang/String;


# direct methods
.method private static synthetic $values()[Lcom/sonyericsson/album/idd/IddCinemaLaunchAppName;
    .locals 4

    .line 10
    sget-object v0, Lcom/sonyericsson/album/idd/IddCinemaLaunchAppName;->CINEMA:Lcom/sonyericsson/album/idd/IddCinemaLaunchAppName;

    sget-object v1, Lcom/sonyericsson/album/idd/IddCinemaLaunchAppName;->PHOTOS:Lcom/sonyericsson/album/idd/IddCinemaLaunchAppName;

    sget-object v2, Lcom/sonyericsson/album/idd/IddCinemaLaunchAppName;->OFFLINE_PHOTOS:Lcom/sonyericsson/album/idd/IddCinemaLaunchAppName;

    sget-object v3, Lcom/sonyericsson/album/idd/IddCinemaLaunchAppName;->UNKNOWN:Lcom/sonyericsson/album/idd/IddCinemaLaunchAppName;

    filled-new-array {v0, v1, v2, v3}, [Lcom/sonyericsson/album/idd/IddCinemaLaunchAppName;

    move-result-object v0

    return-object v0
.end method

.method static constructor <clinit>()V
    .locals 4

    .line 12
    new-instance v0, Lcom/sonyericsson/album/idd/IddCinemaLaunchAppName;

    const/4 v1, 0x0

    const-string v2, "cinema"

    const-string v3, "CINEMA"

    invoke-direct {v0, v3, v1, v2}, Lcom/sonyericsson/album/idd/IddCinemaLaunchAppName;-><init>(Ljava/lang/String;ILjava/lang/String;)V

    sput-object v0, Lcom/sonyericsson/album/idd/IddCinemaLaunchAppName;->CINEMA:Lcom/sonyericsson/album/idd/IddCinemaLaunchAppName;

    .line 14
    new-instance v0, Lcom/sonyericsson/album/idd/IddCinemaLaunchAppName;

    const/4 v1, 0x1

    const-string v2, "photos"

    const-string v3, "PHOTOS"

    invoke-direct {v0, v3, v1, v2}, Lcom/sonyericsson/album/idd/IddCinemaLaunchAppName;-><init>(Ljava/lang/String;ILjava/lang/String;)V

    sput-object v0, Lcom/sonyericsson/album/idd/IddCinemaLaunchAppName;->PHOTOS:Lcom/sonyericsson/album/idd/IddCinemaLaunchAppName;

    .line 16
    new-instance v0, Lcom/sonyericsson/album/idd/IddCinemaLaunchAppName;

    const/4 v1, 0x2

    const-string v2, "offline_photos"

    const-string v3, "OFFLINE_PHOTOS"

    invoke-direct {v0, v3, v1, v2}, Lcom/sonyericsson/album/idd/IddCinemaLaunchAppName;-><init>(Ljava/lang/String;ILjava/lang/String;)V

    sput-object v0, Lcom/sonyericsson/album/idd/IddCinemaLaunchAppName;->OFFLINE_PHOTOS:Lcom/sonyericsson/album/idd/IddCinemaLaunchAppName;

    .line 18
    new-instance v0, Lcom/sonyericsson/album/idd/IddCinemaLaunchAppName;

    const/4 v1, 0x3

    const-string v2, "unknown"

    const-string v3, "UNKNOWN"

    invoke-direct {v0, v3, v1, v2}, Lcom/sonyericsson/album/idd/IddCinemaLaunchAppName;-><init>(Ljava/lang/String;ILjava/lang/String;)V

    sput-object v0, Lcom/sonyericsson/album/idd/IddCinemaLaunchAppName;->UNKNOWN:Lcom/sonyericsson/album/idd/IddCinemaLaunchAppName;

    .line 10
    invoke-static {}, Lcom/sonyericsson/album/idd/IddCinemaLaunchAppName;->$values()[Lcom/sonyericsson/album/idd/IddCinemaLaunchAppName;

    move-result-object v0

    sput-object v0, Lcom/sonyericsson/album/idd/IddCinemaLaunchAppName;->$VALUES:[Lcom/sonyericsson/album/idd/IddCinemaLaunchAppName;

    return-void
.end method

.method private constructor <init>(Ljava/lang/String;ILjava/lang/String;)V
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/lang/String;",
            ")V"
        }
    .end annotation

    .line 23
    invoke-direct {p0, p1, p2}, Ljava/lang/Enum;-><init>(Ljava/lang/String;I)V

    .line 24
    iput-object p3, p0, Lcom/sonyericsson/album/idd/IddCinemaLaunchAppName;->mString:Ljava/lang/String;

    return-void
.end method

.method public static valueOf(Ljava/lang/String;)Lcom/sonyericsson/album/idd/IddCinemaLaunchAppName;
    .locals 1

    .line 10
    const-class v0, Lcom/sonyericsson/album/idd/IddCinemaLaunchAppName;

    invoke-static {v0, p0}, Ljava/lang/Enum;->valueOf(Ljava/lang/Class;Ljava/lang/String;)Ljava/lang/Enum;

    move-result-object p0

    check-cast p0, Lcom/sonyericsson/album/idd/IddCinemaLaunchAppName;

    return-object p0
.end method

.method public static values()[Lcom/sonyericsson/album/idd/IddCinemaLaunchAppName;
    .locals 1

    .line 10
    sget-object v0, Lcom/sonyericsson/album/idd/IddCinemaLaunchAppName;->$VALUES:[Lcom/sonyericsson/album/idd/IddCinemaLaunchAppName;

    invoke-virtual {v0}, [Lcom/sonyericsson/album/idd/IddCinemaLaunchAppName;->clone()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, [Lcom/sonyericsson/album/idd/IddCinemaLaunchAppName;

    return-object v0
.end method


# virtual methods
.method public toString()Ljava/lang/String;
    .locals 0

    .line 30
    iget-object p0, p0, Lcom/sonyericsson/album/idd/IddCinemaLaunchAppName;->mString:Ljava/lang/String;

    return-object p0
.end method
