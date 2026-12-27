.class public Lcom/sonyericsson/album/idd/IddCinemaPlayEvent;
.super Ljava/lang/Object;
.source "IddCinemaPlayEvent.java"


# static fields
.field private static final EMPTY_STRING:Ljava/lang/String; = ""

.field private static final EVENT_NAME:Ljava/lang/String; = "CinemaArchivePlayEvent"


# instance fields
.field private mContentType:Ljava/lang/String;

.field private mDestinationToSave:Lcom/sonyericsson/idd/probe/android/camera/CinemaProArchive$CinemaArchiveCommon$DestinationToSave;

.field private mFrom:Ljava/lang/String;

.field private mIsHighRefreshRate:Z


# direct methods
.method public constructor <init>(Lcom/sonyericsson/album/idd/IddCinemaContentType;Lcom/sonyericsson/album/idd/IddCinemaLaunchAppName;Z)V
    .locals 1

    .line 35
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    const/4 v0, 0x0

    .line 28
    iput-boolean v0, p0, Lcom/sonyericsson/album/idd/IddCinemaPlayEvent;->mIsHighRefreshRate:Z

    .line 36
    sget-object v0, Lcom/sonyericsson/album/idd/IddCinemaContentType;->UNKNOWN:Lcom/sonyericsson/album/idd/IddCinemaContentType;

    invoke-static {p1, v0}, Lcom/sonyericsson/album/idd/IddCinemaHelper;->toString(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/String;

    move-result-object p1

    iput-object p1, p0, Lcom/sonyericsson/album/idd/IddCinemaPlayEvent;->mContentType:Ljava/lang/String;

    .line 37
    sget-object p1, Lcom/sonyericsson/album/idd/IddCinemaLaunchAppName;->UNKNOWN:Lcom/sonyericsson/album/idd/IddCinemaLaunchAppName;

    invoke-static {p2, p1}, Lcom/sonyericsson/album/idd/IddCinemaHelper;->toString(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/String;

    move-result-object p1

    iput-object p1, p0, Lcom/sonyericsson/album/idd/IddCinemaPlayEvent;->mFrom:Ljava/lang/String;

    .line 38
    sget-object p1, Lcom/sonyericsson/idd/probe/android/camera/CinemaProArchive$CinemaArchiveCommon$DestinationToSave;->EMMC:Lcom/sonyericsson/idd/probe/android/camera/CinemaProArchive$CinemaArchiveCommon$DestinationToSave;

    iput-object p1, p0, Lcom/sonyericsson/album/idd/IddCinemaPlayEvent;->mDestinationToSave:Lcom/sonyericsson/idd/probe/android/camera/CinemaProArchive$CinemaArchiveCommon$DestinationToSave;

    .line 39
    iput-boolean p3, p0, Lcom/sonyericsson/album/idd/IddCinemaPlayEvent;->mIsHighRefreshRate:Z

    return-void
.end method

.method public static create()Lcom/sonyericsson/album/idd/IddCinemaPlayEvent;
    .locals 3

    .line 31
    new-instance v0, Lcom/sonyericsson/album/idd/IddCinemaPlayEvent;

    const/4 v1, 0x0

    const/4 v2, 0x0

    invoke-direct {v0, v1, v1, v2}, Lcom/sonyericsson/album/idd/IddCinemaPlayEvent;-><init>(Lcom/sonyericsson/album/idd/IddCinemaContentType;Lcom/sonyericsson/album/idd/IddCinemaLaunchAppName;Z)V

    return-object v0
.end method

.method private getProbeLaunchAppName(Ljava/lang/String;)Lcom/sonyericsson/idd/probe/android/camera/CinemaProArchive$CinemaArchiveContentsPlayed$LaunchAppName;
    .locals 2

    .line 116
    invoke-virtual {p1}, Ljava/lang/String;->toLowerCase()Ljava/lang/String;

    move-result-object p0

    invoke-virtual {p0}, Ljava/lang/String;->hashCode()I

    move-result p1

    const/4 v0, 0x2

    const/4 v1, 0x1

    sparse-switch p1, :sswitch_data_0

    goto :goto_0

    :sswitch_0
    const-string p1, "offline_photos"

    invoke-virtual {p0, p1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p0

    if-eqz p0, :cond_0

    move p0, v0

    goto :goto_1

    :sswitch_1
    const-string p1, "unknown"

    invoke-virtual {p0, p1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p0

    if-eqz p0, :cond_0

    const/4 p0, 0x3

    goto :goto_1

    :sswitch_2
    const-string p1, "photos"

    invoke-virtual {p0, p1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p0

    if-eqz p0, :cond_0

    move p0, v1

    goto :goto_1

    :sswitch_3
    const-string p1, "cinema"

    invoke-virtual {p0, p1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p0

    if-eqz p0, :cond_0

    const/4 p0, 0x0

    goto :goto_1

    :cond_0
    :goto_0
    const/4 p0, -0x1

    :goto_1
    if-eqz p0, :cond_3

    if-eq p0, v1, :cond_2

    if-eq p0, v0, :cond_1

    .line 125
    sget-object p0, Lcom/sonyericsson/idd/probe/android/camera/CinemaProArchive$CinemaArchiveContentsPlayed$LaunchAppName;->UNKNOWN:Lcom/sonyericsson/idd/probe/android/camera/CinemaProArchive$CinemaArchiveContentsPlayed$LaunchAppName;

    return-object p0

    .line 122
    :cond_1
    sget-object p0, Lcom/sonyericsson/idd/probe/android/camera/CinemaProArchive$CinemaArchiveContentsPlayed$LaunchAppName;->OFFLINE_PHOTOS:Lcom/sonyericsson/idd/probe/android/camera/CinemaProArchive$CinemaArchiveContentsPlayed$LaunchAppName;

    return-object p0

    .line 120
    :cond_2
    sget-object p0, Lcom/sonyericsson/idd/probe/android/camera/CinemaProArchive$CinemaArchiveContentsPlayed$LaunchAppName;->PHOTOS:Lcom/sonyericsson/idd/probe/android/camera/CinemaProArchive$CinemaArchiveContentsPlayed$LaunchAppName;

    return-object p0

    .line 118
    :cond_3
    sget-object p0, Lcom/sonyericsson/idd/probe/android/camera/CinemaProArchive$CinemaArchiveContentsPlayed$LaunchAppName;->CINEMA:Lcom/sonyericsson/idd/probe/android/camera/CinemaProArchive$CinemaArchiveContentsPlayed$LaunchAppName;

    return-object p0

    nop

    :sswitch_data_0
    .sparse-switch
        -0x51150d0f -> :sswitch_3
        -0x3af3777f -> :sswitch_2
        -0x10fa53b6 -> :sswitch_1
        0x227ca25d -> :sswitch_0
    .end sparse-switch
.end method


# virtual methods
.method public contentType(Lcom/sonyericsson/album/idd/IddCinemaContentType;)Lcom/sonyericsson/album/idd/IddCinemaPlayEvent;
    .locals 1

    .line 43
    sget-object v0, Lcom/sonyericsson/album/idd/IddCinemaContentType;->UNKNOWN:Lcom/sonyericsson/album/idd/IddCinemaContentType;

    invoke-static {p1, v0}, Lcom/sonyericsson/album/idd/IddCinemaHelper;->toString(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/String;

    move-result-object p1

    iput-object p1, p0, Lcom/sonyericsson/album/idd/IddCinemaPlayEvent;->mContentType:Ljava/lang/String;

    return-object p0
.end method

.method public createProbeDump()Ljava/lang/String;
    .locals 2

    .line 100
    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "\nIDD: start\nIDD: type: CinemaArchivePlayEvent \nIDD: content_type: "

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    iget-object v1, p0, Lcom/sonyericsson/album/idd/IddCinemaPlayEvent;->mContentType:Ljava/lang/String;

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, " \nIDD: from: "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    iget-object v1, p0, Lcom/sonyericsson/album/idd/IddCinemaPlayEvent;->mFrom:Ljava/lang/String;

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, " \nIDD: destination_to_save: "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    iget-object v1, p0, Lcom/sonyericsson/album/idd/IddCinemaPlayEvent;->mDestinationToSave:Lcom/sonyericsson/idd/probe/android/camera/CinemaProArchive$CinemaArchiveCommon$DestinationToSave;

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, " \nIDD: high_refresh_rate_changed: "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    iget-boolean p0, p0, Lcom/sonyericsson/album/idd/IddCinemaPlayEvent;->mIsHighRefreshRate:Z

    invoke-virtual {v0, p0}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    move-result-object p0

    const-string v0, "\nIDD: end"

    invoke-virtual {p0, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method

.method public createProbeEvent()Lcom/google/protobuf/GeneratedMessageLite;
    .locals 4

    .line 77
    :try_start_0
    invoke-static {}, Lcom/sonyericsson/idd/probe/android/camera/CinemaProArchive$CinemaArchiveContentsPlayed;->newBuilder()Lcom/sonyericsson/idd/probe/android/camera/CinemaProArchive$CinemaArchiveContentsPlayed$Builder;

    move-result-object v0

    .line 78
    iget-object v1, p0, Lcom/sonyericsson/album/idd/IddCinemaPlayEvent;->mContentType:Ljava/lang/String;
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    const-string v2, "unknown"

    if-eqz v1, :cond_0

    .line 80
    :try_start_1
    invoke-static {}, Lcom/sonyericsson/album/idd/common/DataSenderManager;->getInstance()Lcom/sonyericsson/album/idd/common/DataSenderManager;

    move-result-object v1

    iget-object v3, p0, Lcom/sonyericsson/album/idd/IddCinemaPlayEvent;->mContentType:Ljava/lang/String;

    invoke-virtual {v1, v3}, Lcom/sonyericsson/album/idd/common/DataSenderManager;->getProbeContentType(Ljava/lang/String;)Lcom/sonyericsson/idd/probe/android/camera/CinemaProArchive$CinemaArchiveCommon$ContentType;

    move-result-object v1

    .line 79
    invoke-virtual {v0, v1}, Lcom/sonyericsson/idd/probe/android/camera/CinemaProArchive$CinemaArchiveContentsPlayed$Builder;->setContentType(Lcom/sonyericsson/idd/probe/android/camera/CinemaProArchive$CinemaArchiveCommon$ContentType;)Lcom/sonyericsson/idd/probe/android/camera/CinemaProArchive$CinemaArchiveContentsPlayed$Builder;

    goto :goto_0

    .line 82
    :cond_0
    invoke-static {}, Lcom/sonyericsson/album/idd/common/DataSenderManager;->getInstance()Lcom/sonyericsson/album/idd/common/DataSenderManager;

    move-result-object v1

    invoke-virtual {v1, v2}, Lcom/sonyericsson/album/idd/common/DataSenderManager;->getProbeContentType(Ljava/lang/String;)Lcom/sonyericsson/idd/probe/android/camera/CinemaProArchive$CinemaArchiveCommon$ContentType;

    move-result-object v1

    invoke-virtual {v0, v1}, Lcom/sonyericsson/idd/probe/android/camera/CinemaProArchive$CinemaArchiveContentsPlayed$Builder;->setContentType(Lcom/sonyericsson/idd/probe/android/camera/CinemaProArchive$CinemaArchiveCommon$ContentType;)Lcom/sonyericsson/idd/probe/android/camera/CinemaProArchive$CinemaArchiveContentsPlayed$Builder;

    .line 85
    :goto_0
    iget-object v1, p0, Lcom/sonyericsson/album/idd/IddCinemaPlayEvent;->mFrom:Ljava/lang/String;

    if-eqz v1, :cond_1

    .line 86
    invoke-direct {p0, v1}, Lcom/sonyericsson/album/idd/IddCinemaPlayEvent;->getProbeLaunchAppName(Ljava/lang/String;)Lcom/sonyericsson/idd/probe/android/camera/CinemaProArchive$CinemaArchiveContentsPlayed$LaunchAppName;

    move-result-object v1

    invoke-virtual {v0, v1}, Lcom/sonyericsson/idd/probe/android/camera/CinemaProArchive$CinemaArchiveContentsPlayed$Builder;->setFrom(Lcom/sonyericsson/idd/probe/android/camera/CinemaProArchive$CinemaArchiveContentsPlayed$LaunchAppName;)Lcom/sonyericsson/idd/probe/android/camera/CinemaProArchive$CinemaArchiveContentsPlayed$Builder;

    goto :goto_1

    .line 88
    :cond_1
    invoke-direct {p0, v2}, Lcom/sonyericsson/album/idd/IddCinemaPlayEvent;->getProbeLaunchAppName(Ljava/lang/String;)Lcom/sonyericsson/idd/probe/android/camera/CinemaProArchive$CinemaArchiveContentsPlayed$LaunchAppName;

    move-result-object v1

    invoke-virtual {v0, v1}, Lcom/sonyericsson/idd/probe/android/camera/CinemaProArchive$CinemaArchiveContentsPlayed$Builder;->setFrom(Lcom/sonyericsson/idd/probe/android/camera/CinemaProArchive$CinemaArchiveContentsPlayed$LaunchAppName;)Lcom/sonyericsson/idd/probe/android/camera/CinemaProArchive$CinemaArchiveContentsPlayed$Builder;

    .line 90
    :goto_1
    iget-object v1, p0, Lcom/sonyericsson/album/idd/IddCinemaPlayEvent;->mDestinationToSave:Lcom/sonyericsson/idd/probe/android/camera/CinemaProArchive$CinemaArchiveCommon$DestinationToSave;

    invoke-virtual {v0, v1}, Lcom/sonyericsson/idd/probe/android/camera/CinemaProArchive$CinemaArchiveContentsPlayed$Builder;->setDestinationToSave(Lcom/sonyericsson/idd/probe/android/camera/CinemaProArchive$CinemaArchiveCommon$DestinationToSave;)Lcom/sonyericsson/idd/probe/android/camera/CinemaProArchive$CinemaArchiveContentsPlayed$Builder;

    .line 91
    iget-boolean p0, p0, Lcom/sonyericsson/album/idd/IddCinemaPlayEvent;->mIsHighRefreshRate:Z

    invoke-virtual {v0, p0}, Lcom/sonyericsson/idd/probe/android/camera/CinemaProArchive$CinemaArchiveContentsPlayed$Builder;->setHighRefreshRateChanged(Z)Lcom/sonyericsson/idd/probe/android/camera/CinemaProArchive$CinemaArchiveContentsPlayed$Builder;

    .line 92
    invoke-virtual {v0}, Lcom/sonyericsson/idd/probe/android/camera/CinemaProArchive$CinemaArchiveContentsPlayed$Builder;->build()Lcom/sonyericsson/idd/probe/android/camera/CinemaProArchive$CinemaArchiveContentsPlayed;

    move-result-object p0
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    return-object p0

    .line 94
    :catchall_0
    invoke-static {}, Lcom/sonyericsson/album/idd/common/DataSenderManager;->getInstance()Lcom/sonyericsson/album/idd/common/DataSenderManager;

    move-result-object p0

    const-string v0, "CinemaArchivePlayEvent build failure!"

    invoke-virtual {p0, v0}, Lcom/sonyericsson/album/idd/common/DataSenderManager;->log(Ljava/lang/String;)V

    .line 95
    invoke-static {}, Lcom/sonyericsson/idd/probe/android/camera/CinemaProArchive$CinemaArchiveContentsPlayed;->newBuilder()Lcom/sonyericsson/idd/probe/android/camera/CinemaProArchive$CinemaArchiveContentsPlayed$Builder;

    move-result-object p0

    invoke-virtual {p0}, Lcom/sonyericsson/idd/probe/android/camera/CinemaProArchive$CinemaArchiveContentsPlayed$Builder;->build()Lcom/sonyericsson/idd/probe/android/camera/CinemaProArchive$CinemaArchiveContentsPlayed;

    move-result-object p0

    return-object p0
.end method

.method public destinationToSave(Lcom/sonymobile/cinemapro/common/util/storage/StorageType;)Lcom/sonyericsson/album/idd/IddCinemaPlayEvent;
    .locals 1

    if-eqz p1, :cond_1

    .line 54
    sget-object v0, Lcom/sonyericsson/album/idd/IddCinemaPlayEvent$1;->$SwitchMap$com$sonymobile$cinemapro$common$util$storage$StorageType:[I

    invoke-virtual {p1}, Lcom/sonymobile/cinemapro/common/util/storage/StorageType;->ordinal()I

    move-result p1

    aget p1, v0, p1

    const/4 v0, 0x1

    if-eq p1, v0, :cond_0

    .line 61
    sget-object p1, Lcom/sonyericsson/idd/probe/android/camera/CinemaProArchive$CinemaArchiveCommon$DestinationToSave;->EMMC:Lcom/sonyericsson/idd/probe/android/camera/CinemaProArchive$CinemaArchiveCommon$DestinationToSave;

    iput-object p1, p0, Lcom/sonyericsson/album/idd/IddCinemaPlayEvent;->mDestinationToSave:Lcom/sonyericsson/idd/probe/android/camera/CinemaProArchive$CinemaArchiveCommon$DestinationToSave;

    goto :goto_0

    .line 56
    :cond_0
    sget-object p1, Lcom/sonyericsson/idd/probe/android/camera/CinemaProArchive$CinemaArchiveCommon$DestinationToSave;->SDCARD:Lcom/sonyericsson/idd/probe/android/camera/CinemaProArchive$CinemaArchiveCommon$DestinationToSave;

    iput-object p1, p0, Lcom/sonyericsson/album/idd/IddCinemaPlayEvent;->mDestinationToSave:Lcom/sonyericsson/idd/probe/android/camera/CinemaProArchive$CinemaArchiveCommon$DestinationToSave;

    :cond_1
    :goto_0
    return-object p0
.end method

.method public from(Lcom/sonyericsson/album/idd/IddCinemaLaunchAppName;)Lcom/sonyericsson/album/idd/IddCinemaPlayEvent;
    .locals 1

    .line 48
    sget-object v0, Lcom/sonyericsson/album/idd/IddCinemaLaunchAppName;->UNKNOWN:Lcom/sonyericsson/album/idd/IddCinemaLaunchAppName;

    invoke-static {p1, v0}, Lcom/sonyericsson/album/idd/IddCinemaHelper;->toString(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/String;

    move-result-object p1

    iput-object p1, p0, Lcom/sonyericsson/album/idd/IddCinemaPlayEvent;->mFrom:Ljava/lang/String;

    return-object p0
.end method

.method public setIsHighRefreshRateChanged(Z)Lcom/sonyericsson/album/idd/IddCinemaPlayEvent;
    .locals 0

    .line 70
    iput-boolean p1, p0, Lcom/sonyericsson/album/idd/IddCinemaPlayEvent;->mIsHighRefreshRate:Z

    return-object p0
.end method

.method public trackEvent()V
    .locals 3

    .line 110
    invoke-static {}, Lcom/sonyericsson/album/idd/common/DataSenderManager;->getInstance()Lcom/sonyericsson/album/idd/common/DataSenderManager;

    move-result-object v0

    new-instance v1, Lcom/sonyericsson/album/idd/common/IddEvent;

    .line 111
    invoke-virtual {p0}, Lcom/sonyericsson/album/idd/IddCinemaPlayEvent;->createProbeEvent()Lcom/google/protobuf/GeneratedMessageLite;

    move-result-object v2

    invoke-virtual {p0}, Lcom/sonyericsson/album/idd/IddCinemaPlayEvent;->createProbeDump()Ljava/lang/String;

    move-result-object p0

    invoke-direct {v1, v2, p0}, Lcom/sonyericsson/album/idd/common/IddEvent;-><init>(Lcom/google/protobuf/GeneratedMessageLite;Ljava/lang/String;)V

    invoke-virtual {v0, v1}, Lcom/sonyericsson/album/idd/common/DataSenderManager;->sendEvent(Lcom/sonyericsson/album/idd/common/IddEvent;)V

    return-void
.end method
