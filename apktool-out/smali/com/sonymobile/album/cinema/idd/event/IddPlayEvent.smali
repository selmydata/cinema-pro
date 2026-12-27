.class public Lcom/sonymobile/album/cinema/idd/event/IddPlayEvent;
.super Ljava/lang/Object;
.source "IddPlayEvent.java"


# static fields
.field private static final EMPTY_STRING:Ljava/lang/String; = ""

.field private static final EVENT_NAME:Ljava/lang/String; = "CinemaArchivePlayEvent"


# instance fields
.field private mContentType:Ljava/lang/String;

.field private mDestinationToSave:Lcom/sonyericsson/idd/probe/android/camera/CinemaProArchive$CinemaArchiveCommon$DestinationToSave;


# direct methods
.method public constructor <init>(Lcom/sonymobile/cinemapro/common/util/idd/value/IddContentType;)V
    .locals 1

    .line 31
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 32
    sget-object v0, Lcom/sonymobile/cinemapro/common/util/idd/value/IddContentType;->UNKNOWN:Lcom/sonymobile/cinemapro/common/util/idd/value/IddContentType;

    invoke-static {p1, v0}, Lcom/sonymobile/cinemapro/common/util/idd/value/IddValues;->toString(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/String;

    move-result-object p1

    iput-object p1, p0, Lcom/sonymobile/album/cinema/idd/event/IddPlayEvent;->mContentType:Ljava/lang/String;

    .line 33
    sget-object p1, Lcom/sonyericsson/idd/probe/android/camera/CinemaProArchive$CinemaArchiveCommon$DestinationToSave;->EMMC:Lcom/sonyericsson/idd/probe/android/camera/CinemaProArchive$CinemaArchiveCommon$DestinationToSave;

    iput-object p1, p0, Lcom/sonymobile/album/cinema/idd/event/IddPlayEvent;->mDestinationToSave:Lcom/sonyericsson/idd/probe/android/camera/CinemaProArchive$CinemaArchiveCommon$DestinationToSave;

    return-void
.end method

.method public static create()Lcom/sonymobile/album/cinema/idd/event/IddPlayEvent;
    .locals 2

    .line 28
    new-instance v0, Lcom/sonymobile/album/cinema/idd/event/IddPlayEvent;

    const/4 v1, 0x0

    invoke-direct {v0, v1}, Lcom/sonymobile/album/cinema/idd/event/IddPlayEvent;-><init>(Lcom/sonymobile/cinemapro/common/util/idd/value/IddContentType;)V

    return-object v0
.end method


# virtual methods
.method public contentType(Lcom/sonymobile/cinemapro/common/util/idd/value/IddContentType;)Lcom/sonymobile/album/cinema/idd/event/IddPlayEvent;
    .locals 1

    .line 37
    sget-object v0, Lcom/sonymobile/cinemapro/common/util/idd/value/IddContentType;->UNKNOWN:Lcom/sonymobile/cinemapro/common/util/idd/value/IddContentType;

    invoke-static {p1, v0}, Lcom/sonymobile/cinemapro/common/util/idd/value/IddValues;->toString(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/String;

    move-result-object p1

    iput-object p1, p0, Lcom/sonymobile/album/cinema/idd/event/IddPlayEvent;->mContentType:Ljava/lang/String;

    return-object p0
.end method

.method public createProbeDump()Ljava/lang/String;
    .locals 2

    .line 78
    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "\nIDD: start\nIDD: type: CinemaArchivePlayEvent \nIDD: content_type: "

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    iget-object v1, p0, Lcom/sonymobile/album/cinema/idd/event/IddPlayEvent;->mContentType:Ljava/lang/String;

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, " \nIDD: from:  \nIDD: destination_to_save: "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    iget-object p0, p0, Lcom/sonymobile/album/cinema/idd/event/IddPlayEvent;->mDestinationToSave:Lcom/sonyericsson/idd/probe/android/camera/CinemaProArchive$CinemaArchiveCommon$DestinationToSave;

    .line 82
    invoke-virtual {p0}, Lcom/sonyericsson/idd/probe/android/camera/CinemaProArchive$CinemaArchiveCommon$DestinationToSave;->toString()Ljava/lang/String;

    move-result-object p0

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

    .line 61
    :try_start_0
    invoke-static {}, Lcom/sonyericsson/idd/probe/android/camera/CinemaProArchive$CinemaArchiveContentsPlayed;->newBuilder()Lcom/sonyericsson/idd/probe/android/camera/CinemaProArchive$CinemaArchiveContentsPlayed$Builder;

    move-result-object v0

    .line 62
    iget-object v1, p0, Lcom/sonymobile/album/cinema/idd/event/IddPlayEvent;->mContentType:Ljava/lang/String;

    if-eqz v1, :cond_0

    .line 63
    invoke-static {v1}, Lcom/sonymobile/album/cinema/common/idd/IddManager;->getProbeContentType(Ljava/lang/String;)Lcom/sonyericsson/idd/probe/android/camera/CinemaProArchive$CinemaArchiveCommon$ContentType;

    move-result-object v1

    invoke-virtual {v0, v1}, Lcom/sonyericsson/idd/probe/android/camera/CinemaProArchive$CinemaArchiveContentsPlayed$Builder;->setContentType(Lcom/sonyericsson/idd/probe/android/camera/CinemaProArchive$CinemaArchiveCommon$ContentType;)Lcom/sonyericsson/idd/probe/android/camera/CinemaProArchive$CinemaArchiveContentsPlayed$Builder;

    goto :goto_0

    .line 65
    :cond_0
    const-string v1, "unknown"

    invoke-static {v1}, Lcom/sonymobile/album/cinema/common/idd/IddManager;->getProbeContentType(Ljava/lang/String;)Lcom/sonyericsson/idd/probe/android/camera/CinemaProArchive$CinemaArchiveCommon$ContentType;

    move-result-object v1

    invoke-virtual {v0, v1}, Lcom/sonyericsson/idd/probe/android/camera/CinemaProArchive$CinemaArchiveContentsPlayed$Builder;->setContentType(Lcom/sonyericsson/idd/probe/android/camera/CinemaProArchive$CinemaArchiveCommon$ContentType;)Lcom/sonyericsson/idd/probe/android/camera/CinemaProArchive$CinemaArchiveContentsPlayed$Builder;

    .line 67
    :goto_0
    sget-object v1, Lcom/sonyericsson/idd/probe/android/camera/CinemaProArchive$CinemaArchiveContentsPlayed$LaunchAppName;->CINEMA:Lcom/sonyericsson/idd/probe/android/camera/CinemaProArchive$CinemaArchiveContentsPlayed$LaunchAppName;

    invoke-virtual {v0, v1}, Lcom/sonyericsson/idd/probe/android/camera/CinemaProArchive$CinemaArchiveContentsPlayed$Builder;->setFrom(Lcom/sonyericsson/idd/probe/android/camera/CinemaProArchive$CinemaArchiveContentsPlayed$LaunchAppName;)Lcom/sonyericsson/idd/probe/android/camera/CinemaProArchive$CinemaArchiveContentsPlayed$Builder;

    .line 68
    iget-object p0, p0, Lcom/sonymobile/album/cinema/idd/event/IddPlayEvent;->mDestinationToSave:Lcom/sonyericsson/idd/probe/android/camera/CinemaProArchive$CinemaArchiveCommon$DestinationToSave;

    invoke-virtual {v0, p0}, Lcom/sonyericsson/idd/probe/android/camera/CinemaProArchive$CinemaArchiveContentsPlayed$Builder;->setDestinationToSave(Lcom/sonyericsson/idd/probe/android/camera/CinemaProArchive$CinemaArchiveCommon$DestinationToSave;)Lcom/sonyericsson/idd/probe/android/camera/CinemaProArchive$CinemaArchiveContentsPlayed$Builder;

    .line 70
    invoke-virtual {v0}, Lcom/sonyericsson/idd/probe/android/camera/CinemaProArchive$CinemaArchiveContentsPlayed$Builder;->build()Lcom/sonyericsson/idd/probe/android/camera/CinemaProArchive$CinemaArchiveContentsPlayed;

    move-result-object p0
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    return-object p0

    .line 72
    :catchall_0
    const-string p0, "CinemaArchivePlayEvent build failure!"

    invoke-static {p0}, Lcom/sonymobile/album/cinema/common/idd/IddManager;->log(Ljava/lang/String;)V

    .line 73
    invoke-static {}, Lcom/sonyericsson/idd/probe/android/camera/CinemaProArchive$CinemaArchiveContentsPlayed;->newBuilder()Lcom/sonyericsson/idd/probe/android/camera/CinemaProArchive$CinemaArchiveContentsPlayed$Builder;

    move-result-object p0

    invoke-virtual {p0}, Lcom/sonyericsson/idd/probe/android/camera/CinemaProArchive$CinemaArchiveContentsPlayed$Builder;->build()Lcom/sonyericsson/idd/probe/android/camera/CinemaProArchive$CinemaArchiveContentsPlayed;

    move-result-object p0

    return-object p0
.end method

.method public destinationToSave(Lcom/sonymobile/cinemapro/common/util/storage/StorageType;)Lcom/sonymobile/album/cinema/idd/event/IddPlayEvent;
    .locals 1

    if-eqz p1, :cond_1

    .line 43
    sget-object v0, Lcom/sonymobile/album/cinema/idd/event/IddPlayEvent$1;->$SwitchMap$com$sonymobile$cinemapro$common$util$storage$StorageType:[I

    invoke-virtual {p1}, Lcom/sonymobile/cinemapro/common/util/storage/StorageType;->ordinal()I

    move-result p1

    aget p1, v0, p1

    const/4 v0, 0x1

    if-eq p1, v0, :cond_0

    .line 50
    sget-object p1, Lcom/sonyericsson/idd/probe/android/camera/CinemaProArchive$CinemaArchiveCommon$DestinationToSave;->EMMC:Lcom/sonyericsson/idd/probe/android/camera/CinemaProArchive$CinemaArchiveCommon$DestinationToSave;

    iput-object p1, p0, Lcom/sonymobile/album/cinema/idd/event/IddPlayEvent;->mDestinationToSave:Lcom/sonyericsson/idd/probe/android/camera/CinemaProArchive$CinemaArchiveCommon$DestinationToSave;

    goto :goto_0

    .line 45
    :cond_0
    sget-object p1, Lcom/sonyericsson/idd/probe/android/camera/CinemaProArchive$CinemaArchiveCommon$DestinationToSave;->SDCARD:Lcom/sonyericsson/idd/probe/android/camera/CinemaProArchive$CinemaArchiveCommon$DestinationToSave;

    iput-object p1, p0, Lcom/sonymobile/album/cinema/idd/event/IddPlayEvent;->mDestinationToSave:Lcom/sonyericsson/idd/probe/android/camera/CinemaProArchive$CinemaArchiveCommon$DestinationToSave;

    :cond_1
    :goto_0
    return-object p0
.end method

.method public send()V
    .locals 2

    .line 87
    new-instance v0, Lcom/sonymobile/album/cinema/common/idd/IddEvent;

    invoke-virtual {p0}, Lcom/sonymobile/album/cinema/idd/event/IddPlayEvent;->createProbeEvent()Lcom/google/protobuf/GeneratedMessageLite;

    move-result-object v1

    invoke-virtual {p0}, Lcom/sonymobile/album/cinema/idd/event/IddPlayEvent;->createProbeDump()Ljava/lang/String;

    move-result-object p0

    invoke-direct {v0, v1, p0}, Lcom/sonymobile/album/cinema/common/idd/IddEvent;-><init>(Lcom/google/protobuf/GeneratedMessageLite;Ljava/lang/String;)V

    invoke-static {v0}, Lcom/sonymobile/album/cinema/common/idd/IddManager;->send(Lcom/sonymobile/album/cinema/common/idd/IddEvent;)V

    return-void
.end method
