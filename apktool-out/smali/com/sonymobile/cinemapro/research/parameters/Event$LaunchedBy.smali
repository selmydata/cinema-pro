.class public final enum Lcom/sonymobile/cinemapro/research/parameters/Event$LaunchedBy;
.super Ljava/lang/Enum;
.source "Event.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/sonymobile/cinemapro/research/parameters/Event;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x4019
    name = "LaunchedBy"
.end annotation

.annotation system Ldalvik/annotation/Signature;
    value = {
        "Ljava/lang/Enum<",
        "Lcom/sonymobile/cinemapro/research/parameters/Event$LaunchedBy;",
        ">;"
    }
.end annotation


# static fields
.field private static final synthetic $VALUES:[Lcom/sonymobile/cinemapro/research/parameters/Event$LaunchedBy;

.field public static final enum CINEMA_ARCHIVE:Lcom/sonymobile/cinemapro/research/parameters/Event$LaunchedBy;

.field public static final enum HOME:Lcom/sonymobile/cinemapro/research/parameters/Event$LaunchedBy;


# direct methods
.method private static synthetic $values()[Lcom/sonymobile/cinemapro/research/parameters/Event$LaunchedBy;
    .locals 2

    .line 41
    sget-object v0, Lcom/sonymobile/cinemapro/research/parameters/Event$LaunchedBy;->HOME:Lcom/sonymobile/cinemapro/research/parameters/Event$LaunchedBy;

    sget-object v1, Lcom/sonymobile/cinemapro/research/parameters/Event$LaunchedBy;->CINEMA_ARCHIVE:Lcom/sonymobile/cinemapro/research/parameters/Event$LaunchedBy;

    filled-new-array {v0, v1}, [Lcom/sonymobile/cinemapro/research/parameters/Event$LaunchedBy;

    move-result-object v0

    return-object v0
.end method

.method static constructor <clinit>()V
    .locals 3

    .line 42
    new-instance v0, Lcom/sonymobile/cinemapro/research/parameters/Event$LaunchedBy;

    const-string v1, "HOME"

    const/4 v2, 0x0

    invoke-direct {v0, v1, v2}, Lcom/sonymobile/cinemapro/research/parameters/Event$LaunchedBy;-><init>(Ljava/lang/String;I)V

    sput-object v0, Lcom/sonymobile/cinemapro/research/parameters/Event$LaunchedBy;->HOME:Lcom/sonymobile/cinemapro/research/parameters/Event$LaunchedBy;

    .line 43
    new-instance v0, Lcom/sonymobile/cinemapro/research/parameters/Event$LaunchedBy;

    const-string v1, "CINEMA_ARCHIVE"

    const/4 v2, 0x1

    invoke-direct {v0, v1, v2}, Lcom/sonymobile/cinemapro/research/parameters/Event$LaunchedBy;-><init>(Ljava/lang/String;I)V

    sput-object v0, Lcom/sonymobile/cinemapro/research/parameters/Event$LaunchedBy;->CINEMA_ARCHIVE:Lcom/sonymobile/cinemapro/research/parameters/Event$LaunchedBy;

    .line 41
    invoke-static {}, Lcom/sonymobile/cinemapro/research/parameters/Event$LaunchedBy;->$values()[Lcom/sonymobile/cinemapro/research/parameters/Event$LaunchedBy;

    move-result-object v0

    sput-object v0, Lcom/sonymobile/cinemapro/research/parameters/Event$LaunchedBy;->$VALUES:[Lcom/sonymobile/cinemapro/research/parameters/Event$LaunchedBy;

    return-void
.end method

.method private constructor <init>(Ljava/lang/String;I)V
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()V"
        }
    .end annotation

    .line 41
    invoke-direct {p0, p1, p2}, Ljava/lang/Enum;-><init>(Ljava/lang/String;I)V

    return-void
.end method

.method public static valueOf(Ljava/lang/String;)Lcom/sonymobile/cinemapro/research/parameters/Event$LaunchedBy;
    .locals 1

    .line 41
    const-class v0, Lcom/sonymobile/cinemapro/research/parameters/Event$LaunchedBy;

    invoke-static {v0, p0}, Ljava/lang/Enum;->valueOf(Ljava/lang/Class;Ljava/lang/String;)Ljava/lang/Enum;

    move-result-object p0

    check-cast p0, Lcom/sonymobile/cinemapro/research/parameters/Event$LaunchedBy;

    return-object p0
.end method

.method public static values()[Lcom/sonymobile/cinemapro/research/parameters/Event$LaunchedBy;
    .locals 1

    .line 41
    sget-object v0, Lcom/sonymobile/cinemapro/research/parameters/Event$LaunchedBy;->$VALUES:[Lcom/sonymobile/cinemapro/research/parameters/Event$LaunchedBy;

    invoke-virtual {v0}, [Lcom/sonymobile/cinemapro/research/parameters/Event$LaunchedBy;->clone()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, [Lcom/sonymobile/cinemapro/research/parameters/Event$LaunchedBy;

    return-object v0
.end method
