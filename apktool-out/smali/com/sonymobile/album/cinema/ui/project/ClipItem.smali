.class Lcom/sonymobile/album/cinema/ui/project/ClipItem;
.super Lcom/sonymobile/album/cinema/ui/common/ContentItem;
.source "ClipItem.java"

# interfaces
.implements Lcom/sonymobile/album/cinema/ui/common/ComparableItem;


# instance fields
.field public captureRate:Ljava/lang/String;


# direct methods
.method public constructor <init>(JLandroid/net/Uri;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;JJIIJZLjava/lang/String;Lcom/sonymobile/cinemapro/common/util/media/ContentRecordSettingsItem;)V
    .locals 20

    move-object/from16 v0, p0

    move-wide/from16 v1, p1

    move-object/from16 v3, p3

    move-object/from16 v4, p4

    move-object/from16 v5, p5

    move-object/from16 v6, p6

    move-object/from16 v7, p7

    move-object/from16 v8, p8

    move-wide/from16 v9, p9

    move-wide/from16 v11, p11

    move/from16 v13, p13

    move/from16 v14, p14

    move-wide/from16 v16, p15

    move/from16 v18, p17

    move-object/from16 v19, p19

    const/4 v15, 0x0

    .line 28
    invoke-direct/range {v0 .. v19}, Lcom/sonymobile/album/cinema/ui/common/ContentItem;-><init>(JLandroid/net/Uri;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;JJIIIJZLcom/sonymobile/cinemapro/common/util/media/ContentRecordSettingsItem;)V

    move-object/from16 v1, p18

    .line 30
    iput-object v1, v0, Lcom/sonymobile/album/cinema/ui/project/ClipItem;->captureRate:Ljava/lang/String;

    return-void
.end method


# virtual methods
.method public compareTo(Lcom/sonymobile/album/cinema/ui/common/ComparableItem;)I
    .locals 4

    .line 35
    instance-of v0, p1, Lcom/sonymobile/album/cinema/ui/project/ClipItem;

    if-eqz v0, :cond_1

    .line 36
    check-cast p1, Lcom/sonymobile/album/cinema/ui/project/ClipItem;

    .line 37
    iget-wide v0, p1, Lcom/sonymobile/album/cinema/ui/project/ClipItem;->dateTaken:J

    iget-wide v2, p0, Lcom/sonymobile/album/cinema/ui/project/ClipItem;->dateTaken:J

    invoke-static {v0, v1, v2, v3}, Ljava/lang/Long;->compare(JJ)I

    move-result v0

    if-eqz v0, :cond_0

    goto :goto_0

    .line 38
    :cond_0
    iget-object p1, p1, Lcom/sonymobile/album/cinema/ui/project/ClipItem;->displayName:Ljava/lang/String;

    iget-object p0, p0, Lcom/sonymobile/album/cinema/ui/project/ClipItem;->displayName:Ljava/lang/String;

    invoke-virtual {p1, p0}, Ljava/lang/String;->compareTo(Ljava/lang/String;)I

    move-result v0

    :goto_0
    return v0

    :cond_1
    const/4 p0, 0x0

    return p0
.end method

.method public bridge synthetic compareTo(Ljava/lang/Object;)I
    .locals 0

    .line 19
    check-cast p1, Lcom/sonymobile/album/cinema/ui/common/ComparableItem;

    invoke-virtual {p0, p1}, Lcom/sonymobile/album/cinema/ui/project/ClipItem;->compareTo(Lcom/sonymobile/album/cinema/ui/common/ComparableItem;)I

    move-result p0

    return p0
.end method

.method public createCaptureRateLoader(Landroid/content/Context;)Lcom/sonymobile/album/cinema/ui/project/CaptureRateLoader;
    .locals 1

    .line 71
    new-instance v0, Lcom/sonymobile/album/cinema/ui/project/CaptureRateLoader;

    invoke-direct {v0, p1, p0}, Lcom/sonymobile/album/cinema/ui/project/CaptureRateLoader;-><init>(Landroid/content/Context;Lcom/sonymobile/album/cinema/ui/project/ClipItem;)V

    return-object v0
.end method

.method public getCaptureRateCacheKey()Ljava/lang/String;
    .locals 3

    .line 75
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    iget-wide v1, p0, Lcom/sonymobile/album/cinema/ui/project/ClipItem;->id:J

    invoke-virtual {v0, v1, v2}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, "_"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {p0}, Lcom/sonymobile/album/cinema/ui/project/ClipItem;->getContentKey()Ljava/lang/String;

    move-result-object p0

    invoke-virtual {v0, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method

.method public isSameContentOf(Lcom/sonymobile/album/cinema/ui/common/ComparableItem;)Z
    .locals 3

    .line 47
    instance-of v0, p1, Lcom/sonymobile/album/cinema/ui/project/ClipItem;

    const/4 v1, 0x0

    if-eqz v0, :cond_0

    .line 48
    check-cast p1, Lcom/sonymobile/album/cinema/ui/project/ClipItem;

    .line 49
    iget-object v0, p0, Lcom/sonymobile/album/cinema/ui/project/ClipItem;->displayName:Ljava/lang/String;

    iget-object v2, p1, Lcom/sonymobile/album/cinema/ui/project/ClipItem;->displayName:Ljava/lang/String;

    invoke-static {v0, v2}, Landroid/text/TextUtils;->equals(Ljava/lang/CharSequence;Ljava/lang/CharSequence;)Z

    move-result v0

    if-eqz v0, :cond_0

    iget-boolean p0, p0, Lcom/sonymobile/album/cinema/ui/project/ClipItem;->flagged:Z

    iget-boolean p1, p1, Lcom/sonymobile/album/cinema/ui/project/ClipItem;->flagged:Z

    if-ne p0, p1, :cond_0

    const/4 v1, 0x1

    :cond_0
    return v1
.end method

.method public isSameItemOf(Lcom/sonymobile/album/cinema/ui/common/ComparableItem;)Z
    .locals 1

    .line 57
    instance-of v0, p1, Lcom/sonymobile/album/cinema/ui/project/ClipItem;

    if-eqz v0, :cond_0

    .line 58
    check-cast p1, Lcom/sonymobile/album/cinema/ui/project/ClipItem;

    .line 59
    iget-object p0, p0, Lcom/sonymobile/album/cinema/ui/project/ClipItem;->displayName:Ljava/lang/String;

    iget-object p1, p1, Lcom/sonymobile/album/cinema/ui/project/ClipItem;->displayName:Ljava/lang/String;

    invoke-static {p0, p1}, Landroid/text/TextUtils;->equals(Ljava/lang/CharSequence;Ljava/lang/CharSequence;)Z

    move-result p0

    return p0

    :cond_0
    const/4 p0, 0x0

    return p0
.end method

.method public isSameTypeOf(Lcom/sonymobile/album/cinema/ui/common/ComparableItem;)Z
    .locals 0

    .line 67
    instance-of p0, p1, Lcom/sonymobile/album/cinema/ui/project/ClipItem;

    return p0
.end method

.method public loadCaptureRate(Lcom/sonymobile/album/cinema/common/app/LazyLoaderManager;Lcom/sonymobile/album/cinema/common/app/LazyLoader;Lcom/sonymobile/album/cinema/common/app/LazyLoaderManager$LazyLoaderCallbacks;Ljava/lang/String;)V
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lcom/sonymobile/album/cinema/common/app/LazyLoaderManager;",
            "Lcom/sonymobile/album/cinema/common/app/LazyLoader<",
            "Lcom/sonymobile/album/cinema/ui/project/ClipItem;",
            ">;",
            "Lcom/sonymobile/album/cinema/common/app/LazyLoaderManager$LazyLoaderCallbacks<",
            "Lcom/sonymobile/album/cinema/ui/project/ClipItem;",
            ">;",
            "Ljava/lang/String;",
            ")V"
        }
    .end annotation

    .line 80
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v0, p4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p4

    invoke-virtual {p0}, Lcom/sonymobile/album/cinema/ui/project/ClipItem;->getCaptureRateCacheKey()Ljava/lang/String;

    move-result-object p0

    invoke-virtual {p4, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    invoke-virtual {p1, p0, p2, p3}, Lcom/sonymobile/album/cinema/common/app/LazyLoaderManager;->submit(Ljava/lang/String;Lcom/sonymobile/album/cinema/common/app/LazyLoader;Lcom/sonymobile/album/cinema/common/app/LazyLoaderManager$LazyLoaderCallbacks;)V

    return-void
.end method
