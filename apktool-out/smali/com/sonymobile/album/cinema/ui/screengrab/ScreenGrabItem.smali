.class Lcom/sonymobile/album/cinema/ui/screengrab/ScreenGrabItem;
.super Lcom/sonymobile/album/cinema/ui/common/ContentItem;
.source "ScreenGrabItem.java"


# instance fields
.field public final dateAdded:J

.field public final size:I


# direct methods
.method public constructor <init>(JLandroid/net/Uri;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;JJJIIIIZLcom/sonymobile/cinemapro/common/util/media/ContentRecordSettingsItem;)V
    .locals 20

    move-object/from16 v15, p0

    move-object/from16 v0, p0

    move-wide/from16 v1, p1

    move-object/from16 v3, p3

    move-object/from16 v4, p4

    move-object/from16 v5, p5

    move-object/from16 v6, p6

    move-object/from16 v7, p7

    move-object/from16 v8, p8

    move-wide/from16 v9, p9

    move-wide/from16 v11, p13

    move/from16 v13, p15

    move/from16 v14, p16

    move/from16 v15, p18

    move/from16 v18, p19

    move-object/from16 v19, p20

    const-wide/16 v16, 0x0

    .line 23
    invoke-direct/range {v0 .. v19}, Lcom/sonymobile/album/cinema/ui/common/ContentItem;-><init>(JLandroid/net/Uri;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;JJIIIJZLcom/sonymobile/cinemapro/common/util/media/ContentRecordSettingsItem;)V

    move-wide/from16 v1, p11

    .line 25
    iput-wide v1, v0, Lcom/sonymobile/album/cinema/ui/screengrab/ScreenGrabItem;->dateAdded:J

    move/from16 v1, p17

    .line 26
    iput v1, v0, Lcom/sonymobile/album/cinema/ui/screengrab/ScreenGrabItem;->size:I

    return-void
.end method
