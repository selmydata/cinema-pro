.class public Lcom/sonymobile/album/cinema/ui/common/ContentItem;
.super Ljava/lang/Object;
.source "ContentItem.java"


# instance fields
.field public final contentRecordSettingsItem:Lcom/sonymobile/cinemapro/common/util/media/ContentRecordSettingsItem;

.field public final dateModified:J

.field public final dateTaken:J

.field public final displayName:Ljava/lang/String;

.field public final duration:J

.field public final flagged:Z

.field public final height:I

.field public final id:J

.field public final mimeType:Ljava/lang/String;

.field public final orientation:I

.field public final relativePath:Ljava/lang/String;

.field public final title:Ljava/lang/String;

.field public final uri:Landroid/net/Uri;

.field public final volumeName:Ljava/lang/String;

.field public final width:I


# direct methods
.method public constructor <init>(JLandroid/net/Uri;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;JJIIIJZLcom/sonymobile/cinemapro/common/util/media/ContentRecordSettingsItem;)V
    .locals 3

    move-object v0, p0

    .line 131
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    move-wide v1, p1

    .line 132
    iput-wide v1, v0, Lcom/sonymobile/album/cinema/ui/common/ContentItem;->id:J

    move-object v1, p3

    .line 133
    iput-object v1, v0, Lcom/sonymobile/album/cinema/ui/common/ContentItem;->uri:Landroid/net/Uri;

    move-object v1, p4

    .line 134
    iput-object v1, v0, Lcom/sonymobile/album/cinema/ui/common/ContentItem;->volumeName:Ljava/lang/String;

    move-object v1, p5

    .line 135
    iput-object v1, v0, Lcom/sonymobile/album/cinema/ui/common/ContentItem;->relativePath:Ljava/lang/String;

    move-object v1, p6

    .line 136
    iput-object v1, v0, Lcom/sonymobile/album/cinema/ui/common/ContentItem;->displayName:Ljava/lang/String;

    move-object v1, p7

    .line 137
    iput-object v1, v0, Lcom/sonymobile/album/cinema/ui/common/ContentItem;->mimeType:Ljava/lang/String;

    move-object v1, p8

    .line 138
    iput-object v1, v0, Lcom/sonymobile/album/cinema/ui/common/ContentItem;->title:Ljava/lang/String;

    move-wide v1, p9

    .line 139
    iput-wide v1, v0, Lcom/sonymobile/album/cinema/ui/common/ContentItem;->dateTaken:J

    move-wide v1, p11

    .line 140
    iput-wide v1, v0, Lcom/sonymobile/album/cinema/ui/common/ContentItem;->dateModified:J

    move/from16 v1, p13

    .line 141
    iput v1, v0, Lcom/sonymobile/album/cinema/ui/common/ContentItem;->width:I

    move/from16 v1, p14

    .line 142
    iput v1, v0, Lcom/sonymobile/album/cinema/ui/common/ContentItem;->height:I

    move/from16 v1, p15

    .line 143
    iput v1, v0, Lcom/sonymobile/album/cinema/ui/common/ContentItem;->orientation:I

    move-wide/from16 v1, p16

    .line 144
    iput-wide v1, v0, Lcom/sonymobile/album/cinema/ui/common/ContentItem;->duration:J

    move/from16 v1, p18

    .line 145
    iput-boolean v1, v0, Lcom/sonymobile/album/cinema/ui/common/ContentItem;->flagged:Z

    move-object/from16 v1, p19

    .line 146
    iput-object v1, v0, Lcom/sonymobile/album/cinema/ui/common/ContentItem;->contentRecordSettingsItem:Lcom/sonymobile/cinemapro/common/util/media/ContentRecordSettingsItem;

    return-void
.end method


# virtual methods
.method public getContentKey()Ljava/lang/String;
    .locals 0

    .line 150
    iget-object p0, p0, Lcom/sonymobile/album/cinema/ui/common/ContentItem;->uri:Landroid/net/Uri;

    invoke-virtual {p0}, Landroid/net/Uri;->getPath()Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method
