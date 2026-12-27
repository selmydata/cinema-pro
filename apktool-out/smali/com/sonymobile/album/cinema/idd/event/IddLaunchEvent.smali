.class public Lcom/sonymobile/album/cinema/idd/event/IddLaunchEvent;
.super Ljava/lang/Object;
.source "IddLaunchEvent.java"


# static fields
.field private static final EMPTY_STRING:Ljava/lang/String; = ""

.field private static final EVENT_NAME:Ljava/lang/String; = "CinemaArchiveLaunchEvent"


# instance fields
.field private mLaunchFrom:Ljava/lang/String;

.field private mNumberOfFinalFilms:Ljava/lang/Integer;

.field private mNumberOfProjects:Ljava/lang/Integer;


# direct methods
.method public constructor <init>(Lcom/sonymobile/cinemapro/common/util/idd/value/IddScreenName;)V
    .locals 0

    .line 32
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 33
    sget-object p1, Lcom/sonymobile/cinemapro/common/util/idd/value/IddScreenName;->UNKNOWN:Lcom/sonymobile/cinemapro/common/util/idd/value/IddScreenName;

    invoke-virtual {p1}, Lcom/sonymobile/cinemapro/common/util/idd/value/IddScreenName;->toString()Ljava/lang/String;

    move-result-object p1

    iput-object p1, p0, Lcom/sonymobile/album/cinema/idd/event/IddLaunchEvent;->mLaunchFrom:Ljava/lang/String;

    return-void
.end method

.method public static create()Lcom/sonymobile/album/cinema/idd/event/IddLaunchEvent;
    .locals 2

    .line 29
    new-instance v0, Lcom/sonymobile/album/cinema/idd/event/IddLaunchEvent;

    const/4 v1, 0x0

    invoke-direct {v0, v1}, Lcom/sonymobile/album/cinema/idd/event/IddLaunchEvent;-><init>(Lcom/sonymobile/cinemapro/common/util/idd/value/IddScreenName;)V

    return-object v0
.end method


# virtual methods
.method public createProbeDump()Ljava/lang/String;
    .locals 2

    .line 74
    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "\nIDD: start\nIDD: type: CinemaArchiveLaunchEvent \nIDD: launched_from: "

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    iget-object v1, p0, Lcom/sonymobile/album/cinema/idd/event/IddLaunchEvent;->mLaunchFrom:Ljava/lang/String;

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, " \nIDD: number_of_final_films: "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    iget-object v1, p0, Lcom/sonymobile/album/cinema/idd/event/IddLaunchEvent;->mNumberOfFinalFilms:Ljava/lang/Integer;

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, " \nIDD: number_of_projects: "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    iget-object p0, p0, Lcom/sonymobile/album/cinema/idd/event/IddLaunchEvent;->mNumberOfProjects:Ljava/lang/Integer;

    invoke-virtual {v0, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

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

    .line 54
    :try_start_0
    invoke-static {}, Lcom/sonyericsson/idd/probe/android/camera/CinemaProArchive$CinemaArchiveLaunched;->newBuilder()Lcom/sonyericsson/idd/probe/android/camera/CinemaProArchive$CinemaArchiveLaunched$Builder;

    move-result-object v0

    .line 55
    iget-object v1, p0, Lcom/sonymobile/album/cinema/idd/event/IddLaunchEvent;->mLaunchFrom:Ljava/lang/String;

    if-eqz v1, :cond_0

    .line 56
    invoke-static {v1}, Lcom/sonymobile/album/cinema/common/idd/IddManager;->getProbeScreenName(Ljava/lang/String;)Lcom/sonyericsson/idd/probe/android/camera/CinemaProArchive$CinemaArchiveCommon$ScreenName;

    move-result-object v1

    invoke-virtual {v0, v1}, Lcom/sonyericsson/idd/probe/android/camera/CinemaProArchive$CinemaArchiveLaunched$Builder;->setLaunchedFrom(Lcom/sonyericsson/idd/probe/android/camera/CinemaProArchive$CinemaArchiveCommon$ScreenName;)Lcom/sonyericsson/idd/probe/android/camera/CinemaProArchive$CinemaArchiveLaunched$Builder;

    goto :goto_0

    .line 58
    :cond_0
    const-string v1, "unknown"

    invoke-static {v1}, Lcom/sonymobile/album/cinema/common/idd/IddManager;->getProbeScreenName(Ljava/lang/String;)Lcom/sonyericsson/idd/probe/android/camera/CinemaProArchive$CinemaArchiveCommon$ScreenName;

    move-result-object v1

    invoke-virtual {v0, v1}, Lcom/sonyericsson/idd/probe/android/camera/CinemaProArchive$CinemaArchiveLaunched$Builder;->setLaunchedFrom(Lcom/sonyericsson/idd/probe/android/camera/CinemaProArchive$CinemaArchiveCommon$ScreenName;)Lcom/sonyericsson/idd/probe/android/camera/CinemaProArchive$CinemaArchiveLaunched$Builder;

    .line 60
    :goto_0
    iget-object v1, p0, Lcom/sonymobile/album/cinema/idd/event/IddLaunchEvent;->mNumberOfFinalFilms:Ljava/lang/Integer;

    if-eqz v1, :cond_1

    .line 61
    invoke-virtual {v1}, Ljava/lang/Integer;->intValue()I

    move-result v1

    invoke-virtual {v0, v1}, Lcom/sonyericsson/idd/probe/android/camera/CinemaProArchive$CinemaArchiveLaunched$Builder;->setNumberOfFinalFilms(I)Lcom/sonyericsson/idd/probe/android/camera/CinemaProArchive$CinemaArchiveLaunched$Builder;

    .line 63
    :cond_1
    iget-object v1, p0, Lcom/sonymobile/album/cinema/idd/event/IddLaunchEvent;->mNumberOfFinalFilms:Ljava/lang/Integer;

    if-eqz v1, :cond_2

    .line 64
    iget-object p0, p0, Lcom/sonymobile/album/cinema/idd/event/IddLaunchEvent;->mNumberOfProjects:Ljava/lang/Integer;

    invoke-virtual {p0}, Ljava/lang/Integer;->intValue()I

    move-result p0

    invoke-virtual {v0, p0}, Lcom/sonyericsson/idd/probe/android/camera/CinemaProArchive$CinemaArchiveLaunched$Builder;->setNumberOfProjects(I)Lcom/sonyericsson/idd/probe/android/camera/CinemaProArchive$CinemaArchiveLaunched$Builder;

    .line 66
    :cond_2
    invoke-virtual {v0}, Lcom/sonyericsson/idd/probe/android/camera/CinemaProArchive$CinemaArchiveLaunched$Builder;->build()Lcom/sonyericsson/idd/probe/android/camera/CinemaProArchive$CinemaArchiveLaunched;

    move-result-object p0
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    return-object p0

    .line 68
    :catchall_0
    const-string p0, "CinemaArchiveLaunchEvent build failure!"

    invoke-static {p0}, Lcom/sonymobile/album/cinema/common/idd/IddManager;->log(Ljava/lang/String;)V

    .line 69
    invoke-static {}, Lcom/sonyericsson/idd/probe/android/camera/CinemaProArchive$CinemaArchiveLaunched;->newBuilder()Lcom/sonyericsson/idd/probe/android/camera/CinemaProArchive$CinemaArchiveLaunched$Builder;

    move-result-object p0

    invoke-virtual {p0}, Lcom/sonyericsson/idd/probe/android/camera/CinemaProArchive$CinemaArchiveLaunched$Builder;->build()Lcom/sonyericsson/idd/probe/android/camera/CinemaProArchive$CinemaArchiveLaunched;

    move-result-object p0

    return-object p0
.end method

.method public from(Lcom/sonymobile/cinemapro/common/util/idd/value/IddScreenName;)Lcom/sonymobile/album/cinema/idd/event/IddLaunchEvent;
    .locals 1

    .line 37
    sget-object v0, Lcom/sonymobile/cinemapro/common/util/idd/value/IddScreenName;->UNKNOWN:Lcom/sonymobile/cinemapro/common/util/idd/value/IddScreenName;

    invoke-static {p1, v0}, Lcom/sonymobile/cinemapro/common/util/idd/value/IddValues;->toString(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/String;

    move-result-object p1

    iput-object p1, p0, Lcom/sonymobile/album/cinema/idd/event/IddLaunchEvent;->mLaunchFrom:Ljava/lang/String;

    return-object p0
.end method

.method public numberOfFinalFilms(Ljava/lang/Integer;)Lcom/sonymobile/album/cinema/idd/event/IddLaunchEvent;
    .locals 0

    .line 42
    iput-object p1, p0, Lcom/sonymobile/album/cinema/idd/event/IddLaunchEvent;->mNumberOfFinalFilms:Ljava/lang/Integer;

    return-object p0
.end method

.method public numberOfProjects(Ljava/lang/Integer;)Lcom/sonymobile/album/cinema/idd/event/IddLaunchEvent;
    .locals 0

    .line 47
    iput-object p1, p0, Lcom/sonymobile/album/cinema/idd/event/IddLaunchEvent;->mNumberOfProjects:Ljava/lang/Integer;

    return-object p0
.end method

.method public send()V
    .locals 2

    .line 83
    new-instance v0, Lcom/sonymobile/album/cinema/common/idd/IddEvent;

    invoke-virtual {p0}, Lcom/sonymobile/album/cinema/idd/event/IddLaunchEvent;->createProbeEvent()Lcom/google/protobuf/GeneratedMessageLite;

    move-result-object v1

    invoke-virtual {p0}, Lcom/sonymobile/album/cinema/idd/event/IddLaunchEvent;->createProbeDump()Ljava/lang/String;

    move-result-object p0

    invoke-direct {v0, v1, p0}, Lcom/sonymobile/album/cinema/common/idd/IddEvent;-><init>(Lcom/google/protobuf/GeneratedMessageLite;Ljava/lang/String;)V

    invoke-static {v0}, Lcom/sonymobile/album/cinema/common/idd/IddManager;->send(Lcom/sonymobile/album/cinema/common/idd/IddEvent;)V

    return-void
.end method
