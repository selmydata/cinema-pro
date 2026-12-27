.class Lcom/sonyericsson/album/video/player/subtitle/cff/MovieHeaderBox$Builder;
.super Ljava/lang/Object;
.source "MovieHeaderBox.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/sonyericsson/album/video/player/subtitle/cff/MovieHeaderBox;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0xa
    name = "Builder"
.end annotation


# instance fields
.field private mCreationTime:J

.field private mDuration:J

.field private mFlags:I

.field private mMatrix:[J

.field private mModificationTime:J

.field private mNextTrackId:J

.field private mRate:D

.field private mTimescale:J

.field private mVersion:I

.field private mVolume:F


# direct methods
.method static bridge synthetic -$$Nest$fgetmCreationTime(Lcom/sonyericsson/album/video/player/subtitle/cff/MovieHeaderBox$Builder;)J
    .locals 2

    iget-wide v0, p0, Lcom/sonyericsson/album/video/player/subtitle/cff/MovieHeaderBox$Builder;->mCreationTime:J

    return-wide v0
.end method

.method static bridge synthetic -$$Nest$fgetmDuration(Lcom/sonyericsson/album/video/player/subtitle/cff/MovieHeaderBox$Builder;)J
    .locals 2

    iget-wide v0, p0, Lcom/sonyericsson/album/video/player/subtitle/cff/MovieHeaderBox$Builder;->mDuration:J

    return-wide v0
.end method

.method static bridge synthetic -$$Nest$fgetmFlags(Lcom/sonyericsson/album/video/player/subtitle/cff/MovieHeaderBox$Builder;)I
    .locals 0

    iget p0, p0, Lcom/sonyericsson/album/video/player/subtitle/cff/MovieHeaderBox$Builder;->mFlags:I

    return p0
.end method

.method static bridge synthetic -$$Nest$fgetmMatrix(Lcom/sonyericsson/album/video/player/subtitle/cff/MovieHeaderBox$Builder;)[J
    .locals 0

    iget-object p0, p0, Lcom/sonyericsson/album/video/player/subtitle/cff/MovieHeaderBox$Builder;->mMatrix:[J

    return-object p0
.end method

.method static bridge synthetic -$$Nest$fgetmModificationTime(Lcom/sonyericsson/album/video/player/subtitle/cff/MovieHeaderBox$Builder;)J
    .locals 2

    iget-wide v0, p0, Lcom/sonyericsson/album/video/player/subtitle/cff/MovieHeaderBox$Builder;->mModificationTime:J

    return-wide v0
.end method

.method static bridge synthetic -$$Nest$fgetmNextTrackId(Lcom/sonyericsson/album/video/player/subtitle/cff/MovieHeaderBox$Builder;)J
    .locals 2

    iget-wide v0, p0, Lcom/sonyericsson/album/video/player/subtitle/cff/MovieHeaderBox$Builder;->mNextTrackId:J

    return-wide v0
.end method

.method static bridge synthetic -$$Nest$fgetmRate(Lcom/sonyericsson/album/video/player/subtitle/cff/MovieHeaderBox$Builder;)D
    .locals 2

    iget-wide v0, p0, Lcom/sonyericsson/album/video/player/subtitle/cff/MovieHeaderBox$Builder;->mRate:D

    return-wide v0
.end method

.method static bridge synthetic -$$Nest$fgetmTimescale(Lcom/sonyericsson/album/video/player/subtitle/cff/MovieHeaderBox$Builder;)J
    .locals 2

    iget-wide v0, p0, Lcom/sonyericsson/album/video/player/subtitle/cff/MovieHeaderBox$Builder;->mTimescale:J

    return-wide v0
.end method

.method static bridge synthetic -$$Nest$fgetmVersion(Lcom/sonyericsson/album/video/player/subtitle/cff/MovieHeaderBox$Builder;)I
    .locals 0

    iget p0, p0, Lcom/sonyericsson/album/video/player/subtitle/cff/MovieHeaderBox$Builder;->mVersion:I

    return p0
.end method

.method static bridge synthetic -$$Nest$fgetmVolume(Lcom/sonyericsson/album/video/player/subtitle/cff/MovieHeaderBox$Builder;)F
    .locals 0

    iget p0, p0, Lcom/sonyericsson/album/video/player/subtitle/cff/MovieHeaderBox$Builder;->mVolume:F

    return p0
.end method

.method static bridge synthetic -$$Nest$msetCreationTime(Lcom/sonyericsson/album/video/player/subtitle/cff/MovieHeaderBox$Builder;J)V
    .locals 0

    invoke-direct {p0, p1, p2}, Lcom/sonyericsson/album/video/player/subtitle/cff/MovieHeaderBox$Builder;->setCreationTime(J)V

    return-void
.end method

.method static bridge synthetic -$$Nest$msetDuration(Lcom/sonyericsson/album/video/player/subtitle/cff/MovieHeaderBox$Builder;J)V
    .locals 0

    invoke-direct {p0, p1, p2}, Lcom/sonyericsson/album/video/player/subtitle/cff/MovieHeaderBox$Builder;->setDuration(J)V

    return-void
.end method

.method static bridge synthetic -$$Nest$msetFlags(Lcom/sonyericsson/album/video/player/subtitle/cff/MovieHeaderBox$Builder;I)V
    .locals 0

    invoke-direct {p0, p1}, Lcom/sonyericsson/album/video/player/subtitle/cff/MovieHeaderBox$Builder;->setFlags(I)V

    return-void
.end method

.method static bridge synthetic -$$Nest$msetMatrix(Lcom/sonyericsson/album/video/player/subtitle/cff/MovieHeaderBox$Builder;[J)V
    .locals 0

    invoke-direct {p0, p1}, Lcom/sonyericsson/album/video/player/subtitle/cff/MovieHeaderBox$Builder;->setMatrix([J)V

    return-void
.end method

.method static bridge synthetic -$$Nest$msetModificationTime(Lcom/sonyericsson/album/video/player/subtitle/cff/MovieHeaderBox$Builder;J)V
    .locals 0

    invoke-direct {p0, p1, p2}, Lcom/sonyericsson/album/video/player/subtitle/cff/MovieHeaderBox$Builder;->setModificationTime(J)V

    return-void
.end method

.method static bridge synthetic -$$Nest$msetNextTrackId(Lcom/sonyericsson/album/video/player/subtitle/cff/MovieHeaderBox$Builder;J)V
    .locals 0

    invoke-direct {p0, p1, p2}, Lcom/sonyericsson/album/video/player/subtitle/cff/MovieHeaderBox$Builder;->setNextTrackId(J)V

    return-void
.end method

.method static bridge synthetic -$$Nest$msetRate(Lcom/sonyericsson/album/video/player/subtitle/cff/MovieHeaderBox$Builder;D)V
    .locals 0

    invoke-direct {p0, p1, p2}, Lcom/sonyericsson/album/video/player/subtitle/cff/MovieHeaderBox$Builder;->setRate(D)V

    return-void
.end method

.method static bridge synthetic -$$Nest$msetTimescale(Lcom/sonyericsson/album/video/player/subtitle/cff/MovieHeaderBox$Builder;J)V
    .locals 0

    invoke-direct {p0, p1, p2}, Lcom/sonyericsson/album/video/player/subtitle/cff/MovieHeaderBox$Builder;->setTimescale(J)V

    return-void
.end method

.method static bridge synthetic -$$Nest$msetVersion(Lcom/sonyericsson/album/video/player/subtitle/cff/MovieHeaderBox$Builder;I)V
    .locals 0

    invoke-direct {p0, p1}, Lcom/sonyericsson/album/video/player/subtitle/cff/MovieHeaderBox$Builder;->setVersion(I)V

    return-void
.end method

.method static bridge synthetic -$$Nest$msetVolume(Lcom/sonyericsson/album/video/player/subtitle/cff/MovieHeaderBox$Builder;F)V
    .locals 0

    invoke-direct {p0, p1}, Lcom/sonyericsson/album/video/player/subtitle/cff/MovieHeaderBox$Builder;->setVolume(F)V

    return-void
.end method

.method private constructor <init>()V
    .locals 0

    .line 227
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method synthetic constructor <init>(Lcom/sonyericsson/album/video/player/subtitle/cff/MovieHeaderBox$Builder-IA;)V
    .locals 0

    invoke-direct {p0}, Lcom/sonyericsson/album/video/player/subtitle/cff/MovieHeaderBox$Builder;-><init>()V

    return-void
.end method

.method private setCreationTime(J)V
    .locals 0

    .line 257
    iput-wide p1, p0, Lcom/sonyericsson/album/video/player/subtitle/cff/MovieHeaderBox$Builder;->mCreationTime:J

    return-void
.end method

.method private setDuration(J)V
    .locals 0

    .line 269
    iput-wide p1, p0, Lcom/sonyericsson/album/video/player/subtitle/cff/MovieHeaderBox$Builder;->mDuration:J

    return-void
.end method

.method private setFlags(I)V
    .locals 0

    .line 253
    iput p1, p0, Lcom/sonyericsson/album/video/player/subtitle/cff/MovieHeaderBox$Builder;->mFlags:I

    return-void
.end method

.method private setMatrix([J)V
    .locals 0

    .line 281
    iput-object p1, p0, Lcom/sonyericsson/album/video/player/subtitle/cff/MovieHeaderBox$Builder;->mMatrix:[J

    return-void
.end method

.method private setModificationTime(J)V
    .locals 0

    .line 261
    iput-wide p1, p0, Lcom/sonyericsson/album/video/player/subtitle/cff/MovieHeaderBox$Builder;->mModificationTime:J

    return-void
.end method

.method private setNextTrackId(J)V
    .locals 0

    .line 285
    iput-wide p1, p0, Lcom/sonyericsson/album/video/player/subtitle/cff/MovieHeaderBox$Builder;->mNextTrackId:J

    return-void
.end method

.method private setRate(D)V
    .locals 0

    .line 273
    iput-wide p1, p0, Lcom/sonyericsson/album/video/player/subtitle/cff/MovieHeaderBox$Builder;->mRate:D

    return-void
.end method

.method private setTimescale(J)V
    .locals 0

    .line 265
    iput-wide p1, p0, Lcom/sonyericsson/album/video/player/subtitle/cff/MovieHeaderBox$Builder;->mTimescale:J

    return-void
.end method

.method private setVersion(I)V
    .locals 0

    .line 249
    iput p1, p0, Lcom/sonyericsson/album/video/player/subtitle/cff/MovieHeaderBox$Builder;->mVersion:I

    return-void
.end method

.method private setVolume(F)V
    .locals 0

    .line 277
    iput p1, p0, Lcom/sonyericsson/album/video/player/subtitle/cff/MovieHeaderBox$Builder;->mVolume:F

    return-void
.end method
