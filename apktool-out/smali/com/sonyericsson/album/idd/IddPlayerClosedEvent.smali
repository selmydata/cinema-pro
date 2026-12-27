.class public Lcom/sonyericsson/album/idd/IddPlayerClosedEvent;
.super Ljava/lang/Object;
.source "IddPlayerClosedEvent.java"


# static fields
.field private static final EVENT_NAME:Ljava/lang/String; = "CinemaArchivePlayerClosed"


# instance fields
.field private mClosedBy:Lcom/sonyericsson/idd/probe/android/camera/CinemaProArchive$CinemaArchivePlayerClosed$ClosedBy;

.field private mContentType:Ljava/lang/String;


# direct methods
.method public constructor <init>(Lcom/sonyericsson/album/idd/IddCinemaContentType;Ljava/lang/String;)V
    .locals 0

    .line 33
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 34
    sget-object p2, Lcom/sonyericsson/album/idd/IddCinemaContentType;->UNKNOWN:Lcom/sonyericsson/album/idd/IddCinemaContentType;

    invoke-static {p1, p2}, Lcom/sonyericsson/album/idd/IddCinemaHelper;->toString(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/String;

    move-result-object p1

    iput-object p1, p0, Lcom/sonyericsson/album/idd/IddPlayerClosedEvent;->mContentType:Ljava/lang/String;

    .line 35
    sget-object p1, Lcom/sonyericsson/idd/probe/android/camera/CinemaProArchive$CinemaArchivePlayerClosed$ClosedBy;->BACK_KEY:Lcom/sonyericsson/idd/probe/android/camera/CinemaProArchive$CinemaArchivePlayerClosed$ClosedBy;

    iput-object p1, p0, Lcom/sonyericsson/album/idd/IddPlayerClosedEvent;->mClosedBy:Lcom/sonyericsson/idd/probe/android/camera/CinemaProArchive$CinemaArchivePlayerClosed$ClosedBy;

    return-void
.end method

.method public static create()Lcom/sonyericsson/album/idd/IddPlayerClosedEvent;
    .locals 2

    .line 29
    new-instance v0, Lcom/sonyericsson/album/idd/IddPlayerClosedEvent;

    const/4 v1, 0x0

    invoke-direct {v0, v1, v1}, Lcom/sonyericsson/album/idd/IddPlayerClosedEvent;-><init>(Lcom/sonyericsson/album/idd/IddCinemaContentType;Ljava/lang/String;)V

    return-object v0
.end method


# virtual methods
.method public closedBy(Lcom/sonymobile/cinemapro/common/util/idd/IddUtilCommon$ClosedBy;)Lcom/sonyericsson/album/idd/IddPlayerClosedEvent;
    .locals 1

    if-eqz p1, :cond_1

    .line 45
    sget-object v0, Lcom/sonyericsson/album/idd/IddPlayerClosedEvent$1;->$SwitchMap$com$sonymobile$cinemapro$common$util$idd$IddUtilCommon$ClosedBy:[I

    invoke-virtual {p1}, Lcom/sonymobile/cinemapro/common/util/idd/IddUtilCommon$ClosedBy;->ordinal()I

    move-result p1

    aget p1, v0, p1

    const/4 v0, 0x1

    if-eq p1, v0, :cond_0

    .line 51
    sget-object p1, Lcom/sonyericsson/idd/probe/android/camera/CinemaProArchive$CinemaArchivePlayerClosed$ClosedBy;->BACK_KEY:Lcom/sonyericsson/idd/probe/android/camera/CinemaProArchive$CinemaArchivePlayerClosed$ClosedBy;

    iput-object p1, p0, Lcom/sonyericsson/album/idd/IddPlayerClosedEvent;->mClosedBy:Lcom/sonyericsson/idd/probe/android/camera/CinemaProArchive$CinemaArchivePlayerClosed$ClosedBy;

    goto :goto_0

    .line 47
    :cond_0
    sget-object p1, Lcom/sonyericsson/idd/probe/android/camera/CinemaProArchive$CinemaArchivePlayerClosed$ClosedBy;->SWIPE:Lcom/sonyericsson/idd/probe/android/camera/CinemaProArchive$CinemaArchivePlayerClosed$ClosedBy;

    iput-object p1, p0, Lcom/sonyericsson/album/idd/IddPlayerClosedEvent;->mClosedBy:Lcom/sonyericsson/idd/probe/android/camera/CinemaProArchive$CinemaArchivePlayerClosed$ClosedBy;

    goto :goto_0

    .line 55
    :cond_1
    sget-object p1, Lcom/sonyericsson/idd/probe/android/camera/CinemaProArchive$CinemaArchivePlayerClosed$ClosedBy;->BACK_KEY:Lcom/sonyericsson/idd/probe/android/camera/CinemaProArchive$CinemaArchivePlayerClosed$ClosedBy;

    iput-object p1, p0, Lcom/sonyericsson/album/idd/IddPlayerClosedEvent;->mClosedBy:Lcom/sonyericsson/idd/probe/android/camera/CinemaProArchive$CinemaArchivePlayerClosed$ClosedBy;

    :goto_0
    return-object p0
.end method

.method public contentType(Lcom/sonyericsson/album/idd/IddCinemaContentType;)Lcom/sonyericsson/album/idd/IddPlayerClosedEvent;
    .locals 1

    .line 39
    sget-object v0, Lcom/sonyericsson/album/idd/IddCinemaContentType;->UNKNOWN:Lcom/sonyericsson/album/idd/IddCinemaContentType;

    invoke-static {p1, v0}, Lcom/sonyericsson/album/idd/IddCinemaHelper;->toString(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/String;

    move-result-object p1

    iput-object p1, p0, Lcom/sonyericsson/album/idd/IddPlayerClosedEvent;->mContentType:Ljava/lang/String;

    return-object p0
.end method

.method public createProbeDump()Ljava/lang/String;
    .locals 2

    .line 81
    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "\nIDD: start\nIDD: type: CinemaArchivePlayerClosed \nIDD: content_type: "

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    iget-object v1, p0, Lcom/sonyericsson/album/idd/IddPlayerClosedEvent;->mContentType:Ljava/lang/String;

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, " \nIDD: closed_by: "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    iget-object p0, p0, Lcom/sonyericsson/album/idd/IddPlayerClosedEvent;->mClosedBy:Lcom/sonyericsson/idd/probe/android/camera/CinemaProArchive$CinemaArchivePlayerClosed$ClosedBy;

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
    .locals 3

    .line 63
    :try_start_0
    invoke-static {}, Lcom/sonyericsson/idd/probe/android/camera/CinemaProArchive$CinemaArchivePlayerClosed;->newBuilder()Lcom/sonyericsson/idd/probe/android/camera/CinemaProArchive$CinemaArchivePlayerClosed$Builder;

    move-result-object v0

    .line 64
    iget-object v1, p0, Lcom/sonyericsson/album/idd/IddPlayerClosedEvent;->mContentType:Ljava/lang/String;

    if-eqz v1, :cond_0

    .line 66
    invoke-static {}, Lcom/sonyericsson/album/idd/common/DataSenderManager;->getInstance()Lcom/sonyericsson/album/idd/common/DataSenderManager;

    move-result-object v1

    iget-object v2, p0, Lcom/sonyericsson/album/idd/IddPlayerClosedEvent;->mContentType:Ljava/lang/String;

    invoke-virtual {v1, v2}, Lcom/sonyericsson/album/idd/common/DataSenderManager;->getProbeContentType(Ljava/lang/String;)Lcom/sonyericsson/idd/probe/android/camera/CinemaProArchive$CinemaArchiveCommon$ContentType;

    move-result-object v1

    .line 65
    invoke-virtual {v0, v1}, Lcom/sonyericsson/idd/probe/android/camera/CinemaProArchive$CinemaArchivePlayerClosed$Builder;->setContentType(Lcom/sonyericsson/idd/probe/android/camera/CinemaProArchive$CinemaArchiveCommon$ContentType;)Lcom/sonyericsson/idd/probe/android/camera/CinemaProArchive$CinemaArchivePlayerClosed$Builder;

    goto :goto_0

    .line 68
    :cond_0
    invoke-static {}, Lcom/sonyericsson/album/idd/common/DataSenderManager;->getInstance()Lcom/sonyericsson/album/idd/common/DataSenderManager;

    move-result-object v1

    const-string v2, "unknown"

    invoke-virtual {v1, v2}, Lcom/sonyericsson/album/idd/common/DataSenderManager;->getProbeContentType(Ljava/lang/String;)Lcom/sonyericsson/idd/probe/android/camera/CinemaProArchive$CinemaArchiveCommon$ContentType;

    move-result-object v1

    invoke-virtual {v0, v1}, Lcom/sonyericsson/idd/probe/android/camera/CinemaProArchive$CinemaArchivePlayerClosed$Builder;->setContentType(Lcom/sonyericsson/idd/probe/android/camera/CinemaProArchive$CinemaArchiveCommon$ContentType;)Lcom/sonyericsson/idd/probe/android/camera/CinemaProArchive$CinemaArchivePlayerClosed$Builder;

    .line 71
    :goto_0
    iget-object p0, p0, Lcom/sonyericsson/album/idd/IddPlayerClosedEvent;->mClosedBy:Lcom/sonyericsson/idd/probe/android/camera/CinemaProArchive$CinemaArchivePlayerClosed$ClosedBy;

    invoke-virtual {v0, p0}, Lcom/sonyericsson/idd/probe/android/camera/CinemaProArchive$CinemaArchivePlayerClosed$Builder;->setClosedBy(Lcom/sonyericsson/idd/probe/android/camera/CinemaProArchive$CinemaArchivePlayerClosed$ClosedBy;)Lcom/sonyericsson/idd/probe/android/camera/CinemaProArchive$CinemaArchivePlayerClosed$Builder;

    .line 73
    invoke-virtual {v0}, Lcom/sonyericsson/idd/probe/android/camera/CinemaProArchive$CinemaArchivePlayerClosed$Builder;->build()Lcom/sonyericsson/idd/probe/android/camera/CinemaProArchive$CinemaArchivePlayerClosed;

    move-result-object p0
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    return-object p0

    .line 75
    :catchall_0
    invoke-static {}, Lcom/sonyericsson/album/idd/common/DataSenderManager;->getInstance()Lcom/sonyericsson/album/idd/common/DataSenderManager;

    move-result-object p0

    const-string v0, "CinemaArchivePlayerClosed build failure!"

    invoke-virtual {p0, v0}, Lcom/sonyericsson/album/idd/common/DataSenderManager;->log(Ljava/lang/String;)V

    .line 76
    invoke-static {}, Lcom/sonyericsson/idd/probe/android/camera/CinemaProArchive$CinemaArchivePlayerClosed;->newBuilder()Lcom/sonyericsson/idd/probe/android/camera/CinemaProArchive$CinemaArchivePlayerClosed$Builder;

    move-result-object p0

    invoke-virtual {p0}, Lcom/sonyericsson/idd/probe/android/camera/CinemaProArchive$CinemaArchivePlayerClosed$Builder;->build()Lcom/sonyericsson/idd/probe/android/camera/CinemaProArchive$CinemaArchivePlayerClosed;

    move-result-object p0

    return-object p0
.end method

.method public trackEvent()V
    .locals 3

    .line 89
    invoke-static {}, Lcom/sonyericsson/album/idd/common/DataSenderManager;->getInstance()Lcom/sonyericsson/album/idd/common/DataSenderManager;

    move-result-object v0

    new-instance v1, Lcom/sonyericsson/album/idd/common/IddEvent;

    .line 90
    invoke-virtual {p0}, Lcom/sonyericsson/album/idd/IddPlayerClosedEvent;->createProbeEvent()Lcom/google/protobuf/GeneratedMessageLite;

    move-result-object v2

    invoke-virtual {p0}, Lcom/sonyericsson/album/idd/IddPlayerClosedEvent;->createProbeDump()Ljava/lang/String;

    move-result-object p0

    invoke-direct {v1, v2, p0}, Lcom/sonyericsson/album/idd/common/IddEvent;-><init>(Lcom/google/protobuf/GeneratedMessageLite;Ljava/lang/String;)V

    invoke-virtual {v0, v1}, Lcom/sonyericsson/album/idd/common/DataSenderManager;->sendEvent(Lcom/sonyericsson/album/idd/common/IddEvent;)V

    return-void
.end method
