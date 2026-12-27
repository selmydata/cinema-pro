.class Lcom/sonymobile/album/cinema/ui/projectlist/ProjectBaseItem;
.super Ljava/lang/Object;
.source "ProjectBaseItem.java"


# instance fields
.field public isChecked:Z

.field public final latestDataId:J

.field public final latestDataTimestamp:J

.field public final latestDataType:Ljava/lang/String;

.field public final numberOfClips:I

.field public final numberOfScreenGrabs:I

.field public final projectDirectoryName:Ljava/lang/String;

.field public final projectRelativePath:Ljava/lang/String;

.field public final projectVolumeName:Ljava/lang/String;


# direct methods
.method public constructor <init>(JLjava/lang/String;JLjava/lang/String;Ljava/lang/String;Ljava/lang/String;II)V
    .locals 0

    .line 30
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 31
    iput-wide p1, p0, Lcom/sonymobile/album/cinema/ui/projectlist/ProjectBaseItem;->latestDataId:J

    .line 32
    iput-object p3, p0, Lcom/sonymobile/album/cinema/ui/projectlist/ProjectBaseItem;->latestDataType:Ljava/lang/String;

    .line 33
    iput-wide p4, p0, Lcom/sonymobile/album/cinema/ui/projectlist/ProjectBaseItem;->latestDataTimestamp:J

    .line 34
    iput-object p6, p0, Lcom/sonymobile/album/cinema/ui/projectlist/ProjectBaseItem;->projectVolumeName:Ljava/lang/String;

    .line 35
    iput-object p7, p0, Lcom/sonymobile/album/cinema/ui/projectlist/ProjectBaseItem;->projectRelativePath:Ljava/lang/String;

    .line 36
    iput-object p8, p0, Lcom/sonymobile/album/cinema/ui/projectlist/ProjectBaseItem;->projectDirectoryName:Ljava/lang/String;

    .line 37
    iput p9, p0, Lcom/sonymobile/album/cinema/ui/projectlist/ProjectBaseItem;->numberOfClips:I

    .line 38
    iput p10, p0, Lcom/sonymobile/album/cinema/ui/projectlist/ProjectBaseItem;->numberOfScreenGrabs:I

    return-void
.end method
