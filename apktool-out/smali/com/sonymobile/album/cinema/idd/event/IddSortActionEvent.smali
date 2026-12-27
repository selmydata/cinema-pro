.class public Lcom/sonymobile/album/cinema/idd/event/IddSortActionEvent;
.super Ljava/lang/Object;
.source "IddSortActionEvent.java"


# static fields
.field private static final EMPTY_STRING:Ljava/lang/String; = ""

.field private static final EVENT_NAME:Ljava/lang/String; = "CinemaArchiveSort"


# instance fields
.field private mSortKey:Ljava/lang/String;


# direct methods
.method public constructor <init>(Lcom/sonymobile/cinemapro/common/util/idd/value/IddSortKey;)V
    .locals 1

    .line 28
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 29
    sget-object v0, Lcom/sonymobile/cinemapro/common/util/idd/value/IddSortKey;->UNKNOWN:Lcom/sonymobile/cinemapro/common/util/idd/value/IddSortKey;

    invoke-static {p1, v0}, Lcom/sonymobile/cinemapro/common/util/idd/value/IddValues;->toString(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/String;

    move-result-object p1

    iput-object p1, p0, Lcom/sonymobile/album/cinema/idd/event/IddSortActionEvent;->mSortKey:Ljava/lang/String;

    return-void
.end method

.method public static create()Lcom/sonymobile/album/cinema/idd/event/IddSortActionEvent;
    .locals 2

    .line 25
    new-instance v0, Lcom/sonymobile/album/cinema/idd/event/IddSortActionEvent;

    const/4 v1, 0x0

    invoke-direct {v0, v1}, Lcom/sonymobile/album/cinema/idd/event/IddSortActionEvent;-><init>(Lcom/sonymobile/cinemapro/common/util/idd/value/IddSortKey;)V

    return-object v0
.end method

.method private getProbeSortKey(Ljava/lang/String;)Lcom/sonyericsson/idd/probe/android/camera/CinemaProArchive$CinemaArchiveClipListSorted$SortKey;
    .locals 1

    .line 65
    invoke-virtual {p1}, Ljava/lang/String;->toLowerCase()Ljava/lang/String;

    move-result-object p0

    invoke-virtual {p0}, Ljava/lang/String;->hashCode()I

    move-result p1

    const v0, -0x10fa53b6

    if-eq p1, v0, :cond_1

    const v0, 0x2eefae

    if-eq p1, v0, :cond_0

    goto :goto_0

    :cond_0
    const-string p1, "date"

    invoke-virtual {p0, p1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p0

    if-eqz p0, :cond_2

    .line 67
    sget-object p0, Lcom/sonyericsson/idd/probe/android/camera/CinemaProArchive$CinemaArchiveClipListSorted$SortKey;->DATE:Lcom/sonyericsson/idd/probe/android/camera/CinemaProArchive$CinemaArchiveClipListSorted$SortKey;

    return-object p0

    .line 65
    :cond_1
    const-string p1, "unknown"

    invoke-virtual {p0, p1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p0

    .line 70
    :cond_2
    :goto_0
    sget-object p0, Lcom/sonyericsson/idd/probe/android/camera/CinemaProArchive$CinemaArchiveClipListSorted$SortKey;->UNKNOWN:Lcom/sonyericsson/idd/probe/android/camera/CinemaProArchive$CinemaArchiveClipListSorted$SortKey;

    return-object p0
.end method


# virtual methods
.method public createProbeDump()Ljava/lang/String;
    .locals 2

    .line 54
    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "\nIDD: start\nIDD: type: CinemaArchiveSort \nIDD: sort_by: "

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    iget-object p0, p0, Lcom/sonymobile/album/cinema/idd/event/IddSortActionEvent;->mSortKey:Ljava/lang/String;

    invoke-virtual {v0, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    const-string v0, " \nIDD: end"

    invoke-virtual {p0, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method

.method public createProbeEvent()Lcom/google/protobuf/GeneratedMessageLite;
    .locals 2

    .line 40
    :try_start_0
    invoke-static {}, Lcom/sonyericsson/idd/probe/android/camera/CinemaProArchive$CinemaArchiveClipListSorted;->newBuilder()Lcom/sonyericsson/idd/probe/android/camera/CinemaProArchive$CinemaArchiveClipListSorted$Builder;

    move-result-object v0

    .line 41
    iget-object v1, p0, Lcom/sonymobile/album/cinema/idd/event/IddSortActionEvent;->mSortKey:Ljava/lang/String;

    if-eqz v1, :cond_0

    .line 42
    invoke-direct {p0, v1}, Lcom/sonymobile/album/cinema/idd/event/IddSortActionEvent;->getProbeSortKey(Ljava/lang/String;)Lcom/sonyericsson/idd/probe/android/camera/CinemaProArchive$CinemaArchiveClipListSorted$SortKey;

    move-result-object p0

    invoke-virtual {v0, p0}, Lcom/sonyericsson/idd/probe/android/camera/CinemaProArchive$CinemaArchiveClipListSorted$Builder;->setSortBy(Lcom/sonyericsson/idd/probe/android/camera/CinemaProArchive$CinemaArchiveClipListSorted$SortKey;)Lcom/sonyericsson/idd/probe/android/camera/CinemaProArchive$CinemaArchiveClipListSorted$Builder;

    goto :goto_0

    .line 44
    :cond_0
    const-string v1, "unknown"

    invoke-direct {p0, v1}, Lcom/sonymobile/album/cinema/idd/event/IddSortActionEvent;->getProbeSortKey(Ljava/lang/String;)Lcom/sonyericsson/idd/probe/android/camera/CinemaProArchive$CinemaArchiveClipListSorted$SortKey;

    move-result-object p0

    invoke-virtual {v0, p0}, Lcom/sonyericsson/idd/probe/android/camera/CinemaProArchive$CinemaArchiveClipListSorted$Builder;->setSortBy(Lcom/sonyericsson/idd/probe/android/camera/CinemaProArchive$CinemaArchiveClipListSorted$SortKey;)Lcom/sonyericsson/idd/probe/android/camera/CinemaProArchive$CinemaArchiveClipListSorted$Builder;

    .line 46
    :goto_0
    invoke-virtual {v0}, Lcom/sonyericsson/idd/probe/android/camera/CinemaProArchive$CinemaArchiveClipListSorted$Builder;->build()Lcom/sonyericsson/idd/probe/android/camera/CinemaProArchive$CinemaArchiveClipListSorted;

    move-result-object p0
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    return-object p0

    .line 48
    :catchall_0
    const-string p0, "CinemaArchiveSortEvent build failure!"

    invoke-static {p0}, Lcom/sonymobile/album/cinema/common/idd/IddManager;->log(Ljava/lang/String;)V

    .line 49
    invoke-static {}, Lcom/sonyericsson/idd/probe/android/camera/CinemaProArchive$CinemaArchiveClipListSorted;->newBuilder()Lcom/sonyericsson/idd/probe/android/camera/CinemaProArchive$CinemaArchiveClipListSorted$Builder;

    move-result-object p0

    invoke-virtual {p0}, Lcom/sonyericsson/idd/probe/android/camera/CinemaProArchive$CinemaArchiveClipListSorted$Builder;->build()Lcom/sonyericsson/idd/probe/android/camera/CinemaProArchive$CinemaArchiveClipListSorted;

    move-result-object p0

    return-object p0
.end method

.method public send()V
    .locals 2

    .line 61
    new-instance v0, Lcom/sonymobile/album/cinema/common/idd/IddEvent;

    invoke-virtual {p0}, Lcom/sonymobile/album/cinema/idd/event/IddSortActionEvent;->createProbeEvent()Lcom/google/protobuf/GeneratedMessageLite;

    move-result-object v1

    invoke-virtual {p0}, Lcom/sonymobile/album/cinema/idd/event/IddSortActionEvent;->createProbeDump()Ljava/lang/String;

    move-result-object p0

    invoke-direct {v0, v1, p0}, Lcom/sonymobile/album/cinema/common/idd/IddEvent;-><init>(Lcom/google/protobuf/GeneratedMessageLite;Ljava/lang/String;)V

    invoke-static {v0}, Lcom/sonymobile/album/cinema/common/idd/IddManager;->send(Lcom/sonymobile/album/cinema/common/idd/IddEvent;)V

    return-void
.end method

.method public setSortKey(Lcom/sonymobile/cinemapro/common/util/idd/value/IddSortKey;)Lcom/sonymobile/album/cinema/idd/event/IddSortActionEvent;
    .locals 1

    .line 33
    sget-object v0, Lcom/sonymobile/cinemapro/common/util/idd/value/IddSortKey;->UNKNOWN:Lcom/sonymobile/cinemapro/common/util/idd/value/IddSortKey;

    invoke-static {p1, v0}, Lcom/sonymobile/cinemapro/common/util/idd/value/IddValues;->toString(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/String;

    move-result-object p1

    iput-object p1, p0, Lcom/sonymobile/album/cinema/idd/event/IddSortActionEvent;->mSortKey:Ljava/lang/String;

    return-object p0
.end method
