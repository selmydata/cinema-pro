.class Lcom/sonyericsson/album/video/player/PlayerControllerTitleInfo;
.super Ljava/lang/Object;
.source "PlayerControllerTitleInfo.java"


# instance fields
.field private final mContext:Landroid/content/Context;


# direct methods
.method public constructor <init>(Landroid/content/Context;)V
    .locals 0

    .line 26
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    if-eqz p1, :cond_0

    .line 30
    iput-object p1, p0, Lcom/sonyericsson/album/video/player/PlayerControllerTitleInfo;->mContext:Landroid/content/Context;

    return-void

    .line 28
    :cond_0
    new-instance p0, Ljava/lang/IllegalArgumentException;

    const-string p1, "context must not be null"

    invoke-direct {p0, p1}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    throw p0
.end method

.method private getCinemaClipNum(Lcom/sonyericsson/album/video/metadata/common/VideoMetadata;)Ljava/lang/String;
    .locals 2

    .line 57
    invoke-static {p1}, Lcom/sonyericsson/album/video/common/Utils;->isCinemaClip(Lcom/sonyericsson/album/video/metadata/common/VideoMetadata;)Z

    move-result p0

    const/4 v0, 0x0

    if-nez p0, :cond_0

    return-object v0

    .line 61
    :cond_0
    invoke-virtual {p1}, Lcom/sonyericsson/album/video/metadata/common/VideoMetadata;->getTitle()Ljava/lang/String;

    move-result-object p0

    .line 62
    const-string p1, "_"

    invoke-virtual {p0, p1}, Ljava/lang/String;->split(Ljava/lang/String;)[Ljava/lang/String;

    move-result-object p0

    .line 63
    array-length p1, p0

    const/4 v1, 0x3

    if-le p1, v1, :cond_1

    .line 64
    aget-object v0, p0, v1

    :cond_1
    return-object v0
.end method


# virtual methods
.method public getTitle(Lcom/sonyericsson/album/video/metadata/common/VideoMetadata;Lcom/sonyericsson/album/video/player/IntentExtraMetadata;)Ljava/lang/String;
    .locals 4

    if-eqz p2, :cond_0

    .line 34
    invoke-virtual {p2}, Lcom/sonyericsson/album/video/player/IntentExtraMetadata;->getTitle()Ljava/lang/String;

    move-result-object p2

    goto :goto_0

    :cond_0
    const/4 p2, 0x0

    :goto_0
    if-eqz p1, :cond_3

    .line 37
    invoke-static {p2}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v0

    if-eqz v0, :cond_1

    .line 38
    invoke-virtual {p1}, Lcom/sonyericsson/album/video/metadata/common/VideoMetadata;->getTitle()Ljava/lang/String;

    move-result-object p2

    .line 41
    :cond_1
    invoke-virtual {p1}, Lcom/sonyericsson/album/video/metadata/common/VideoMetadata;->isCameraContent()Z

    move-result v0

    if-eqz v0, :cond_3

    .line 42
    invoke-direct {p0, p1}, Lcom/sonyericsson/album/video/player/PlayerControllerTitleInfo;->getCinemaClipNum(Lcom/sonyericsson/album/video/metadata/common/VideoMetadata;)Ljava/lang/String;

    move-result-object v0

    if-eqz v0, :cond_2

    .line 44
    iget-object p0, p0, Lcom/sonyericsson/album/video/player/PlayerControllerTitleInfo;->mContext:Landroid/content/Context;

    sget p1, Lcom/sonyericsson/album/video/R$string;->mv_clip_no_txt:I

    filled-new-array {v0}, [Ljava/lang/Object;

    move-result-object p2

    invoke-virtual {p0, p1, p2}, Landroid/content/Context;->getString(I[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object p0

    return-object p0

    .line 46
    :cond_2
    invoke-virtual {p1}, Lcom/sonyericsson/album/video/metadata/common/VideoMetadata;->getDateTaken()J

    move-result-wide v0

    const-wide/16 v2, 0x0

    cmp-long p1, v0, v2

    if-lez p1, :cond_3

    .line 48
    iget-object p0, p0, Lcom/sonyericsson/album/video/player/PlayerControllerTitleInfo;->mContext:Landroid/content/Context;

    new-instance p1, Ljava/util/Date;

    invoke-direct {p1, v0, v1}, Ljava/util/Date;-><init>(J)V

    invoke-static {p0, p1}, Lcom/sonyericsson/album/video/common/DateFormatter;->formatDateAndTime(Landroid/content/Context;Ljava/util/Date;)Ljava/lang/String;

    move-result-object p2

    :cond_3
    return-object p2
.end method
