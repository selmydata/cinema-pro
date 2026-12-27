.class Lcom/sonymobile/album/cinema/ui/projectlist/ProjectListItem;
.super Lcom/sonymobile/album/cinema/ui/projectlist/ProjectBaseItem;
.source "ProjectListItem.java"


# instance fields
.field public final latestDataOrientation:I


# direct methods
.method public constructor <init>(JLjava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;IJII)V
    .locals 11

    move-object v0, p0

    move-wide v1, p1

    move-object/from16 v3, p6

    move-wide/from16 v4, p8

    move-object/from16 v6, p5

    move-object v7, p3

    move-object v8, p4

    move/from16 v9, p10

    move/from16 v10, p11

    .line 16
    invoke-direct/range {v0 .. v10}, Lcom/sonymobile/album/cinema/ui/projectlist/ProjectBaseItem;-><init>(JLjava/lang/String;JLjava/lang/String;Ljava/lang/String;Ljava/lang/String;II)V

    move/from16 v1, p7

    .line 18
    iput v1, v0, Lcom/sonymobile/album/cinema/ui/projectlist/ProjectListItem;->latestDataOrientation:I

    return-void
.end method
