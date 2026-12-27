.class public Lcom/sonyericsson/album/video/player/PlayerDetailsManager;
.super Ljava/lang/Object;
.source "PlayerDetailsManager.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/sonyericsson/album/video/player/PlayerDetailsManager$Key;
    }
.end annotation


# static fields
.field private static final NOT_SET:I = -0x1


# instance fields
.field private mContext:Landroid/content/Context;

.field private final mDateFormatter:Lcom/sonyericsson/album/common/util/DateFormatter;

.field private final mDetails:Ljava/util/Map;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/Map<",
            "Ljava/lang/Integer;",
            "Lcom/sonyericsson/album/video/player/PlayerDetailsItem;",
            ">;"
        }
    .end annotation
.end field


# direct methods
.method public constructor <init>(Landroid/content/Context;)V
    .locals 1

    .line 100
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 47
    new-instance v0, Ljava/util/TreeMap;

    invoke-direct {v0}, Ljava/util/TreeMap;-><init>()V

    iput-object v0, p0, Lcom/sonyericsson/album/video/player/PlayerDetailsManager;->mDetails:Ljava/util/Map;

    .line 101
    new-instance v0, Lcom/sonyericsson/album/common/util/DateFormatter;

    invoke-direct {v0, p1}, Lcom/sonyericsson/album/common/util/DateFormatter;-><init>(Landroid/content/Context;)V

    iput-object v0, p0, Lcom/sonyericsson/album/video/player/PlayerDetailsManager;->mDateFormatter:Lcom/sonyericsson/album/common/util/DateFormatter;

    .line 102
    iput-object p1, p0, Lcom/sonyericsson/album/video/player/PlayerDetailsManager;->mContext:Landroid/content/Context;

    return-void
.end method

.method private static getDuration(J)Ljava/lang/String;
    .locals 7

    .line 292
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-wide/16 v1, 0x3e8

    .line 293
    div-long v1, p0, v1

    const-wide/16 v3, 0x3c

    rem-long/2addr v1, v3

    const-wide/32 v5, 0xea60

    .line 294
    div-long v5, p0, v5

    rem-long/2addr v5, v3

    const-wide/32 v3, 0x36ee80

    .line 295
    div-long/2addr p0, v3

    const-wide/16 v3, 0x18

    rem-long/2addr p0, v3

    const-wide/16 v3, 0x0

    cmp-long v3, p0, v3

    .line 297
    const-string v4, ":"

    if-lez v3, :cond_0

    .line 299
    invoke-virtual {v0, p0, p1}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    .line 300
    invoke-virtual {v0, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 302
    :cond_0
    sget-object p0, Ljava/util/Locale;->US:Ljava/util/Locale;

    invoke-static {v5, v6}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object p1

    filled-new-array {p1}, [Ljava/lang/Object;

    move-result-object p1

    const-string v3, "%02d"

    invoke-static {p0, v3, p1}, Ljava/lang/String;->format(Ljava/util/Locale;Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object p0

    invoke-virtual {v0, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 303
    invoke-virtual {v0, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 304
    sget-object p0, Ljava/util/Locale;->US:Ljava/util/Locale;

    invoke-static {v1, v2}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object p1

    filled-new-array {p1}, [Ljava/lang/Object;

    move-result-object p1

    invoke-static {p0, v3, p1}, Ljava/lang/String;->format(Ljava/util/Locale;Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object p0

    invoke-virtual {v0, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 305
    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method


# virtual methods
.method public destroy()V
    .locals 1

    const/4 v0, 0x0

    .line 109
    iput-object v0, p0, Lcom/sonyericsson/album/video/player/PlayerDetailsManager;->mContext:Landroid/content/Context;

    .line 110
    iget-object p0, p0, Lcom/sonyericsson/album/video/player/PlayerDetailsManager;->mDetails:Ljava/util/Map;

    invoke-interface {p0}, Ljava/util/Map;->clear()V

    return-void
.end method

.method public getDetails()Ljava/util/List;
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Ljava/util/List<",
            "Lcom/sonyericsson/album/video/player/PlayerDetailsItem;",
            ">;"
        }
    .end annotation

    .line 119
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    .line 120
    iget-object p0, p0, Lcom/sonyericsson/album/video/player/PlayerDetailsManager;->mDetails:Ljava/util/Map;

    invoke-interface {p0}, Ljava/util/Map;->values()Ljava/util/Collection;

    move-result-object p0

    .line 121
    invoke-interface {v0, p0}, Ljava/util/List;->addAll(Ljava/util/Collection;)Z

    return-object v0
.end method

.method public setMetadata(Lcom/sonyericsson/album/video/metadata/common/VideoMetadata;)V
    .locals 11

    .line 134
    iget-object v0, p0, Lcom/sonyericsson/album/video/player/PlayerDetailsManager;->mDetails:Ljava/util/Map;

    invoke-interface {v0}, Ljava/util/Map;->clear()V

    if-nez p1, :cond_0

    return-void

    .line 140
    :cond_0
    iget-object v0, p0, Lcom/sonyericsson/album/video/player/PlayerDetailsManager;->mContext:Landroid/content/Context;

    invoke-virtual {v0}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object v0

    if-nez v0, :cond_1

    return-void

    .line 146
    :cond_1
    invoke-virtual {p1}, Lcom/sonyericsson/album/video/metadata/common/VideoMetadata;->getContentUri()Landroid/net/Uri;

    move-result-object v1

    const-wide/16 v2, 0x0

    if-eqz v1, :cond_2

    .line 148
    iget-object v4, p0, Lcom/sonyericsson/album/video/player/PlayerDetailsManager;->mDetails:Ljava/util/Map;

    const/4 v5, 0x4

    invoke-static {v5}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v5

    new-instance v6, Lcom/sonyericsson/album/video/player/PlayerDetailsItem;

    sget v7, Lcom/sonyericsson/album/video/R$string;->cine_common_dialog_detail_file_path_txt:I

    .line 149
    invoke-virtual {v0, v7}, Landroid/content/res/Resources;->getString(I)Ljava/lang/String;

    move-result-object v7

    iget-object v8, p0, Lcom/sonyericsson/album/video/player/PlayerDetailsManager;->mContext:Landroid/content/Context;

    .line 151
    invoke-static {v8, v1}, Lcom/sonymobile/cinemapro/common/util/media/ContentRecordSettingsItemUtils;->generateFilePathDetailDialogValue(Landroid/content/Context;Landroid/net/Uri;)Ljava/lang/String;

    move-result-object v8

    invoke-direct {v6, v7, v8}, Lcom/sonyericsson/album/video/player/PlayerDetailsItem;-><init>(Ljava/lang/String;Ljava/lang/String;)V

    .line 148
    invoke-interface {v4, v5, v6}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 153
    iget-object v4, p0, Lcom/sonyericsson/album/video/player/PlayerDetailsManager;->mDetails:Ljava/util/Map;

    const/4 v5, 0x3

    invoke-static {v5}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v5

    new-instance v6, Lcom/sonyericsson/album/video/player/PlayerDetailsItem;

    sget v7, Lcom/sonyericsson/album/video/R$string;->cine_common_dialog_detail_saved_to_txt:I

    .line 154
    invoke-virtual {v0, v7}, Landroid/content/res/Resources;->getString(I)Ljava/lang/String;

    move-result-object v7

    iget-object v8, p0, Lcom/sonyericsson/album/video/player/PlayerDetailsManager;->mContext:Landroid/content/Context;

    .line 157
    invoke-virtual {p1}, Lcom/sonyericsson/album/video/metadata/common/VideoMetadata;->getVolumeName()Ljava/lang/String;

    move-result-object v9

    .line 156
    invoke-static {v8, v9}, Lcom/sonymobile/cinemapro/common/util/media/ContentRecordSettingsItemUtils;->generateSavedToDetailDialogValue(Landroid/content/Context;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v8

    invoke-direct {v6, v7, v8}, Lcom/sonyericsson/album/video/player/PlayerDetailsItem;-><init>(Ljava/lang/String;Ljava/lang/String;)V

    .line 153
    invoke-interface {v4, v5, v6}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 159
    iget-object v4, p0, Lcom/sonyericsson/album/video/player/PlayerDetailsManager;->mContext:Landroid/content/Context;

    invoke-static {v4, v1}, Lcom/sonymobile/cinemapro/common/util/media/MediaUtils;->getSizeMediaItem(Landroid/content/Context;Landroid/net/Uri;)J

    move-result-wide v4

    cmp-long v1, v4, v2

    if-lez v1, :cond_2

    .line 161
    iget-object v1, p0, Lcom/sonyericsson/album/video/player/PlayerDetailsManager;->mDetails:Ljava/util/Map;

    const/4 v6, 0x2

    invoke-static {v6}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v6

    new-instance v7, Lcom/sonyericsson/album/video/player/PlayerDetailsItem;

    sget v8, Lcom/sonyericsson/album/video/R$string;->cine_common_dialog_detail_size_txt:I

    .line 162
    invoke-virtual {v0, v8}, Landroid/content/res/Resources;->getString(I)Ljava/lang/String;

    move-result-object v8

    iget-object v9, p0, Lcom/sonyericsson/album/video/player/PlayerDetailsManager;->mContext:Landroid/content/Context;

    .line 163
    invoke-static {v9, v4, v5}, Landroid/text/format/Formatter;->formatFileSize(Landroid/content/Context;J)Ljava/lang/String;

    move-result-object v4

    invoke-direct {v7, v8, v4}, Lcom/sonyericsson/album/video/player/PlayerDetailsItem;-><init>(Ljava/lang/String;Ljava/lang/String;)V

    .line 161
    invoke-interface {v1, v6, v7}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 167
    :cond_2
    invoke-virtual {p1}, Lcom/sonyericsson/album/video/metadata/common/VideoMetadata;->getDuration()I

    move-result v1

    int-to-long v4, v1

    cmp-long v1, v4, v2

    if-eqz v1, :cond_3

    .line 169
    invoke-static {v4, v5}, Lcom/sonyericsson/album/video/player/PlayerDetailsManager;->getDuration(J)Ljava/lang/String;

    move-result-object v1

    .line 170
    iget-object v2, p0, Lcom/sonyericsson/album/video/player/PlayerDetailsManager;->mDetails:Ljava/util/Map;

    const/4 v3, 0x5

    invoke-static {v3}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v3

    new-instance v4, Lcom/sonyericsson/album/video/player/PlayerDetailsItem;

    sget v5, Lcom/sonyericsson/album/video/R$string;->cine_common_dialog_detail_duration_txt:I

    .line 171
    invoke-virtual {v0, v5}, Landroid/content/res/Resources;->getString(I)Ljava/lang/String;

    move-result-object v5

    invoke-direct {v4, v5, v1}, Lcom/sonyericsson/album/video/player/PlayerDetailsItem;-><init>(Ljava/lang/String;Ljava/lang/String;)V

    .line 170
    invoke-interface {v2, v3, v4}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 175
    :cond_3
    invoke-virtual {p1}, Lcom/sonyericsson/album/video/metadata/common/VideoMetadata;->getDateTaken()J

    move-result-wide v1

    .line 176
    new-instance v3, Lcom/sonyericsson/album/video/player/PlayerDetailsItem;

    sget v4, Lcom/sonyericsson/album/video/R$string;->cine_common_dialog_detail_date_txt:I

    .line 177
    invoke-virtual {v0, v4}, Landroid/content/res/Resources;->getString(I)Ljava/lang/String;

    move-result-object v4

    new-instance v5, Ljava/lang/StringBuilder;

    invoke-direct {v5}, Ljava/lang/StringBuilder;-><init>()V

    iget-object v6, p0, Lcom/sonyericsson/album/video/player/PlayerDetailsManager;->mContext:Landroid/content/Context;

    .line 178
    invoke-static {v6}, Landroid/text/format/DateFormat;->getLongDateFormat(Landroid/content/Context;)Ljava/text/DateFormat;

    move-result-object v6

    invoke-static {v1, v2}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object v7

    invoke-virtual {v6, v7}, Ljava/text/DateFormat;->format(Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v6

    invoke-virtual {v5, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v5

    const-string v6, " "

    invoke-virtual {v5, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v5

    iget-object v6, p0, Lcom/sonyericsson/album/video/player/PlayerDetailsManager;->mContext:Landroid/content/Context;

    .line 179
    invoke-static {v6}, Landroid/text/format/DateFormat;->getTimeFormat(Landroid/content/Context;)Ljava/text/DateFormat;

    move-result-object v6

    invoke-static {v1, v2}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object v1

    invoke-virtual {v6, v1}, Ljava/text/DateFormat;->format(Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v5, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-direct {v3, v4, v1}, Lcom/sonyericsson/album/video/player/PlayerDetailsItem;-><init>(Ljava/lang/String;Ljava/lang/String;)V

    .line 180
    iget-object v1, p0, Lcom/sonyericsson/album/video/player/PlayerDetailsManager;->mDetails:Ljava/util/Map;

    const/4 v2, 0x1

    invoke-static {v2}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v2

    invoke-interface {v1, v2, v3}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 183
    invoke-virtual {p1}, Lcom/sonyericsson/album/video/metadata/common/VideoMetadata;->getContentRecordSettingsItem()Lcom/sonymobile/cinemapro/common/util/media/ContentRecordSettingsItem;

    move-result-object p1

    if-nez p1, :cond_4

    return-void

    .line 189
    :cond_4
    invoke-virtual {p1}, Lcom/sonymobile/cinemapro/common/util/media/ContentRecordSettingsItem;->getResolution()Ljava/lang/String;

    move-result-object v1

    if-eqz v1, :cond_5

    .line 191
    new-instance v2, Lcom/sonyericsson/album/video/player/PlayerDetailsItem;

    sget v3, Lcom/sonyericsson/album/video/R$string;->cine_common_dialog_detail_resolution_txt:I

    .line 192
    invoke-virtual {v0, v3}, Landroid/content/res/Resources;->getString(I)Ljava/lang/String;

    move-result-object v3

    .line 193
    invoke-static {v1}, Lcom/sonymobile/cinemapro/common/util/media/parameter/Resolution;->getStringResId(Ljava/lang/String;)I

    move-result v1

    invoke-virtual {v0, v1}, Landroid/content/res/Resources;->getString(I)Ljava/lang/String;

    move-result-object v1

    invoke-direct {v2, v3, v1}, Lcom/sonyericsson/album/video/player/PlayerDetailsItem;-><init>(Ljava/lang/String;Ljava/lang/String;)V

    .line 194
    iget-object v1, p0, Lcom/sonyericsson/album/video/player/PlayerDetailsManager;->mDetails:Ljava/util/Map;

    const/4 v3, 0x6

    invoke-static {v3}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v3

    invoke-interface {v1, v3, v2}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 197
    :cond_5
    invoke-virtual {p1}, Lcom/sonymobile/cinemapro/common/util/media/ContentRecordSettingsItem;->getProjectFps()Ljava/lang/String;

    move-result-object v1

    if-eqz v1, :cond_6

    .line 199
    new-instance v2, Lcom/sonyericsson/album/video/player/PlayerDetailsItem;

    sget v3, Lcom/sonyericsson/album/video/R$string;->cine_common_dialog_detail_project_fps_txt:I

    .line 200
    invoke-virtual {v0, v3}, Landroid/content/res/Resources;->getString(I)Ljava/lang/String;

    move-result-object v3

    .line 201
    invoke-static {v1}, Lcom/sonymobile/cinemapro/common/util/media/parameter/ProjectFps;->getStringResId(Ljava/lang/String;)I

    move-result v4

    invoke-virtual {v0, v4}, Landroid/content/res/Resources;->getString(I)Ljava/lang/String;

    move-result-object v4

    invoke-direct {v2, v3, v4}, Lcom/sonyericsson/album/video/player/PlayerDetailsItem;-><init>(Ljava/lang/String;Ljava/lang/String;)V

    .line 202
    iget-object v3, p0, Lcom/sonyericsson/album/video/player/PlayerDetailsManager;->mDetails:Ljava/util/Map;

    const/4 v4, 0x7

    invoke-static {v4}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v4

    invoke-interface {v3, v4, v2}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 205
    :cond_6
    invoke-virtual {p1}, Lcom/sonymobile/cinemapro/common/util/media/ContentRecordSettingsItem;->getFps()Ljava/lang/String;

    move-result-object v2

    if-eqz v2, :cond_7

    .line 207
    new-instance v3, Lcom/sonyericsson/album/video/player/PlayerDetailsItem;

    sget v4, Lcom/sonyericsson/album/video/R$string;->cine_common_dialog_detail_fps_txt:I

    .line 208
    invoke-virtual {v0, v4}, Landroid/content/res/Resources;->getString(I)Ljava/lang/String;

    move-result-object v4

    iget-object v5, p0, Lcom/sonyericsson/album/video/player/PlayerDetailsManager;->mContext:Landroid/content/Context;

    .line 210
    invoke-static {v5, v2, v1}, Lcom/sonymobile/cinemapro/common/util/media/ContentRecordSettingsItemUtils;->generateFpsDetailDialogValue(Landroid/content/Context;Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    invoke-direct {v3, v4, v1}, Lcom/sonyericsson/album/video/player/PlayerDetailsItem;-><init>(Ljava/lang/String;Ljava/lang/String;)V

    .line 211
    iget-object v1, p0, Lcom/sonyericsson/album/video/player/PlayerDetailsManager;->mDetails:Ljava/util/Map;

    const/16 v4, 0x8

    invoke-static {v4}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v4

    invoke-interface {v1, v4, v3}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 214
    :cond_7
    invoke-virtual {p1}, Lcom/sonymobile/cinemapro/common/util/media/ContentRecordSettingsItem;->getLook()Ljava/lang/String;

    move-result-object v1

    if-eqz v1, :cond_8

    .line 216
    new-instance v3, Lcom/sonyericsson/album/video/player/PlayerDetailsItem;

    sget v4, Lcom/sonyericsson/album/video/R$string;->cine_common_dialog_detail_look_txt:I

    .line 217
    invoke-virtual {v0, v4}, Landroid/content/res/Resources;->getString(I)Ljava/lang/String;

    move-result-object v4

    .line 218
    invoke-static {v1}, Lcom/sonymobile/cinemapro/common/util/media/parameter/Look;->getStringResId(Ljava/lang/String;)I

    move-result v1

    invoke-virtual {v0, v1}, Landroid/content/res/Resources;->getString(I)Ljava/lang/String;

    move-result-object v1

    invoke-direct {v3, v4, v1}, Lcom/sonyericsson/album/video/player/PlayerDetailsItem;-><init>(Ljava/lang/String;Ljava/lang/String;)V

    .line 219
    iget-object v1, p0, Lcom/sonyericsson/album/video/player/PlayerDetailsManager;->mDetails:Ljava/util/Map;

    const/16 v4, 0x9

    invoke-static {v4}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v4

    invoke-interface {v1, v4, v3}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 222
    :cond_8
    invoke-virtual {p1}, Lcom/sonymobile/cinemapro/common/util/media/ContentRecordSettingsItem;->getLens()Ljava/lang/String;

    move-result-object v1

    if-eqz v1, :cond_9

    .line 224
    new-instance v3, Lcom/sonyericsson/album/video/player/PlayerDetailsItem;

    sget v4, Lcom/sonyericsson/album/video/R$string;->cine_common_dialog_detail_lens_txt:I

    .line 225
    invoke-virtual {v0, v4}, Landroid/content/res/Resources;->getString(I)Ljava/lang/String;

    move-result-object v4

    invoke-direct {v3, v4, v1}, Lcom/sonyericsson/album/video/player/PlayerDetailsItem;-><init>(Ljava/lang/String;Ljava/lang/String;)V

    .line 226
    iget-object v1, p0, Lcom/sonyericsson/album/video/player/PlayerDetailsManager;->mDetails:Ljava/util/Map;

    const/16 v4, 0xa

    invoke-static {v4}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v4

    invoke-interface {v1, v4, v3}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 229
    :cond_9
    invoke-virtual {p1}, Lcom/sonymobile/cinemapro/common/util/media/ContentRecordSettingsItem;->getStabilizer()Ljava/lang/String;

    move-result-object v1

    if-eqz v1, :cond_a

    .line 231
    new-instance v3, Lcom/sonyericsson/album/video/player/PlayerDetailsItem;

    sget v4, Lcom/sonyericsson/album/video/R$string;->cine_common_dialog_detail_stabilizer_txt:I

    .line 232
    invoke-virtual {v0, v4}, Landroid/content/res/Resources;->getString(I)Ljava/lang/String;

    move-result-object v4

    .line 233
    invoke-static {v1}, Lcom/sonymobile/cinemapro/common/util/media/parameter/Stabilizer;->getStringResId(Ljava/lang/String;)I

    move-result v1

    invoke-virtual {v0, v1}, Landroid/content/res/Resources;->getString(I)Ljava/lang/String;

    move-result-object v1

    invoke-direct {v3, v4, v1}, Lcom/sonyericsson/album/video/player/PlayerDetailsItem;-><init>(Ljava/lang/String;Ljava/lang/String;)V

    .line 234
    iget-object v1, p0, Lcom/sonyericsson/album/video/player/PlayerDetailsManager;->mDetails:Ljava/util/Map;

    const/16 v4, 0xb

    invoke-static {v4}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v4

    invoke-interface {v1, v4, v3}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 237
    :cond_a
    invoke-virtual {p1}, Lcom/sonymobile/cinemapro/common/util/media/ContentRecordSettingsItem;->getWhiteBalance()Ljava/lang/String;

    move-result-object v1

    if-eqz v1, :cond_b

    .line 239
    new-instance v3, Lcom/sonyericsson/album/video/player/PlayerDetailsItem;

    sget v4, Lcom/sonyericsson/album/video/R$string;->cine_common_dialog_detail_white_balance_txt:I

    .line 240
    invoke-virtual {v0, v4}, Landroid/content/res/Resources;->getString(I)Ljava/lang/String;

    move-result-object v4

    iget-object v5, p0, Lcom/sonyericsson/album/video/player/PlayerDetailsManager;->mContext:Landroid/content/Context;

    .line 243
    invoke-virtual {p1}, Lcom/sonymobile/cinemapro/common/util/media/ContentRecordSettingsItem;->getTemperature()Ljava/lang/String;

    move-result-object v6

    .line 244
    invoke-virtual {p1}, Lcom/sonymobile/cinemapro/common/util/media/ContentRecordSettingsItem;->getAb()F

    move-result v7

    .line 245
    invoke-virtual {p1}, Lcom/sonymobile/cinemapro/common/util/media/ContentRecordSettingsItem;->getGm()F

    move-result v8

    .line 242
    invoke-static {v5, v1, v6, v7, v8}, Lcom/sonymobile/cinemapro/common/util/media/ContentRecordSettingsItemUtils;->generateWhiteBalanceDetailDialogValue(Landroid/content/Context;Ljava/lang/String;Ljava/lang/String;FF)Ljava/lang/String;

    move-result-object v5

    sget v6, Lcom/sonyericsson/album/video/R$string;->cine_common_dialog_detail_white_balance_description_txt:I

    .line 246
    invoke-virtual {v0, v6}, Landroid/content/res/Resources;->getString(I)Ljava/lang/String;

    move-result-object v6

    iget-object v7, p0, Lcom/sonyericsson/album/video/player/PlayerDetailsManager;->mContext:Landroid/content/Context;

    .line 250
    invoke-virtual {p1}, Lcom/sonymobile/cinemapro/common/util/media/ContentRecordSettingsItem;->getTemperature()Ljava/lang/String;

    move-result-object v8

    .line 251
    invoke-virtual {p1}, Lcom/sonymobile/cinemapro/common/util/media/ContentRecordSettingsItem;->getAb()F

    move-result v9

    .line 252
    invoke-virtual {p1}, Lcom/sonymobile/cinemapro/common/util/media/ContentRecordSettingsItem;->getGm()F

    move-result v10

    .line 249
    invoke-static {v7, v1, v8, v9, v10}, Lcom/sonymobile/cinemapro/common/util/media/ContentRecordSettingsItemUtils;->generateWhiteBalanceDetailDialogDescription(Landroid/content/Context;Ljava/lang/String;Ljava/lang/String;FF)Ljava/lang/String;

    move-result-object v1

    invoke-direct {v3, v4, v5, v6, v1}, Lcom/sonyericsson/album/video/player/PlayerDetailsItem;-><init>(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V

    .line 253
    iget-object v1, p0, Lcom/sonyericsson/album/video/player/PlayerDetailsManager;->mDetails:Ljava/util/Map;

    const/16 v4, 0xc

    invoke-static {v4}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v4

    invoke-interface {v1, v4, v3}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 256
    :cond_b
    invoke-virtual {p1}, Lcom/sonymobile/cinemapro/common/util/media/ContentRecordSettingsItem;->getIso()I

    move-result v1

    if-eqz v1, :cond_c

    .line 258
    new-instance v3, Lcom/sonyericsson/album/video/player/PlayerDetailsItem;

    sget v4, Lcom/sonyericsson/album/video/R$string;->cine_common_dialog_detail_iso_txt:I

    .line 259
    invoke-virtual {v0, v4}, Landroid/content/res/Resources;->getString(I)Ljava/lang/String;

    move-result-object v4

    .line 260
    invoke-static {v1}, Ljava/lang/String;->valueOf(I)Ljava/lang/String;

    move-result-object v1

    invoke-direct {v3, v4, v1}, Lcom/sonyericsson/album/video/player/PlayerDetailsItem;-><init>(Ljava/lang/String;Ljava/lang/String;)V

    .line 261
    iget-object v1, p0, Lcom/sonyericsson/album/video/player/PlayerDetailsManager;->mDetails:Ljava/util/Map;

    const/16 v4, 0xd

    invoke-static {v4}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v4

    invoke-interface {v1, v4, v3}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 264
    :cond_c
    invoke-virtual {p1}, Lcom/sonymobile/cinemapro/common/util/media/ContentRecordSettingsItem;->getShutterAngle()F

    move-result v1

    const/4 v3, 0x0

    cmpl-float v3, v1, v3

    if-eqz v3, :cond_d

    .line 266
    new-instance v3, Lcom/sonyericsson/album/video/player/PlayerDetailsItem;

    sget v4, Lcom/sonyericsson/album/video/R$string;->cine_common_dialog_detail_shutter_angle_txt:I

    .line 267
    invoke-virtual {v0, v4}, Landroid/content/res/Resources;->getString(I)Ljava/lang/String;

    move-result-object v4

    .line 270
    invoke-static {v2}, Lcom/sonymobile/cinemapro/common/util/media/parameter/Fps;->isDropFrame(Ljava/lang/String;)Z

    move-result v5

    invoke-static {v2}, Lcom/sonymobile/cinemapro/common/util/media/parameter/Fps;->getIntValue(Ljava/lang/String;)I

    move-result v2

    .line 269
    invoke-static {v1, v5, v2}, Lcom/sonymobile/cinemapro/common/util/media/ContentRecordSettingsItemUtils;->generateShutterAngleDetailDialogValue(FZI)Ljava/lang/String;

    move-result-object v1

    invoke-direct {v3, v4, v1}, Lcom/sonyericsson/album/video/player/PlayerDetailsItem;-><init>(Ljava/lang/String;Ljava/lang/String;)V

    .line 271
    iget-object v1, p0, Lcom/sonyericsson/album/video/player/PlayerDetailsManager;->mDetails:Ljava/util/Map;

    const/16 v2, 0xe

    invoke-static {v2}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v2

    invoke-interface {v1, v2, v3}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 274
    :cond_d
    invoke-virtual {p1}, Lcom/sonymobile/cinemapro/common/util/media/ContentRecordSettingsItem;->getFocus()Ljava/lang/String;

    move-result-object v1

    if-eqz v1, :cond_e

    .line 276
    new-instance v2, Lcom/sonyericsson/album/video/player/PlayerDetailsItem;

    sget v3, Lcom/sonyericsson/album/video/R$string;->cine_common_dialog_detail_focus_txt:I

    .line 277
    invoke-virtual {v0, v3}, Landroid/content/res/Resources;->getString(I)Ljava/lang/String;

    move-result-object v3

    .line 278
    invoke-static {v1}, Lcom/sonymobile/cinemapro/common/util/media/parameter/Focus;->getStringResId(Ljava/lang/String;)I

    move-result v1

    invoke-virtual {v0, v1}, Landroid/content/res/Resources;->getString(I)Ljava/lang/String;

    move-result-object v1

    invoke-direct {v2, v3, v1}, Lcom/sonyericsson/album/video/player/PlayerDetailsItem;-><init>(Ljava/lang/String;Ljava/lang/String;)V

    .line 279
    iget-object v1, p0, Lcom/sonyericsson/album/video/player/PlayerDetailsManager;->mDetails:Ljava/util/Map;

    const/16 v3, 0xf

    invoke-static {v3}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v3

    invoke-interface {v1, v3, v2}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 282
    :cond_e
    invoke-virtual {p1}, Lcom/sonymobile/cinemapro/common/util/media/ContentRecordSettingsItem;->getAudioLevel()Ljava/lang/String;

    move-result-object p1

    if-eqz p1, :cond_f

    .line 284
    new-instance v1, Lcom/sonyericsson/album/video/player/PlayerDetailsItem;

    sget v2, Lcom/sonyericsson/album/video/R$string;->cine_common_dialog_detail_audio_level_txt:I

    .line 285
    invoke-virtual {v0, v2}, Landroid/content/res/Resources;->getString(I)Ljava/lang/String;

    move-result-object v2

    .line 286
    invoke-static {p1}, Lcom/sonymobile/cinemapro/common/util/media/parameter/AudioLevel;->getStringResId(Ljava/lang/String;)I

    move-result p1

    invoke-virtual {v0, p1}, Landroid/content/res/Resources;->getString(I)Ljava/lang/String;

    move-result-object p1

    invoke-direct {v1, v2, p1}, Lcom/sonyericsson/album/video/player/PlayerDetailsItem;-><init>(Ljava/lang/String;Ljava/lang/String;)V

    .line 287
    iget-object p0, p0, Lcom/sonyericsson/album/video/player/PlayerDetailsManager;->mDetails:Ljava/util/Map;

    const/16 p1, 0x10

    invoke-static {p1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object p1

    invoke-interface {p0, p1, v1}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    :cond_f
    return-void
.end method
