.class Lcom/sonymobile/album/cinema/ui/project/ClipItemAdapter;
.super Lcom/sonymobile/album/cinema/common/widget/SortedMapAdapter;
.source "ClipItemAdapter.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/sonymobile/album/cinema/ui/project/ClipItemAdapter$ScreenGrabItemViewHolder;,
        Lcom/sonymobile/album/cinema/ui/project/ClipItemAdapter$ClipItemViewHolder;,
        Lcom/sonymobile/album/cinema/ui/project/ClipItemAdapter$BaseItemViewHolder;
    }
.end annotation

.annotation system Ldalvik/annotation/Signature;
    value = {
        "Lcom/sonymobile/album/cinema/common/widget/SortedMapAdapter<",
        "Ljava/lang/String;",
        "Lcom/sonymobile/album/cinema/ui/common/ComparableItem;",
        "Lcom/sonymobile/album/cinema/ui/project/ClipItemAdapter$BaseItemViewHolder;",
        ">;"
    }
.end annotation


# static fields
.field private static final CENTIS_IN_MILLIS:I = 0xa

.field private static final HOUR_IN_MILLIS:J = 0x36ee80L

.field private static final KEY_SCREEN_GRAB_ITEM:Ljava/lang/String; = "screen_grab"

.field private static final MINUTE_IN_MILLIS:J = 0xea60L

.field private static final SECOND_IN_MILLIS:I = 0x3e8

.field private static final THUMBNAIL_SIZE:I = 0x200

.field public static final VIEW_TYPE_CLIP_ITEM:I = 0x1

.field public static final VIEW_TYPE_SCREEN_GRAB_ITEM:I


# instance fields
.field private final CAPTURE_RATE_LOADER_TAG:Ljava/lang/String;

.field private final mCacheManager:Lcom/sonymobile/cinemapro/common/util/project/MemoryCacheManager;

.field private final mCaptureRateLoaderManager:Lcom/sonymobile/album/cinema/common/app/LazyLoaderManager;

.field private mItemChoiceHelper:Lcom/sonymobile/album/cinema/common/widget/ItemChoiceHelper;

.field private final mLoaderManager:Lcom/sonymobile/album/cinema/common/app/LazyLoaderManager;

.field private mProjectInfo:Lcom/sonymobile/cinemapro/common/util/project/ProjectInfo;


# direct methods
.method static bridge synthetic -$$Nest$fgetmCacheManager(Lcom/sonymobile/album/cinema/ui/project/ClipItemAdapter;)Lcom/sonymobile/cinemapro/common/util/project/MemoryCacheManager;
    .locals 0

    iget-object p0, p0, Lcom/sonymobile/album/cinema/ui/project/ClipItemAdapter;->mCacheManager:Lcom/sonymobile/cinemapro/common/util/project/MemoryCacheManager;

    return-object p0
.end method

.method static bridge synthetic -$$Nest$mgetThumbnailCacheKey(Lcom/sonymobile/album/cinema/ui/project/ClipItemAdapter;Lcom/sonymobile/album/cinema/ui/common/ScreenGrabItem;)Ljava/lang/String;
    .locals 0

    invoke-direct {p0, p1}, Lcom/sonymobile/album/cinema/ui/project/ClipItemAdapter;->getThumbnailCacheKey(Lcom/sonymobile/album/cinema/ui/common/ScreenGrabItem;)Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method

.method public constructor <init>(Lcom/sonymobile/album/cinema/common/app/LazyLoaderManager;Lcom/sonymobile/album/cinema/common/app/LazyLoaderManager;Lcom/sonymobile/cinemapro/common/util/project/MemoryCacheManager;)V
    .locals 1

    .line 86
    const-class v0, Lcom/sonymobile/album/cinema/ui/common/ComparableItem;

    invoke-direct {p0, v0}, Lcom/sonymobile/album/cinema/common/widget/SortedMapAdapter;-><init>(Ljava/lang/Class;)V

    .line 66
    invoke-virtual {p0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/Class;->getSimpleName()Ljava/lang/String;

    move-result-object v0

    iput-object v0, p0, Lcom/sonymobile/album/cinema/ui/project/ClipItemAdapter;->CAPTURE_RATE_LOADER_TAG:Ljava/lang/String;

    .line 88
    iput-object p1, p0, Lcom/sonymobile/album/cinema/ui/project/ClipItemAdapter;->mLoaderManager:Lcom/sonymobile/album/cinema/common/app/LazyLoaderManager;

    .line 89
    iput-object p2, p0, Lcom/sonymobile/album/cinema/ui/project/ClipItemAdapter;->mCaptureRateLoaderManager:Lcom/sonymobile/album/cinema/common/app/LazyLoaderManager;

    .line 90
    iput-object p3, p0, Lcom/sonymobile/album/cinema/ui/project/ClipItemAdapter;->mCacheManager:Lcom/sonymobile/cinemapro/common/util/project/MemoryCacheManager;

    return-void
.end method

.method private createCaptureRateText(Ljava/lang/String;Lcom/sonymobile/cinemapro/common/util/media/ContentRecordSettingsItem;)Ljava/lang/String;
    .locals 3

    .line 369
    invoke-virtual {p0}, Lcom/sonymobile/album/cinema/ui/project/ClipItemAdapter;->getContext()Landroid/content/Context;

    move-result-object v0

    .line 372
    const-string v1, ""

    if-nez v0, :cond_0

    return-object v1

    .line 378
    :cond_0
    invoke-virtual {p1}, Ljava/lang/String;->isEmpty()Z

    move-result v2

    if-eqz v2, :cond_2

    .line 379
    iget-object p1, p0, Lcom/sonymobile/album/cinema/ui/project/ClipItemAdapter;->mProjectInfo:Lcom/sonymobile/cinemapro/common/util/project/ProjectInfo;

    if-eqz p1, :cond_1

    iget-object p1, p1, Lcom/sonymobile/cinemapro/common/util/project/ProjectInfo;->fpsText:Ljava/lang/String;

    if-eqz p1, :cond_1

    .line 380
    iget-object p0, p0, Lcom/sonymobile/album/cinema/ui/project/ClipItemAdapter;->mProjectInfo:Lcom/sonymobile/cinemapro/common/util/project/ProjectInfo;

    iget-object p1, p0, Lcom/sonymobile/cinemapro/common/util/project/ProjectInfo;->fpsText:Ljava/lang/String;

    goto :goto_0

    :cond_1
    return-object v1

    :cond_2
    if-eqz p2, :cond_3

    .line 386
    invoke-virtual {p2}, Lcom/sonymobile/cinemapro/common/util/media/ContentRecordSettingsItem;->getFps()Ljava/lang/String;

    move-result-object p0

    invoke-static {p0}, Lcom/sonymobile/cinemapro/common/util/media/parameter/Fps;->getFpsValue(Ljava/lang/String;)F

    move-result p0

    invoke-static {p0}, Ljava/lang/Float;->toString(F)Ljava/lang/String;

    move-result-object p1

    .line 391
    :cond_3
    :goto_0
    :try_start_0
    new-instance p0, Ljava/math/BigDecimal;

    invoke-direct {p0, p1}, Ljava/math/BigDecimal;-><init>(Ljava/lang/String;)V

    sget-object p1, Ljava/math/RoundingMode;->DOWN:Ljava/math/RoundingMode;

    const/4 p2, 0x2

    invoke-virtual {p0, p2, p1}, Ljava/math/BigDecimal;->setScale(ILjava/math/RoundingMode;)Ljava/math/BigDecimal;

    move-result-object p0

    .line 392
    invoke-virtual {p0}, Ljava/math/BigDecimal;->stripTrailingZeros()Ljava/math/BigDecimal;

    move-result-object p0

    .line 393
    sget p1, Lcom/sonymobile/album/cinema/R$string;->cinema_arch_rec_clip_fps_txt:I

    const/4 p2, 0x1

    new-array p2, p2, [Ljava/lang/Object;

    .line 394
    invoke-virtual {p0}, Ljava/math/BigDecimal;->toPlainString()Ljava/lang/String;

    move-result-object p0

    const/4 v2, 0x0

    aput-object p0, p2, v2

    .line 393
    invoke-virtual {v0, p1, p2}, Landroid/content/Context;->getString(I[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v1
    :try_end_0
    .catch Ljava/lang/NumberFormatException; {:try_start_0 .. :try_end_0} :catch_0

    :catch_0
    return-object v1
.end method

.method private getCaptureRateLoaderCallbacks()Lcom/sonymobile/album/cinema/common/app/LazyLoaderManager$LazyLoaderCallbacks;
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Lcom/sonymobile/album/cinema/common/app/LazyLoaderManager$LazyLoaderCallbacks<",
            "Lcom/sonymobile/album/cinema/ui/project/ClipItem;",
            ">;"
        }
    .end annotation

    .line 344
    new-instance v0, Lcom/sonymobile/album/cinema/ui/project/ClipItemAdapter$3;

    invoke-direct {v0, p0}, Lcom/sonymobile/album/cinema/ui/project/ClipItemAdapter$3;-><init>(Lcom/sonymobile/album/cinema/ui/project/ClipItemAdapter;)V

    return-object v0
.end method

.method private getLoader(Lcom/sonymobile/album/cinema/ui/common/ScreenGrabItem;)Lcom/sonymobile/album/cinema/ui/common/ImageThumbnailLoader;
    .locals 3

    .line 304
    new-instance v0, Lcom/sonymobile/album/cinema/ui/common/ImageThumbnailLoader;

    invoke-virtual {p0}, Lcom/sonymobile/album/cinema/ui/project/ClipItemAdapter;->getContext()Landroid/content/Context;

    move-result-object p0

    iget-wide v1, p1, Lcom/sonymobile/album/cinema/ui/common/ScreenGrabItem;->id:J

    const/16 p1, 0x200

    invoke-direct {v0, p0, v1, v2, p1}, Lcom/sonymobile/album/cinema/ui/common/ImageThumbnailLoader;-><init>(Landroid/content/Context;JI)V

    return-object v0
.end method

.method private getLoader(Lcom/sonymobile/album/cinema/ui/project/ClipItem;)Lcom/sonymobile/album/cinema/ui/common/VideoThumbnailLoader;
    .locals 3

    .line 300
    new-instance v0, Lcom/sonymobile/album/cinema/ui/common/VideoThumbnailLoader;

    invoke-virtual {p0}, Lcom/sonymobile/album/cinema/ui/project/ClipItemAdapter;->getContext()Landroid/content/Context;

    move-result-object p0

    iget-wide v1, p1, Lcom/sonymobile/album/cinema/ui/project/ClipItem;->id:J

    const/16 p1, 0x200

    invoke-direct {v0, p0, v1, v2, p1}, Lcom/sonymobile/album/cinema/ui/common/VideoThumbnailLoader;-><init>(Landroid/content/Context;JI)V

    return-object v0
.end method

.method private getLoaderCallbacks(Lcom/sonymobile/album/cinema/ui/common/ScreenGrabItem;)Lcom/sonymobile/album/cinema/common/app/LazyLoaderManager$LazyLoaderCallbacks;
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lcom/sonymobile/album/cinema/ui/common/ScreenGrabItem;",
            ")",
            "Lcom/sonymobile/album/cinema/common/app/LazyLoaderManager$LazyLoaderCallbacks<",
            "Lcom/sonymobile/album/cinema/ui/common/Thumbnail;",
            ">;"
        }
    .end annotation

    .line 328
    new-instance v0, Lcom/sonymobile/album/cinema/ui/project/ClipItemAdapter$2;

    invoke-direct {v0, p0, p1}, Lcom/sonymobile/album/cinema/ui/project/ClipItemAdapter$2;-><init>(Lcom/sonymobile/album/cinema/ui/project/ClipItemAdapter;Lcom/sonymobile/album/cinema/ui/common/ScreenGrabItem;)V

    return-object v0
.end method

.method private getLoaderCallbacks(Lcom/sonymobile/album/cinema/ui/project/ClipItem;)Lcom/sonymobile/album/cinema/common/app/LazyLoaderManager$LazyLoaderCallbacks;
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lcom/sonymobile/album/cinema/ui/project/ClipItem;",
            ")",
            "Lcom/sonymobile/album/cinema/common/app/LazyLoaderManager$LazyLoaderCallbacks<",
            "Lcom/sonymobile/album/cinema/ui/common/Thumbnail;",
            ">;"
        }
    .end annotation

    .line 310
    new-instance v0, Lcom/sonymobile/album/cinema/ui/project/ClipItemAdapter$1;

    invoke-direct {v0, p0, p1}, Lcom/sonymobile/album/cinema/ui/project/ClipItemAdapter$1;-><init>(Lcom/sonymobile/album/cinema/ui/project/ClipItemAdapter;Lcom/sonymobile/album/cinema/ui/project/ClipItem;)V

    return-object v0
.end method

.method private getThumbnailCacheKey(Lcom/sonymobile/album/cinema/ui/common/ScreenGrabItem;)Ljava/lang/String;
    .locals 2

    .line 361
    new-instance p0, Ljava/lang/StringBuilder;

    invoke-direct {p0}, Ljava/lang/StringBuilder;-><init>()V

    iget-object v0, p1, Lcom/sonymobile/album/cinema/ui/common/ScreenGrabItem;->screenGrabVolumeName:Ljava/lang/String;

    invoke-virtual {p0, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    const-string v0, "_"

    invoke-virtual {p0, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    iget-object v1, p1, Lcom/sonymobile/album/cinema/ui/common/ScreenGrabItem;->latestScreenGrabDisplayName:Ljava/lang/String;

    invoke-virtual {p0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-virtual {p0, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    iget p1, p1, Lcom/sonymobile/album/cinema/ui/common/ScreenGrabItem;->latestScreenGrabOrientation:I

    invoke-virtual {p0, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method

.method private onBindViewHolder(Lcom/sonymobile/album/cinema/ui/project/ClipItemAdapter$ClipItemViewHolder;I)V
    .locals 21

    move-object/from16 v0, p0

    move-object/from16 v1, p1

    move/from16 v2, p2

    .line 185
    invoke-virtual {v0, v2}, Lcom/sonymobile/album/cinema/ui/project/ClipItemAdapter;->get(I)Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Lcom/sonymobile/album/cinema/ui/project/ClipItem;

    .line 188
    iget-object v4, v0, Lcom/sonymobile/album/cinema/ui/project/ClipItemAdapter;->mItemChoiceHelper:Lcom/sonymobile/album/cinema/common/widget/ItemChoiceHelper;

    const/4 v6, -0x1

    const/4 v7, 0x0

    if-eqz v4, :cond_2

    .line 189
    invoke-virtual {v4, v2}, Lcom/sonymobile/album/cinema/common/widget/ItemChoiceHelper;->getCheckedItemOrder(I)I

    move-result v2

    const/4 v4, 0x1

    if-eq v2, v6, :cond_0

    move v8, v4

    goto :goto_0

    :cond_0
    const/4 v8, 0x0

    .line 191
    :goto_0
    iget-object v9, v1, Lcom/sonymobile/album/cinema/ui/project/ClipItemAdapter$ClipItemViewHolder;->frame:Lcom/sonymobile/album/cinema/common/widget/CheckableConstraintLayout;

    invoke-virtual {v9, v8}, Lcom/sonymobile/album/cinema/common/widget/CheckableConstraintLayout;->setChecked(Z)V

    .line 192
    iget-object v9, v1, Lcom/sonymobile/album/cinema/ui/project/ClipItemAdapter$ClipItemViewHolder;->selection_order:Landroid/widget/TextView;

    if-eqz v8, :cond_1

    add-int/2addr v2, v4

    invoke-static {v2}, Ljava/lang/String;->valueOf(I)Ljava/lang/String;

    move-result-object v2

    goto :goto_1

    :cond_1
    move-object v2, v7

    :goto_1
    invoke-virtual {v9, v2}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 196
    :cond_2
    iget-object v2, v3, Lcom/sonymobile/album/cinema/ui/project/ClipItem;->title:Ljava/lang/String;

    const-string v4, "MOV_CINEMA_CLIP_"

    invoke-virtual {v2, v4}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v2

    if-eqz v2, :cond_3

    iget-object v2, v3, Lcom/sonymobile/album/cinema/ui/project/ClipItem;->title:Ljava/lang/String;

    .line 197
    invoke-virtual {v2}, Ljava/lang/String;->length()I

    move-result v2

    const/16 v4, 0x13

    if-lt v2, v4, :cond_3

    .line 198
    iget-object v2, v1, Lcom/sonymobile/album/cinema/ui/project/ClipItemAdapter$ClipItemViewHolder;->title:Landroid/widget/TextView;

    iget-object v8, v3, Lcom/sonymobile/album/cinema/ui/project/ClipItem;->title:Ljava/lang/String;

    const/16 v9, 0x10

    invoke-virtual {v8, v9, v4}, Ljava/lang/String;->substring(II)Ljava/lang/String;

    move-result-object v4

    invoke-virtual {v2, v4}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    goto :goto_2

    .line 201
    :cond_3
    iget-object v2, v1, Lcom/sonymobile/album/cinema/ui/project/ClipItemAdapter$ClipItemViewHolder;->title:Landroid/widget/TextView;

    iget-object v4, v3, Lcom/sonymobile/album/cinema/ui/project/ClipItem;->title:Ljava/lang/String;

    invoke-virtual {v2, v4}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 205
    :goto_2
    iget-object v2, v3, Lcom/sonymobile/album/cinema/ui/project/ClipItem;->contentRecordSettingsItem:Lcom/sonymobile/cinemapro/common/util/media/ContentRecordSettingsItem;

    if-eqz v2, :cond_5

    .line 207
    invoke-virtual {v2}, Lcom/sonymobile/cinemapro/common/util/media/ContentRecordSettingsItem;->getLook()Ljava/lang/String;

    move-result-object v4

    invoke-static {v4}, Lcom/sonymobile/cinemapro/common/util/media/parameter/Look;->getShortStringResId(Ljava/lang/String;)I

    move-result v4

    if-eq v4, v6, :cond_4

    .line 209
    iget-object v6, v1, Lcom/sonymobile/album/cinema/ui/project/ClipItemAdapter$ClipItemViewHolder;->look:Landroid/widget/TextView;

    invoke-virtual {v6, v4}, Landroid/widget/TextView;->setText(I)V

    goto :goto_3

    .line 211
    :cond_4
    iget-object v4, v1, Lcom/sonymobile/album/cinema/ui/project/ClipItemAdapter$ClipItemViewHolder;->look:Landroid/widget/TextView;

    invoke-virtual {v4, v7}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 216
    :cond_5
    :goto_3
    iget-wide v8, v3, Lcom/sonymobile/album/cinema/ui/project/ClipItem;->duration:J

    const-wide/32 v10, 0x36ee80

    div-long/2addr v8, v10

    .line 217
    iget-wide v12, v3, Lcom/sonymobile/album/cinema/ui/project/ClipItem;->duration:J

    rem-long/2addr v12, v10

    const-wide/32 v10, 0xea60

    div-long/2addr v12, v10

    .line 218
    iget-wide v14, v3, Lcom/sonymobile/album/cinema/ui/project/ClipItem;->duration:J

    rem-long/2addr v14, v10

    const-wide/16 v10, 0x3e8

    div-long/2addr v14, v10

    .line 219
    iget-wide v5, v3, Lcom/sonymobile/album/cinema/ui/project/ClipItem;->duration:J

    rem-long/2addr v5, v10

    const-wide/16 v16, 0xa

    div-long v5, v5, v16

    .line 220
    iget-object v4, v0, Lcom/sonymobile/album/cinema/ui/project/ClipItemAdapter;->mProjectInfo:Lcom/sonymobile/cinemapro/common/util/project/ProjectInfo;

    move-wide/from16 v17, v8

    if-eqz v4, :cond_6

    iget-wide v7, v4, Lcom/sonymobile/cinemapro/common/util/project/ProjectInfo;->fpsValue:D

    const-wide/16 v19, 0x0

    cmpl-double v4, v7, v19

    if-lez v4, :cond_6

    .line 221
    iget-wide v4, v3, Lcom/sonymobile/album/cinema/ui/project/ClipItem;->duration:J

    rem-long/2addr v4, v10

    .line 222
    iget-object v6, v0, Lcom/sonymobile/album/cinema/ui/project/ClipItemAdapter;->mProjectInfo:Lcom/sonymobile/cinemapro/common/util/project/ProjectInfo;

    iget-wide v6, v6, Lcom/sonymobile/cinemapro/common/util/project/ProjectInfo;->fpsValue:D

    const-wide v8, 0x408f400000000000L    # 1000.0

    div-double/2addr v8, v6

    long-to-double v4, v4

    div-double/2addr v4, v8

    .line 223
    invoke-static {v4, v5}, Ljava/lang/Math;->ceil(D)D

    move-result-wide v4

    double-to-int v4, v4

    int-to-long v5, v4

    .line 225
    :cond_6
    iget-object v4, v1, Lcom/sonymobile/album/cinema/ui/project/ClipItemAdapter$ClipItemViewHolder;->taken_date:Landroid/widget/TextView;

    .line 226
    invoke-virtual/range {p0 .. p0}, Lcom/sonymobile/album/cinema/ui/project/ClipItemAdapter;->getContext()Landroid/content/Context;

    move-result-object v7

    sget v8, Lcom/sonymobile/album/cinema/R$string;->cine_arch_dnt_clip_taken_date_format_txt:I

    iget-wide v9, v3, Lcom/sonymobile/album/cinema/ui/project/ClipItem;->dateTaken:J

    .line 227
    invoke-static {v9, v10}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object v9

    filled-new-array {v9}, [Ljava/lang/Object;

    move-result-object v9

    .line 226
    invoke-virtual {v7, v8, v9}, Landroid/content/Context;->getString(I[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v7

    .line 225
    invoke-virtual {v4, v7}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 228
    iget-object v4, v1, Lcom/sonymobile/album/cinema/ui/project/ClipItemAdapter$ClipItemViewHolder;->duration:Landroid/widget/TextView;

    .line 229
    invoke-virtual/range {p0 .. p0}, Lcom/sonymobile/album/cinema/ui/project/ClipItemAdapter;->getContext()Landroid/content/Context;

    move-result-object v7

    sget v8, Lcom/sonymobile/album/cinema/R$string;->cine_arch_dnt_clip_duration_format_txt:I

    .line 230
    invoke-static/range {v17 .. v18}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object v9

    invoke-static {v12, v13}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object v10

    invoke-static {v14, v15}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object v11

    invoke-static {v5, v6}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object v5

    filled-new-array {v9, v10, v11, v5}, [Ljava/lang/Object;

    move-result-object v5

    .line 229
    invoke-virtual {v7, v8, v5}, Landroid/content/Context;->getString(I[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v5

    .line 228
    invoke-virtual {v4, v5}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 233
    iget-object v4, v1, Lcom/sonymobile/album/cinema/ui/project/ClipItemAdapter$ClipItemViewHolder;->flag:Landroid/widget/ImageView;

    iget-boolean v5, v3, Lcom/sonymobile/album/cinema/ui/project/ClipItem;->flagged:Z

    if-eqz v5, :cond_7

    const/4 v5, 0x0

    goto :goto_4

    :cond_7
    const/4 v5, 0x4

    :goto_4
    invoke-virtual {v4, v5}, Landroid/widget/ImageView;->setVisibility(I)V

    .line 236
    iget-object v4, v0, Lcom/sonymobile/album/cinema/ui/project/ClipItemAdapter;->mCacheManager:Lcom/sonymobile/cinemapro/common/util/project/MemoryCacheManager;

    invoke-virtual {v3}, Lcom/sonymobile/album/cinema/ui/project/ClipItem;->getContentKey()Ljava/lang/String;

    move-result-object v5

    invoke-virtual {v4, v5}, Lcom/sonymobile/cinemapro/common/util/project/MemoryCacheManager;->get(Ljava/lang/String;)Lcom/sonymobile/cinemapro/common/util/project/MemoryCacheManager$Cacheable;

    move-result-object v4

    check-cast v4, Lcom/sonymobile/album/cinema/ui/common/Thumbnail;

    .line 237
    iget-object v5, v1, Lcom/sonymobile/album/cinema/ui/project/ClipItemAdapter$ClipItemViewHolder;->thumbnail:Landroid/widget/ImageView;

    invoke-virtual {v5, v4}, Landroid/widget/ImageView;->setImageDrawable(Landroid/graphics/drawable/Drawable;)V

    const/4 v5, 0x0

    .line 238
    iput-object v5, v1, Lcom/sonymobile/album/cinema/ui/project/ClipItemAdapter$ClipItemViewHolder;->loader:Lcom/sonymobile/album/cinema/common/app/LazyLoader;

    if-nez v4, :cond_8

    .line 240
    invoke-direct {v0, v3}, Lcom/sonymobile/album/cinema/ui/project/ClipItemAdapter;->getLoader(Lcom/sonymobile/album/cinema/ui/project/ClipItem;)Lcom/sonymobile/album/cinema/ui/common/VideoThumbnailLoader;

    move-result-object v4

    iput-object v4, v1, Lcom/sonymobile/album/cinema/ui/project/ClipItemAdapter$ClipItemViewHolder;->loader:Lcom/sonymobile/album/cinema/common/app/LazyLoader;

    .line 241
    iget-object v4, v0, Lcom/sonymobile/album/cinema/ui/project/ClipItemAdapter;->mLoaderManager:Lcom/sonymobile/album/cinema/common/app/LazyLoaderManager;

    invoke-virtual {v3}, Lcom/sonymobile/album/cinema/ui/project/ClipItem;->getContentKey()Ljava/lang/String;

    move-result-object v5

    iget-object v6, v1, Lcom/sonymobile/album/cinema/ui/project/ClipItemAdapter$ClipItemViewHolder;->loader:Lcom/sonymobile/album/cinema/common/app/LazyLoader;

    invoke-direct {v0, v3}, Lcom/sonymobile/album/cinema/ui/project/ClipItemAdapter;->getLoaderCallbacks(Lcom/sonymobile/album/cinema/ui/project/ClipItem;)Lcom/sonymobile/album/cinema/common/app/LazyLoaderManager$LazyLoaderCallbacks;

    move-result-object v7

    invoke-virtual {v4, v5, v6, v7}, Lcom/sonymobile/album/cinema/common/app/LazyLoaderManager;->submit(Ljava/lang/String;Lcom/sonymobile/album/cinema/common/app/LazyLoader;Lcom/sonymobile/album/cinema/common/app/LazyLoaderManager$LazyLoaderCallbacks;)V

    goto :goto_6

    .line 243
    :cond_8
    iget-object v5, v1, Lcom/sonymobile/album/cinema/ui/project/ClipItemAdapter$ClipItemViewHolder;->thumbnail:Landroid/widget/ImageView;

    .line 244
    iget-boolean v4, v4, Lcom/sonymobile/album/cinema/ui/common/Thumbnail;->corrupted:Z

    if-eqz v4, :cond_9

    sget-object v4, Landroid/widget/ImageView$ScaleType;->CENTER:Landroid/widget/ImageView$ScaleType;

    goto :goto_5

    :cond_9
    sget-object v4, Landroid/widget/ImageView$ScaleType;->CENTER_CROP:Landroid/widget/ImageView$ScaleType;

    .line 243
    :goto_5
    invoke-virtual {v5, v4}, Landroid/widget/ImageView;->setScaleType(Landroid/widget/ImageView$ScaleType;)V

    .line 248
    :goto_6
    iget-object v4, v0, Lcom/sonymobile/album/cinema/ui/project/ClipItemAdapter;->mCacheManager:Lcom/sonymobile/cinemapro/common/util/project/MemoryCacheManager;

    .line 249
    invoke-virtual {v3}, Lcom/sonymobile/album/cinema/ui/project/ClipItem;->getCaptureRateCacheKey()Ljava/lang/String;

    move-result-object v5

    invoke-virtual {v4, v5}, Lcom/sonymobile/cinemapro/common/util/project/MemoryCacheManager;->get(Ljava/lang/String;)Lcom/sonymobile/cinemapro/common/util/project/MemoryCacheManager$Cacheable;

    move-result-object v4

    check-cast v4, Lcom/sonymobile/album/cinema/ui/project/ClipItemCaptureRate;

    if-nez v4, :cond_a

    .line 252
    invoke-virtual/range {p0 .. p0}, Lcom/sonymobile/album/cinema/ui/project/ClipItemAdapter;->getContext()Landroid/content/Context;

    move-result-object v2

    invoke-virtual {v3, v2}, Lcom/sonymobile/album/cinema/ui/project/ClipItem;->createCaptureRateLoader(Landroid/content/Context;)Lcom/sonymobile/album/cinema/ui/project/CaptureRateLoader;

    move-result-object v2

    iput-object v2, v1, Lcom/sonymobile/album/cinema/ui/project/ClipItemAdapter$ClipItemViewHolder;->captureRateLoader:Lcom/sonymobile/album/cinema/common/app/LazyLoader;

    .line 253
    iget-object v2, v0, Lcom/sonymobile/album/cinema/ui/project/ClipItemAdapter;->mCaptureRateLoaderManager:Lcom/sonymobile/album/cinema/common/app/LazyLoaderManager;

    iget-object v1, v1, Lcom/sonymobile/album/cinema/ui/project/ClipItemAdapter$ClipItemViewHolder;->captureRateLoader:Lcom/sonymobile/album/cinema/common/app/LazyLoader;

    .line 254
    invoke-direct/range {p0 .. p0}, Lcom/sonymobile/album/cinema/ui/project/ClipItemAdapter;->getCaptureRateLoaderCallbacks()Lcom/sonymobile/album/cinema/common/app/LazyLoaderManager$LazyLoaderCallbacks;

    move-result-object v4

    iget-object v0, v0, Lcom/sonymobile/album/cinema/ui/project/ClipItemAdapter;->CAPTURE_RATE_LOADER_TAG:Ljava/lang/String;

    .line 253
    invoke-virtual {v3, v2, v1, v4, v0}, Lcom/sonymobile/album/cinema/ui/project/ClipItem;->loadCaptureRate(Lcom/sonymobile/album/cinema/common/app/LazyLoaderManager;Lcom/sonymobile/album/cinema/common/app/LazyLoader;Lcom/sonymobile/album/cinema/common/app/LazyLoaderManager$LazyLoaderCallbacks;Ljava/lang/String;)V

    goto :goto_7

    .line 256
    :cond_a
    iget-object v1, v1, Lcom/sonymobile/album/cinema/ui/project/ClipItemAdapter$ClipItemViewHolder;->capture_fps:Landroid/widget/TextView;

    iget-object v3, v4, Lcom/sonymobile/album/cinema/ui/project/ClipItemCaptureRate;->captureRate:Ljava/lang/String;

    invoke-direct {v0, v3, v2}, Lcom/sonymobile/album/cinema/ui/project/ClipItemAdapter;->createCaptureRateText(Ljava/lang/String;Lcom/sonymobile/cinemapro/common/util/media/ContentRecordSettingsItem;)Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v1, v0}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    :goto_7
    return-void
.end method

.method private onBindViewHolder(Lcom/sonymobile/album/cinema/ui/project/ClipItemAdapter$ScreenGrabItemViewHolder;I)V
    .locals 4

    .line 157
    iget-object v0, p1, Lcom/sonymobile/album/cinema/ui/project/ClipItemAdapter$ScreenGrabItemViewHolder;->itemView:Landroid/view/View;

    iget-object v1, p0, Lcom/sonymobile/album/cinema/ui/project/ClipItemAdapter;->mItemChoiceHelper:Lcom/sonymobile/album/cinema/common/widget/ItemChoiceHelper;

    if-eqz v1, :cond_1

    .line 158
    invoke-virtual {v1}, Lcom/sonymobile/album/cinema/common/widget/ItemChoiceHelper;->getChoiceMode()I

    move-result v1

    if-nez v1, :cond_0

    goto :goto_0

    :cond_0
    const/4 v1, 0x0

    goto :goto_1

    :cond_1
    :goto_0
    const/4 v1, 0x1

    .line 157
    :goto_1
    invoke-virtual {v0, v1}, Landroid/view/View;->setEnabled(Z)V

    .line 160
    invoke-virtual {p0, p2}, Lcom/sonymobile/album/cinema/ui/project/ClipItemAdapter;->get(I)Ljava/lang/Object;

    move-result-object p2

    check-cast p2, Lcom/sonymobile/album/cinema/ui/common/ScreenGrabItem;

    .line 163
    iget-object v0, p0, Lcom/sonymobile/album/cinema/ui/project/ClipItemAdapter;->mCacheManager:Lcom/sonymobile/cinemapro/common/util/project/MemoryCacheManager;

    invoke-direct {p0, p2}, Lcom/sonymobile/album/cinema/ui/project/ClipItemAdapter;->getThumbnailCacheKey(Lcom/sonymobile/album/cinema/ui/common/ScreenGrabItem;)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Lcom/sonymobile/cinemapro/common/util/project/MemoryCacheManager;->get(Ljava/lang/String;)Lcom/sonymobile/cinemapro/common/util/project/MemoryCacheManager$Cacheable;

    move-result-object v0

    check-cast v0, Lcom/sonymobile/album/cinema/ui/common/Thumbnail;

    .line 164
    iget-object v1, p1, Lcom/sonymobile/album/cinema/ui/project/ClipItemAdapter$ScreenGrabItemViewHolder;->thumbnail:Landroid/widget/ImageView;

    invoke-virtual {v1, v0}, Landroid/widget/ImageView;->setImageDrawable(Landroid/graphics/drawable/Drawable;)V

    const/4 v1, 0x0

    .line 165
    iput-object v1, p1, Lcom/sonymobile/album/cinema/ui/project/ClipItemAdapter$ScreenGrabItemViewHolder;->loader:Lcom/sonymobile/album/cinema/common/app/LazyLoader;

    if-nez v0, :cond_2

    .line 167
    invoke-direct {p0, p2}, Lcom/sonymobile/album/cinema/ui/project/ClipItemAdapter;->getLoader(Lcom/sonymobile/album/cinema/ui/common/ScreenGrabItem;)Lcom/sonymobile/album/cinema/ui/common/ImageThumbnailLoader;

    move-result-object v0

    iput-object v0, p1, Lcom/sonymobile/album/cinema/ui/project/ClipItemAdapter$ScreenGrabItemViewHolder;->loader:Lcom/sonymobile/album/cinema/common/app/LazyLoader;

    .line 168
    iget-object v0, p0, Lcom/sonymobile/album/cinema/ui/project/ClipItemAdapter;->mLoaderManager:Lcom/sonymobile/album/cinema/common/app/LazyLoaderManager;

    iget-object v1, p2, Lcom/sonymobile/album/cinema/ui/common/ScreenGrabItem;->latestScreenGrabDisplayName:Ljava/lang/String;

    iget-object v2, p1, Lcom/sonymobile/album/cinema/ui/project/ClipItemAdapter$ScreenGrabItemViewHolder;->loader:Lcom/sonymobile/album/cinema/common/app/LazyLoader;

    .line 169
    invoke-direct {p0, p2}, Lcom/sonymobile/album/cinema/ui/project/ClipItemAdapter;->getLoaderCallbacks(Lcom/sonymobile/album/cinema/ui/common/ScreenGrabItem;)Lcom/sonymobile/album/cinema/common/app/LazyLoaderManager$LazyLoaderCallbacks;

    move-result-object v3

    .line 168
    invoke-virtual {v0, v1, v2, v3}, Lcom/sonymobile/album/cinema/common/app/LazyLoaderManager;->submit(Ljava/lang/String;Lcom/sonymobile/album/cinema/common/app/LazyLoader;Lcom/sonymobile/album/cinema/common/app/LazyLoaderManager$LazyLoaderCallbacks;)V

    goto :goto_3

    .line 171
    :cond_2
    iget-object v1, p1, Lcom/sonymobile/album/cinema/ui/project/ClipItemAdapter$ScreenGrabItemViewHolder;->thumbnail:Landroid/widget/ImageView;

    .line 172
    iget-boolean v0, v0, Lcom/sonymobile/album/cinema/ui/common/Thumbnail;->corrupted:Z

    if-eqz v0, :cond_3

    sget-object v0, Landroid/widget/ImageView$ScaleType;->CENTER:Landroid/widget/ImageView$ScaleType;

    goto :goto_2

    :cond_3
    sget-object v0, Landroid/widget/ImageView$ScaleType;->CENTER_CROP:Landroid/widget/ImageView$ScaleType;

    .line 171
    :goto_2
    invoke-virtual {v1, v0}, Landroid/widget/ImageView;->setScaleType(Landroid/widget/ImageView$ScaleType;)V

    .line 175
    :goto_3
    iget-object p1, p1, Lcom/sonymobile/album/cinema/ui/project/ClipItemAdapter$ScreenGrabItemViewHolder;->number_of_items:Landroid/widget/TextView;

    invoke-virtual {p0}, Lcom/sonymobile/album/cinema/ui/project/ClipItemAdapter;->getContext()Landroid/content/Context;

    move-result-object p0

    invoke-virtual {p0}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object p0

    sget v0, Lcom/sonymobile/album/cinema/R$plurals;->cine_arch_panel_number_grab_txt:I

    iget v1, p2, Lcom/sonymobile/album/cinema/ui/common/ScreenGrabItem;->numberOfScreenGrabs:I

    iget p2, p2, Lcom/sonymobile/album/cinema/ui/common/ScreenGrabItem;->numberOfScreenGrabs:I

    .line 177
    invoke-static {p2}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object p2

    filled-new-array {p2}, [Ljava/lang/Object;

    move-result-object p2

    .line 176
    invoke-virtual {p0, v0, v1, p2}, Landroid/content/res/Resources;->getQuantityString(II[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object p0

    .line 175
    invoke-virtual {p1, p0}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    return-void
.end method


# virtual methods
.method public getItemViewType(I)I
    .locals 0

    .line 115
    invoke-virtual {p0, p1}, Lcom/sonymobile/album/cinema/ui/project/ClipItemAdapter;->get(I)Ljava/lang/Object;

    move-result-object p0

    .line 116
    instance-of p1, p0, Lcom/sonymobile/album/cinema/ui/common/ScreenGrabItem;

    if-eqz p1, :cond_0

    const/4 p0, 0x0

    return p0

    .line 118
    :cond_0
    instance-of p0, p0, Lcom/sonymobile/album/cinema/ui/project/ClipItem;

    if-eqz p0, :cond_1

    const/4 p0, 0x1

    return p0

    .line 121
    :cond_1
    new-instance p0, Ljava/lang/IllegalArgumentException;

    invoke-direct {p0}, Ljava/lang/IllegalArgumentException;-><init>()V

    throw p0
.end method

.method public onAttachedToRecyclerView(Landroidx/recyclerview/widget/RecyclerView;)V
    .locals 0

    .line 99
    invoke-super {p0, p1}, Lcom/sonymobile/album/cinema/common/widget/SortedMapAdapter;->onAttachedToRecyclerView(Landroidx/recyclerview/widget/RecyclerView;)V

    .line 100
    iget-object p1, p0, Lcom/sonymobile/album/cinema/ui/project/ClipItemAdapter;->mItemChoiceHelper:Lcom/sonymobile/album/cinema/common/widget/ItemChoiceHelper;

    if-eqz p1, :cond_0

    .line 101
    invoke-virtual {p1, p0}, Lcom/sonymobile/album/cinema/common/widget/ItemChoiceHelper;->attachToAdapter(Landroidx/recyclerview/widget/RecyclerView$Adapter;)V

    :cond_0
    return-void
.end method

.method public bridge synthetic onBindViewHolder(Landroidx/recyclerview/widget/RecyclerView$ViewHolder;I)V
    .locals 0

    .line 47
    check-cast p1, Lcom/sonymobile/album/cinema/ui/project/ClipItemAdapter$BaseItemViewHolder;

    invoke-virtual {p0, p1, p2}, Lcom/sonymobile/album/cinema/ui/project/ClipItemAdapter;->onBindViewHolder(Lcom/sonymobile/album/cinema/ui/project/ClipItemAdapter$BaseItemViewHolder;I)V

    return-void
.end method

.method public onBindViewHolder(Lcom/sonymobile/album/cinema/ui/project/ClipItemAdapter$BaseItemViewHolder;I)V
    .locals 2

    .line 143
    invoke-virtual {p1}, Lcom/sonymobile/album/cinema/ui/project/ClipItemAdapter$BaseItemViewHolder;->getItemViewType()I

    move-result v0

    if-eqz v0, :cond_1

    const/4 v1, 0x1

    if-ne v0, v1, :cond_0

    .line 148
    check-cast p1, Lcom/sonymobile/album/cinema/ui/project/ClipItemAdapter$ClipItemViewHolder;

    invoke-direct {p0, p1, p2}, Lcom/sonymobile/album/cinema/ui/project/ClipItemAdapter;->onBindViewHolder(Lcom/sonymobile/album/cinema/ui/project/ClipItemAdapter$ClipItemViewHolder;I)V

    goto :goto_0

    .line 151
    :cond_0
    new-instance p0, Ljava/lang/IllegalArgumentException;

    invoke-direct {p0}, Ljava/lang/IllegalArgumentException;-><init>()V

    throw p0

    .line 145
    :cond_1
    check-cast p1, Lcom/sonymobile/album/cinema/ui/project/ClipItemAdapter$ScreenGrabItemViewHolder;

    invoke-direct {p0, p1, p2}, Lcom/sonymobile/album/cinema/ui/project/ClipItemAdapter;->onBindViewHolder(Lcom/sonymobile/album/cinema/ui/project/ClipItemAdapter$ScreenGrabItemViewHolder;I)V

    :goto_0
    return-void
.end method

.method public bridge synthetic onCreateViewHolder(Landroid/view/ViewGroup;I)Landroidx/recyclerview/widget/RecyclerView$ViewHolder;
    .locals 0

    .line 47
    invoke-virtual {p0, p1, p2}, Lcom/sonymobile/album/cinema/ui/project/ClipItemAdapter;->onCreateViewHolder(Landroid/view/ViewGroup;I)Lcom/sonymobile/album/cinema/ui/project/ClipItemAdapter$BaseItemViewHolder;

    move-result-object p0

    return-object p0
.end method

.method public onCreateViewHolder(Landroid/view/ViewGroup;I)Lcom/sonymobile/album/cinema/ui/project/ClipItemAdapter$BaseItemViewHolder;
    .locals 1

    if-eqz p2, :cond_1

    const/4 v0, 0x1

    if-ne p2, v0, :cond_0

    .line 134
    invoke-virtual {p0}, Lcom/sonymobile/album/cinema/ui/project/ClipItemAdapter;->getContext()Landroid/content/Context;

    move-result-object p0

    invoke-static {p0, p1}, Lcom/sonymobile/album/cinema/ui/project/ClipItemAdapter$ClipItemViewHolder;->inflate(Landroid/content/Context;Landroid/view/ViewGroup;)Lcom/sonymobile/album/cinema/ui/project/ClipItemAdapter$ClipItemViewHolder;

    move-result-object p0

    return-object p0

    .line 136
    :cond_0
    new-instance p0, Ljava/lang/IllegalArgumentException;

    invoke-direct {p0}, Ljava/lang/IllegalArgumentException;-><init>()V

    throw p0

    .line 131
    :cond_1
    invoke-virtual {p0}, Lcom/sonymobile/album/cinema/ui/project/ClipItemAdapter;->getContext()Landroid/content/Context;

    move-result-object p0

    invoke-static {p0}, Landroid/view/LayoutInflater;->from(Landroid/content/Context;)Landroid/view/LayoutInflater;

    move-result-object p0

    invoke-static {p0, p1}, Lcom/sonymobile/album/cinema/ui/project/ClipItemAdapter$ScreenGrabItemViewHolder;->inflate(Landroid/view/LayoutInflater;Landroid/view/ViewGroup;)Lcom/sonymobile/album/cinema/ui/project/ClipItemAdapter$ScreenGrabItemViewHolder;

    move-result-object p0

    return-object p0
.end method

.method public onDetachedFromRecyclerView(Landroidx/recyclerview/widget/RecyclerView;)V
    .locals 0

    .line 107
    invoke-super {p0, p1}, Lcom/sonymobile/album/cinema/common/widget/SortedMapAdapter;->onDetachedFromRecyclerView(Landroidx/recyclerview/widget/RecyclerView;)V

    .line 108
    iget-object p0, p0, Lcom/sonymobile/album/cinema/ui/project/ClipItemAdapter;->mItemChoiceHelper:Lcom/sonymobile/album/cinema/common/widget/ItemChoiceHelper;

    if-eqz p0, :cond_0

    .line 109
    invoke-virtual {p0}, Lcom/sonymobile/album/cinema/common/widget/ItemChoiceHelper;->detachFromAdapter()V

    :cond_0
    return-void
.end method

.method public bridge synthetic onViewRecycled(Landroidx/recyclerview/widget/RecyclerView$ViewHolder;)V
    .locals 0

    .line 47
    check-cast p1, Lcom/sonymobile/album/cinema/ui/project/ClipItemAdapter$BaseItemViewHolder;

    invoke-virtual {p0, p1}, Lcom/sonymobile/album/cinema/ui/project/ClipItemAdapter;->onViewRecycled(Lcom/sonymobile/album/cinema/ui/project/ClipItemAdapter$BaseItemViewHolder;)V

    return-void
.end method

.method public onViewRecycled(Lcom/sonymobile/album/cinema/ui/project/ClipItemAdapter$BaseItemViewHolder;)V
    .locals 1

    .line 263
    invoke-super {p0, p1}, Lcom/sonymobile/album/cinema/common/widget/SortedMapAdapter;->onViewRecycled(Landroidx/recyclerview/widget/RecyclerView$ViewHolder;)V

    .line 265
    iget-object p0, p1, Lcom/sonymobile/album/cinema/ui/project/ClipItemAdapter$BaseItemViewHolder;->loader:Lcom/sonymobile/album/cinema/common/app/LazyLoader;

    if-eqz p0, :cond_0

    .line 266
    iget-object p0, p1, Lcom/sonymobile/album/cinema/ui/project/ClipItemAdapter$BaseItemViewHolder;->loader:Lcom/sonymobile/album/cinema/common/app/LazyLoader;

    const/4 v0, 0x0

    invoke-virtual {p0, v0}, Lcom/sonymobile/album/cinema/common/app/LazyLoader;->cancelLoading(Z)Z

    const/4 p0, 0x0

    .line 267
    iput-object p0, p1, Lcom/sonymobile/album/cinema/ui/project/ClipItemAdapter$BaseItemViewHolder;->loader:Lcom/sonymobile/album/cinema/common/app/LazyLoader;

    :cond_0
    return-void
.end method

.method public setItemChoiceHelper(Lcom/sonymobile/album/cinema/common/widget/ItemChoiceHelper;)V
    .locals 0

    .line 94
    iput-object p1, p0, Lcom/sonymobile/album/cinema/ui/project/ClipItemAdapter;->mItemChoiceHelper:Lcom/sonymobile/album/cinema/common/widget/ItemChoiceHelper;

    return-void
.end method

.method public setProjectInfo(Lcom/sonymobile/cinemapro/common/util/project/ProjectInfo;)V
    .locals 0

    .line 285
    iput-object p1, p0, Lcom/sonymobile/album/cinema/ui/project/ClipItemAdapter;->mProjectInfo:Lcom/sonymobile/cinemapro/common/util/project/ProjectInfo;

    return-void
.end method

.method public setScreenGrabItem(Lcom/sonymobile/album/cinema/ui/common/ScreenGrabItem;)V
    .locals 1

    .line 289
    const-string v0, "screen_grab"

    if-nez p1, :cond_0

    .line 290
    invoke-virtual {p0, v0}, Lcom/sonymobile/album/cinema/ui/project/ClipItemAdapter;->remove(Ljava/lang/Object;)Ljava/lang/Object;

    return-void

    .line 295
    :cond_0
    invoke-virtual {p0, v0, p1}, Lcom/sonymobile/album/cinema/ui/project/ClipItemAdapter;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 296
    invoke-virtual {p0, p1}, Lcom/sonymobile/album/cinema/ui/project/ClipItemAdapter;->indexOfValue(Ljava/lang/Object;)I

    move-result p1

    invoke-virtual {p0, p1}, Lcom/sonymobile/album/cinema/ui/project/ClipItemAdapter;->notifyItemChanged(I)V

    return-void
.end method

.method public syncTo(Ljava/util/Map;)V
    .locals 3
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/Map<",
            "+",
            "Ljava/lang/String;",
            "+",
            "Lcom/sonymobile/album/cinema/ui/common/ComparableItem;",
            ">;)V"
        }
    .end annotation

    .line 273
    const-string v0, "screen_grab"

    invoke-virtual {p0, v0}, Lcom/sonymobile/album/cinema/ui/project/ClipItemAdapter;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lcom/sonymobile/album/cinema/ui/common/ScreenGrabItem;

    if-eqz v1, :cond_0

    .line 276
    new-instance v2, Ljava/util/HashMap;

    invoke-direct {v2, p1}, Ljava/util/HashMap;-><init>(Ljava/util/Map;)V

    .line 277
    invoke-interface {v2, v0, v1}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 278
    invoke-super {p0, v2}, Lcom/sonymobile/album/cinema/common/widget/SortedMapAdapter;->syncTo(Ljava/util/Map;)V

    goto :goto_0

    .line 280
    :cond_0
    invoke-super {p0, p1}, Lcom/sonymobile/album/cinema/common/widget/SortedMapAdapter;->syncTo(Ljava/util/Map;)V

    :goto_0
    return-void
.end method
