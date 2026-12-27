.class public final enum Lcom/sonyericsson/album/video/player/subtitle/SubtitleTypes;
.super Ljava/lang/Enum;
.source "SubtitleTypes.java"


# annotations
.annotation system Ldalvik/annotation/Signature;
    value = {
        "Ljava/lang/Enum<",
        "Lcom/sonyericsson/album/video/player/subtitle/SubtitleTypes;",
        ">;"
    }
.end annotation


# static fields
.field private static final synthetic $VALUES:[Lcom/sonyericsson/album/video/player/subtitle/SubtitleTypes;

.field public static final enum SUBTITLE_TYPE_3GPP:Lcom/sonyericsson/album/video/player/subtitle/SubtitleTypes;

.field public static final enum SUBTITLE_TYPE_GRAP_TEXT:Lcom/sonyericsson/album/video/player/subtitle/SubtitleTypes;

.field public static final enum SUBTITLE_TYPE_SUBRIP:Lcom/sonyericsson/album/video/player/subtitle/SubtitleTypes;

.field public static final enum SUBTITLE_TYPE_TEXT_VOBSUB:Lcom/sonyericsson/album/video/player/subtitle/SubtitleTypes;

.field public static final enum SUBTITLE_TYPE_TTML:Lcom/sonyericsson/album/video/player/subtitle/SubtitleTypes;

.field public static final enum SUBTITLE_TYPE_UNKNOWN:Lcom/sonyericsson/album/video/player/subtitle/SubtitleTypes;


# instance fields
.field private final mimeType:Ljava/lang/String;


# direct methods
.method private static synthetic $values()[Lcom/sonyericsson/album/video/player/subtitle/SubtitleTypes;
    .locals 6

    .line 8
    sget-object v0, Lcom/sonyericsson/album/video/player/subtitle/SubtitleTypes;->SUBTITLE_TYPE_GRAP_TEXT:Lcom/sonyericsson/album/video/player/subtitle/SubtitleTypes;

    sget-object v1, Lcom/sonyericsson/album/video/player/subtitle/SubtitleTypes;->SUBTITLE_TYPE_TEXT_VOBSUB:Lcom/sonyericsson/album/video/player/subtitle/SubtitleTypes;

    sget-object v2, Lcom/sonyericsson/album/video/player/subtitle/SubtitleTypes;->SUBTITLE_TYPE_TTML:Lcom/sonyericsson/album/video/player/subtitle/SubtitleTypes;

    sget-object v3, Lcom/sonyericsson/album/video/player/subtitle/SubtitleTypes;->SUBTITLE_TYPE_SUBRIP:Lcom/sonyericsson/album/video/player/subtitle/SubtitleTypes;

    sget-object v4, Lcom/sonyericsson/album/video/player/subtitle/SubtitleTypes;->SUBTITLE_TYPE_3GPP:Lcom/sonyericsson/album/video/player/subtitle/SubtitleTypes;

    sget-object v5, Lcom/sonyericsson/album/video/player/subtitle/SubtitleTypes;->SUBTITLE_TYPE_UNKNOWN:Lcom/sonyericsson/album/video/player/subtitle/SubtitleTypes;

    filled-new-array/range {v0 .. v5}, [Lcom/sonyericsson/album/video/player/subtitle/SubtitleTypes;

    move-result-object v0

    return-object v0
.end method

.method static constructor <clinit>()V
    .locals 4

    .line 9
    new-instance v0, Lcom/sonyericsson/album/video/player/subtitle/SubtitleTypes;

    const/4 v1, 0x0

    const-string v2, "subtitle/grap-text"

    const-string v3, "SUBTITLE_TYPE_GRAP_TEXT"

    invoke-direct {v0, v3, v1, v2}, Lcom/sonyericsson/album/video/player/subtitle/SubtitleTypes;-><init>(Ljava/lang/String;ILjava/lang/String;)V

    sput-object v0, Lcom/sonyericsson/album/video/player/subtitle/SubtitleTypes;->SUBTITLE_TYPE_GRAP_TEXT:Lcom/sonyericsson/album/video/player/subtitle/SubtitleTypes;

    .line 10
    new-instance v0, Lcom/sonyericsson/album/video/player/subtitle/SubtitleTypes;

    const/4 v1, 0x1

    const-string v2, "video/x-dvd-subpicture"

    const-string v3, "SUBTITLE_TYPE_TEXT_VOBSUB"

    invoke-direct {v0, v3, v1, v2}, Lcom/sonyericsson/album/video/player/subtitle/SubtitleTypes;-><init>(Ljava/lang/String;ILjava/lang/String;)V

    sput-object v0, Lcom/sonyericsson/album/video/player/subtitle/SubtitleTypes;->SUBTITLE_TYPE_TEXT_VOBSUB:Lcom/sonyericsson/album/video/player/subtitle/SubtitleTypes;

    .line 11
    new-instance v0, Lcom/sonyericsson/album/video/player/subtitle/SubtitleTypes;

    const/4 v1, 0x2

    const-string v2, "application/ttml+xml"

    const-string v3, "SUBTITLE_TYPE_TTML"

    invoke-direct {v0, v3, v1, v2}, Lcom/sonyericsson/album/video/player/subtitle/SubtitleTypes;-><init>(Ljava/lang/String;ILjava/lang/String;)V

    sput-object v0, Lcom/sonyericsson/album/video/player/subtitle/SubtitleTypes;->SUBTITLE_TYPE_TTML:Lcom/sonyericsson/album/video/player/subtitle/SubtitleTypes;

    .line 12
    new-instance v0, Lcom/sonyericsson/album/video/player/subtitle/SubtitleTypes;

    const/4 v1, 0x3

    const-string v2, "application/x-subrip"

    const-string v3, "SUBTITLE_TYPE_SUBRIP"

    invoke-direct {v0, v3, v1, v2}, Lcom/sonyericsson/album/video/player/subtitle/SubtitleTypes;-><init>(Ljava/lang/String;ILjava/lang/String;)V

    sput-object v0, Lcom/sonyericsson/album/video/player/subtitle/SubtitleTypes;->SUBTITLE_TYPE_SUBRIP:Lcom/sonyericsson/album/video/player/subtitle/SubtitleTypes;

    .line 13
    new-instance v0, Lcom/sonyericsson/album/video/player/subtitle/SubtitleTypes;

    const/4 v1, 0x4

    const-string v2, "text/3gpp-tt"

    const-string v3, "SUBTITLE_TYPE_3GPP"

    invoke-direct {v0, v3, v1, v2}, Lcom/sonyericsson/album/video/player/subtitle/SubtitleTypes;-><init>(Ljava/lang/String;ILjava/lang/String;)V

    sput-object v0, Lcom/sonyericsson/album/video/player/subtitle/SubtitleTypes;->SUBTITLE_TYPE_3GPP:Lcom/sonyericsson/album/video/player/subtitle/SubtitleTypes;

    .line 14
    new-instance v0, Lcom/sonyericsson/album/video/player/subtitle/SubtitleTypes;

    const/4 v1, 0x5

    const-string v2, "unknown"

    const-string v3, "SUBTITLE_TYPE_UNKNOWN"

    invoke-direct {v0, v3, v1, v2}, Lcom/sonyericsson/album/video/player/subtitle/SubtitleTypes;-><init>(Ljava/lang/String;ILjava/lang/String;)V

    sput-object v0, Lcom/sonyericsson/album/video/player/subtitle/SubtitleTypes;->SUBTITLE_TYPE_UNKNOWN:Lcom/sonyericsson/album/video/player/subtitle/SubtitleTypes;

    .line 8
    invoke-static {}, Lcom/sonyericsson/album/video/player/subtitle/SubtitleTypes;->$values()[Lcom/sonyericsson/album/video/player/subtitle/SubtitleTypes;

    move-result-object v0

    sput-object v0, Lcom/sonyericsson/album/video/player/subtitle/SubtitleTypes;->$VALUES:[Lcom/sonyericsson/album/video/player/subtitle/SubtitleTypes;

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

    .line 16
    invoke-direct {p0, p1, p2}, Ljava/lang/Enum;-><init>(Ljava/lang/String;I)V

    .line 17
    iput-object p3, p0, Lcom/sonyericsson/album/video/player/subtitle/SubtitleTypes;->mimeType:Ljava/lang/String;

    return-void
.end method

.method public static valueOf(Ljava/lang/String;)Lcom/sonyericsson/album/video/player/subtitle/SubtitleTypes;
    .locals 1

    .line 8
    const-class v0, Lcom/sonyericsson/album/video/player/subtitle/SubtitleTypes;

    invoke-static {v0, p0}, Ljava/lang/Enum;->valueOf(Ljava/lang/Class;Ljava/lang/String;)Ljava/lang/Enum;

    move-result-object p0

    check-cast p0, Lcom/sonyericsson/album/video/player/subtitle/SubtitleTypes;

    return-object p0
.end method

.method public static values()[Lcom/sonyericsson/album/video/player/subtitle/SubtitleTypes;
    .locals 1

    .line 8
    sget-object v0, Lcom/sonyericsson/album/video/player/subtitle/SubtitleTypes;->$VALUES:[Lcom/sonyericsson/album/video/player/subtitle/SubtitleTypes;

    invoke-virtual {v0}, [Lcom/sonyericsson/album/video/player/subtitle/SubtitleTypes;->clone()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, [Lcom/sonyericsson/album/video/player/subtitle/SubtitleTypes;

    return-object v0
.end method


# virtual methods
.method public toString()Ljava/lang/String;
    .locals 0

    .line 24
    iget-object p0, p0, Lcom/sonyericsson/album/video/player/subtitle/SubtitleTypes;->mimeType:Ljava/lang/String;

    return-object p0
.end method
