.class Lcom/sonymobile/album/cinema/ui/projectlist/ProjectListDataRepository$ProjectData;
.super Ljava/lang/Object;
.source "ProjectListDataRepository.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/sonymobile/album/cinema/ui/projectlist/ProjectListDataRepository;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0xa
    name = "ProjectData"
.end annotation


# instance fields
.field private mClipsNumber:I

.field private final mLatestDataDateModified:J

.field private final mLatestDataDateTaken:J

.field private final mLatestDataId:J

.field private final mLatestDataMimeType:Ljava/lang/String;

.field private final mLatestDataOrientation:I

.field private final mProjectName:Ljava/lang/String;

.field private final mProjectRelativePath:Ljava/lang/String;

.field private final mProjectVolumeName:Ljava/lang/String;

.field private mScreenGrabsNumber:I


# direct methods
.method static bridge synthetic -$$Nest$fgetmClipsNumber(Lcom/sonymobile/album/cinema/ui/projectlist/ProjectListDataRepository$ProjectData;)I
    .locals 0

    iget p0, p0, Lcom/sonymobile/album/cinema/ui/projectlist/ProjectListDataRepository$ProjectData;->mClipsNumber:I

    return p0
.end method

.method static bridge synthetic -$$Nest$fgetmLatestDataId(Lcom/sonymobile/album/cinema/ui/projectlist/ProjectListDataRepository$ProjectData;)J
    .locals 2

    iget-wide v0, p0, Lcom/sonymobile/album/cinema/ui/projectlist/ProjectListDataRepository$ProjectData;->mLatestDataId:J

    return-wide v0
.end method

.method static bridge synthetic -$$Nest$fgetmProjectName(Lcom/sonymobile/album/cinema/ui/projectlist/ProjectListDataRepository$ProjectData;)Ljava/lang/String;
    .locals 0

    iget-object p0, p0, Lcom/sonymobile/album/cinema/ui/projectlist/ProjectListDataRepository$ProjectData;->mProjectName:Ljava/lang/String;

    return-object p0
.end method

.method static bridge synthetic -$$Nest$fgetmScreenGrabsNumber(Lcom/sonymobile/album/cinema/ui/projectlist/ProjectListDataRepository$ProjectData;)I
    .locals 0

    iget p0, p0, Lcom/sonymobile/album/cinema/ui/projectlist/ProjectListDataRepository$ProjectData;->mScreenGrabsNumber:I

    return p0
.end method

.method static bridge synthetic -$$Nest$fputmClipsNumber(Lcom/sonymobile/album/cinema/ui/projectlist/ProjectListDataRepository$ProjectData;I)V
    .locals 0

    iput p1, p0, Lcom/sonymobile/album/cinema/ui/projectlist/ProjectListDataRepository$ProjectData;->mClipsNumber:I

    return-void
.end method

.method static bridge synthetic -$$Nest$fputmScreenGrabsNumber(Lcom/sonymobile/album/cinema/ui/projectlist/ProjectListDataRepository$ProjectData;I)V
    .locals 0

    iput p1, p0, Lcom/sonymobile/album/cinema/ui/projectlist/ProjectListDataRepository$ProjectData;->mScreenGrabsNumber:I

    return-void
.end method

.method static bridge synthetic -$$Nest$mtoObjectArray(Lcom/sonymobile/album/cinema/ui/projectlist/ProjectListDataRepository$ProjectData;)[Ljava/lang/Object;
    .locals 0

    invoke-direct {p0}, Lcom/sonymobile/album/cinema/ui/projectlist/ProjectListDataRepository$ProjectData;->toObjectArray()[Ljava/lang/Object;

    move-result-object p0

    return-object p0
.end method

.method private constructor <init>(JLjava/lang/String;IJJLjava/lang/String;Ljava/lang/String;Ljava/lang/String;)V
    .locals 0

    .line 353
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 354
    iput-wide p1, p0, Lcom/sonymobile/album/cinema/ui/projectlist/ProjectListDataRepository$ProjectData;->mLatestDataId:J

    .line 355
    iput-object p3, p0, Lcom/sonymobile/album/cinema/ui/projectlist/ProjectListDataRepository$ProjectData;->mLatestDataMimeType:Ljava/lang/String;

    .line 356
    iput p4, p0, Lcom/sonymobile/album/cinema/ui/projectlist/ProjectListDataRepository$ProjectData;->mLatestDataOrientation:I

    .line 357
    iput-wide p5, p0, Lcom/sonymobile/album/cinema/ui/projectlist/ProjectListDataRepository$ProjectData;->mLatestDataDateTaken:J

    .line 358
    iput-wide p7, p0, Lcom/sonymobile/album/cinema/ui/projectlist/ProjectListDataRepository$ProjectData;->mLatestDataDateModified:J

    .line 359
    iput-object p9, p0, Lcom/sonymobile/album/cinema/ui/projectlist/ProjectListDataRepository$ProjectData;->mProjectVolumeName:Ljava/lang/String;

    .line 360
    iput-object p10, p0, Lcom/sonymobile/album/cinema/ui/projectlist/ProjectListDataRepository$ProjectData;->mProjectRelativePath:Ljava/lang/String;

    .line 361
    iput-object p11, p0, Lcom/sonymobile/album/cinema/ui/projectlist/ProjectListDataRepository$ProjectData;->mProjectName:Ljava/lang/String;

    return-void
.end method

.method synthetic constructor <init>(JLjava/lang/String;IJJLjava/lang/String;Ljava/lang/String;Ljava/lang/String;Lcom/sonymobile/album/cinema/ui/projectlist/ProjectListDataRepository$ProjectData-IA;)V
    .locals 0

    invoke-direct/range {p0 .. p11}, Lcom/sonymobile/album/cinema/ui/projectlist/ProjectListDataRepository$ProjectData;-><init>(JLjava/lang/String;IJJLjava/lang/String;Ljava/lang/String;Ljava/lang/String;)V

    return-void
.end method

.method private toObjectArray()[Ljava/lang/Object;
    .locals 12

    .line 365
    iget-wide v0, p0, Lcom/sonymobile/album/cinema/ui/projectlist/ProjectListDataRepository$ProjectData;->mLatestDataId:J

    invoke-static {v0, v1}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object v2

    iget-object v3, p0, Lcom/sonymobile/album/cinema/ui/projectlist/ProjectListDataRepository$ProjectData;->mLatestDataMimeType:Ljava/lang/String;

    iget v0, p0, Lcom/sonymobile/album/cinema/ui/projectlist/ProjectListDataRepository$ProjectData;->mLatestDataOrientation:I

    invoke-static {v0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v4

    iget-wide v0, p0, Lcom/sonymobile/album/cinema/ui/projectlist/ProjectListDataRepository$ProjectData;->mLatestDataDateTaken:J

    .line 366
    invoke-static {v0, v1}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object v5

    iget-wide v0, p0, Lcom/sonymobile/album/cinema/ui/projectlist/ProjectListDataRepository$ProjectData;->mLatestDataDateModified:J

    invoke-static {v0, v1}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object v6

    iget-object v7, p0, Lcom/sonymobile/album/cinema/ui/projectlist/ProjectListDataRepository$ProjectData;->mProjectVolumeName:Ljava/lang/String;

    iget-object v8, p0, Lcom/sonymobile/album/cinema/ui/projectlist/ProjectListDataRepository$ProjectData;->mProjectRelativePath:Ljava/lang/String;

    iget-object v9, p0, Lcom/sonymobile/album/cinema/ui/projectlist/ProjectListDataRepository$ProjectData;->mProjectName:Ljava/lang/String;

    iget v0, p0, Lcom/sonymobile/album/cinema/ui/projectlist/ProjectListDataRepository$ProjectData;->mClipsNumber:I

    .line 367
    invoke-static {v0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v10

    iget p0, p0, Lcom/sonymobile/album/cinema/ui/projectlist/ProjectListDataRepository$ProjectData;->mScreenGrabsNumber:I

    invoke-static {p0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v11

    filled-new-array/range {v2 .. v11}, [Ljava/lang/Object;

    move-result-object p0

    return-object p0
.end method
