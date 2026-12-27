.class Lcom/sonymobile/album/cinema/ui/cinemalist/CinemaItem;
.super Lcom/sonymobile/album/cinema/ui/common/ContentItem;
.source "CinemaItem.java"

# interfaces
.implements Lcom/sonymobile/album/cinema/ui/common/ComparableItem;


# direct methods
.method public constructor <init>(JLandroid/net/Uri;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;JJIIJZLcom/sonymobile/cinemapro/common/util/media/ContentRecordSettingsItem;)V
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

    move-object/from16 v19, p18

    const/4 v15, 0x0

    .line 22
    invoke-direct/range {v0 .. v19}, Lcom/sonymobile/album/cinema/ui/common/ContentItem;-><init>(JLandroid/net/Uri;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;JJIIIJZLcom/sonymobile/cinemapro/common/util/media/ContentRecordSettingsItem;)V

    return-void
.end method


# virtual methods
.method public compareTo(Lcom/sonymobile/album/cinema/ui/common/ComparableItem;)I
    .locals 4

    .line 28
    instance-of v0, p1, Lcom/sonymobile/album/cinema/ui/cinemalist/CinemaItem;

    if-eqz v0, :cond_1

    .line 29
    check-cast p1, Lcom/sonymobile/album/cinema/ui/cinemalist/CinemaItem;

    .line 30
    iget-wide v0, p1, Lcom/sonymobile/album/cinema/ui/cinemalist/CinemaItem;->dateTaken:J

    iget-wide v2, p0, Lcom/sonymobile/album/cinema/ui/cinemalist/CinemaItem;->dateTaken:J

    invoke-static {v0, v1, v2, v3}, Ljava/lang/Long;->compare(JJ)I

    move-result v0

    if-eqz v0, :cond_0

    goto :goto_0

    .line 31
    :cond_0
    iget-object p0, p0, Lcom/sonymobile/album/cinema/ui/cinemalist/CinemaItem;->displayName:Ljava/lang/String;

    iget-object p1, p1, Lcom/sonymobile/album/cinema/ui/cinemalist/CinemaItem;->displayName:Ljava/lang/String;

    invoke-virtual {p0, p1}, Ljava/lang/String;->compareTo(Ljava/lang/String;)I

    move-result v0

    :goto_0
    return v0

    :cond_1
    const/4 p0, 0x0

    return p0
.end method

.method public bridge synthetic compareTo(Ljava/lang/Object;)I
    .locals 0

    .line 16
    check-cast p1, Lcom/sonymobile/album/cinema/ui/common/ComparableItem;

    invoke-virtual {p0, p1}, Lcom/sonymobile/album/cinema/ui/cinemalist/CinemaItem;->compareTo(Lcom/sonymobile/album/cinema/ui/common/ComparableItem;)I

    move-result p0

    return p0
.end method

.method public isSameContentOf(Lcom/sonymobile/album/cinema/ui/common/ComparableItem;)Z
    .locals 3

    .line 40
    instance-of v0, p1, Lcom/sonymobile/album/cinema/ui/cinemalist/CinemaItem;

    const/4 v1, 0x0

    if-eqz v0, :cond_0

    .line 41
    check-cast p1, Lcom/sonymobile/album/cinema/ui/cinemalist/CinemaItem;

    .line 42
    iget-object v0, p0, Lcom/sonymobile/album/cinema/ui/cinemalist/CinemaItem;->displayName:Ljava/lang/String;

    iget-object v2, p1, Lcom/sonymobile/album/cinema/ui/cinemalist/CinemaItem;->displayName:Ljava/lang/String;

    invoke-static {v0, v2}, Landroid/text/TextUtils;->equals(Ljava/lang/CharSequence;Ljava/lang/CharSequence;)Z

    move-result v0

    if-eqz v0, :cond_0

    iget-boolean p0, p0, Lcom/sonymobile/album/cinema/ui/cinemalist/CinemaItem;->flagged:Z

    iget-boolean p1, p1, Lcom/sonymobile/album/cinema/ui/cinemalist/CinemaItem;->flagged:Z

    if-ne p0, p1, :cond_0

    const/4 v1, 0x1

    :cond_0
    return v1
.end method

.method public isSameItemOf(Lcom/sonymobile/album/cinema/ui/common/ComparableItem;)Z
    .locals 1

    .line 50
    instance-of v0, p1, Lcom/sonymobile/album/cinema/ui/cinemalist/CinemaItem;

    if-eqz v0, :cond_0

    .line 51
    check-cast p1, Lcom/sonymobile/album/cinema/ui/cinemalist/CinemaItem;

    .line 52
    iget-object p0, p0, Lcom/sonymobile/album/cinema/ui/cinemalist/CinemaItem;->displayName:Ljava/lang/String;

    iget-object p1, p1, Lcom/sonymobile/album/cinema/ui/cinemalist/CinemaItem;->displayName:Ljava/lang/String;

    invoke-static {p0, p1}, Landroid/text/TextUtils;->equals(Ljava/lang/CharSequence;Ljava/lang/CharSequence;)Z

    move-result p0

    return p0

    :cond_0
    const/4 p0, 0x0

    return p0
.end method

.method public isSameTypeOf(Lcom/sonymobile/album/cinema/ui/common/ComparableItem;)Z
    .locals 0

    .line 60
    instance-of p0, p1, Lcom/sonymobile/album/cinema/ui/cinemalist/CinemaItem;

    return p0
.end method
