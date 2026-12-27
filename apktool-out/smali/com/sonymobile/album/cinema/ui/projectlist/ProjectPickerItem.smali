.class Lcom/sonymobile/album/cinema/ui/projectlist/ProjectPickerItem;
.super Lcom/sonymobile/album/cinema/ui/projectlist/ProjectBaseItem;
.source "ProjectPickerItem.java"


# instance fields
.field public final isNewProjectPickerItem:Z


# direct methods
.method public constructor <init>(JLjava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;JIIZ)V
    .locals 11

    move-object v0, p0

    move-wide v1, p1

    move-object/from16 v3, p6

    move-wide/from16 v4, p7

    move-object/from16 v6, p5

    move-object v7, p3

    move-object v8, p4

    move/from16 v9, p9

    move/from16 v10, p10

    .line 16
    invoke-direct/range {v0 .. v10}, Lcom/sonymobile/album/cinema/ui/projectlist/ProjectBaseItem;-><init>(JLjava/lang/String;JLjava/lang/String;Ljava/lang/String;Ljava/lang/String;II)V

    move/from16 v1, p11

    .line 18
    iput-boolean v1, v0, Lcom/sonymobile/album/cinema/ui/projectlist/ProjectPickerItem;->isNewProjectPickerItem:Z

    return-void
.end method
