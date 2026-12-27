.class public Lcom/sonymobile/album/cinema/idd/event/IddPlayerClosedEvent;
.super Ljava/lang/Object;
.source "IddPlayerClosedEvent.java"


# static fields
.field private static final EVENT_NAME:Ljava/lang/String; = "CinemaArchivePlayerClosed"


# instance fields
.field private mClosedBy:Lcom/sonyericsson/idd/probe/android/camera/CinemaProArchive$CinemaArchivePlayerClosed$ClosedBy;

.field private mContentType:Ljava/lang/String;


# direct methods
.method public constructor <init>(Lcom/sonymobile/cinemapro/common/util/idd/value/IddContentType;Ljava/lang/String;)V
    .locals 0

    .line 34
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 35
    sget-object p2, Lcom/sonymobile/cinemapro/common/util/idd/value/IddContentType;->UNKNOWN:Lcom/sonymobile/cinemapro/common/util/idd/value/IddContentType;

    invoke-static {p1, p2}, Lcom/sonymobile/cinemapro/common/util/idd/value/IddValues;->toString(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/String;

    move-result-object p1

    iput-object p1, p0, Lcom/sonymobile/album/cinema/idd/event/IddPlayerClosedEvent;->mContentType:Ljava/lang/String;

    .line 36
    sget-object p1, Lcom/sonyericsson/idd/probe/android/camera/CinemaProArchive$CinemaArchivePlayerClosed$ClosedBy;->BACK_KEY:Lcom/sonyericsson/idd/probe/android/camera/CinemaProArchive$CinemaArchivePlayerClosed$ClosedBy;

    iput-object p1, p0, Lcom/sonymobile/album/cinema/idd/event/IddPlayerClosedEvent;->mClosedBy:Lcom/sonyericsson/idd/probe/android/camera/CinemaProArchive$CinemaArchivePlayerClosed$ClosedBy;

    return-void
.end method

.method public static create()Lcom/sonymobile/album/cinema/idd/event/IddPlayerClosedEvent;
    .locals 2

    .line 31
    new-instance v0, Lcom/sonymobile/album/cinema/idd/event/IddPlayerClosedEvent;

    const/4 v1, 0x0

    invoke-direct {v0, v1, v1}, Lcom/sonymobile/album/cinema/idd/event/IddPlayerClosedEvent;-><init>(Lcom/sonymobile/cinemapro/common/util/idd/value/IddContentType;Ljava/lang/String;)V

    return-object v0
.end method


# virtual methods
.method public closedBy(Lcom/sonymobile/cinemapro/common/util/idd/IddUtilCommon$ClosedBy;)Lcom/sonymobile/album/cinema/idd/event/IddPlayerClosedEvent;
    .locals 1

    if-eqz p1, :cond_1

    .line 46
    sget-object v0, Lcom/sonymobile/album/cinema/idd/event/IddPlayerClosedEvent$1;->$SwitchMap$com$sonymobile$cinemapro$common$util$idd$IddUtilCommon$ClosedBy:[I

    invoke-virtual {p1}, Lcom/sonymobile/cinemapro/common/util/idd/IddUtilCommon$ClosedBy;->ordinal()I

    move-result p1

    aget p1, v0, p1

    const/4 v0, 0x1

    if-eq p1, v0, :cond_0

    .line 52
    sget-object p1, Lcom/sonyericsson/idd/probe/android/camera/CinemaProArchive$CinemaArchivePlayerClosed$ClosedBy;->BACK_KEY:Lcom/sonyericsson/idd/probe/android/camera/CinemaProArchive$CinemaArchivePlayerClosed$ClosedBy;

    iput-object p1, p0, Lcom/sonymobile/album/cinema/idd/event/IddPlayerClosedEvent;->mClosedBy:Lcom/sonyericsson/idd/probe/android/camera/CinemaProArchive$CinemaArchivePlayerClosed$ClosedBy;

    goto :goto_0

    .line 48
    :cond_0
    sget-object p1, Lcom/sonyericsson/idd/probe/android/camera/CinemaProArchive$CinemaArchivePlayerClosed$ClosedBy;->SWIPE:Lcom/sonyericsson/idd/probe/android/camera/CinemaProArchive$CinemaArchivePlayerClosed$ClosedBy;

    iput-object p1, p0, Lcom/sonymobile/album/cinema/idd/event/IddPlayerClosedEvent;->mClosedBy:Lcom/sonyericsson/idd/probe/android/camera/CinemaProArchive$CinemaArchivePlayerClosed$ClosedBy;

    goto :goto_0

    .line 56
    :cond_1
    sget-object p1, Lcom/sonyericsson/idd/probe/android/camera/CinemaProArchive$CinemaArchivePlayerClosed$ClosedBy;->BACK_KEY:Lcom/sonyericsson/idd/probe/android/camera/CinemaProArchive$CinemaArchivePlayerClosed$ClosedBy;

    iput-object p1, p0, Lcom/sonymobile/album/cinema/idd/event/IddPlayerClosedEvent;->mClosedBy:Lcom/sonyericsson/idd/probe/android/camera/CinemaProArchive$CinemaArchivePlayerClosed$ClosedBy;

    :goto_0
    return-object p0
.end method

.method public contentType(Lcom/sonymobile/cinemapro/common/util/idd/value/IddContentType;)Lcom/sonymobile/album/cinema/idd/event/IddPlayerClosedEvent;
    .locals 1

    .line 40
    sget-object v0, Lcom/sonymobile/cinemapro/common/util/idd/value/IddContentType;->UNKNOWN:Lcom/sonymobile/cinemapro/common/util/idd/value/IddContentType;

    invoke-static {p1, v0}, Lcom/sonymobile/cinemapro/common/util/idd/value/IddValues;->toString(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/String;

    move-result-object p1

    iput-object p1, p0, Lcom/sonymobile/album/cinema/idd/event/IddPlayerClosedEvent;->mContentType:Ljava/lang/String;

    return-object p0
.end method

.method public createProbeDump()Ljava/lang/String;
    .locals 2

    .line 79
    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "\nIDD: start\nIDD: type: CinemaArchivePlayerClosed \nIDD: content_type: "

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    iget-object v1, p0, Lcom/sonymobile/album/cinema/idd/event/IddPlayerClosedEvent;->mContentType:Ljava/lang/String;

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, " \nIDD: closed_by: "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    iget-object p0, p0, Lcom/sonymobile/album/cinema/idd/event/IddPlayerClosedEvent;->mClosedBy:Lcom/sonyericsson/idd/probe/android/camera/CinemaProArchive$CinemaArchivePlayerClosed$ClosedBy;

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

    .line 64
    :try_start_0
    invoke-static {}, Lcom/sonyericsson/idd/probe/android/camera/CinemaProArchive$CinemaArchivePlayerClosed;->newBuilder()Lcom/sonyericsson/idd/probe/android/camera/CinemaProArchive$CinemaArchivePlayerClosed$Builder;

    move-result-object v0

    .line 65
    iget-object v1, p0, Lcom/sonymobile/album/cinema/idd/event/IddPlayerClosedEvent;->mContentType:Ljava/lang/String;

    if-eqz v1, :cond_0

    .line 66
    invoke-static {v1}, Lcom/sonymobile/album/cinema/common/idd/IddManager;->getProbeContentType(Ljava/lang/String;)Lcom/sonyericsson/idd/probe/android/camera/CinemaProArchive$CinemaArchiveCommon$ContentType;

    move-result-object v1

    invoke-virtual {v0, v1}, Lcom/sonyericsson/idd/probe/android/camera/CinemaProArchive$CinemaArchivePlayerClosed$Builder;->setContentType(Lcom/sonyericsson/idd/probe/android/camera/CinemaProArchive$CinemaArchiveCommon$ContentType;)Lcom/sonyericsson/idd/probe/android/camera/CinemaProArchive$CinemaArchivePlayerClosed$Builder;

    goto :goto_0

    .line 68
    :cond_0
    const-string v1, "unknown"

    invoke-static {v1}, Lcom/sonymobile/album/cinema/common/idd/IddManager;->getProbeContentType(Ljava/lang/String;)Lcom/sonyericsson/idd/probe/android/camera/CinemaProArchive$CinemaArchiveCommon$ContentType;

    move-result-object v1

    invoke-virtual {v0, v1}, Lcom/sonyericsson/idd/probe/android/camera/CinemaProArchive$CinemaArchivePlayerClosed$Builder;->setContentType(Lcom/sonyericsson/idd/probe/android/camera/CinemaProArchive$CinemaArchiveCommon$ContentType;)Lcom/sonyericsson/idd/probe/android/camera/CinemaProArchive$CinemaArchivePlayerClosed$Builder;

    .line 70
    :goto_0
    iget-object p0, p0, Lcom/sonymobile/album/cinema/idd/event/IddPlayerClosedEvent;->mClosedBy:Lcom/sonyericsson/idd/probe/android/camera/CinemaProArchive$CinemaArchivePlayerClosed$ClosedBy;

    invoke-virtual {v0, p0}, Lcom/sonyericsson/idd/probe/android/camera/CinemaProArchive$CinemaArchivePlayerClosed$Builder;->setClosedBy(Lcom/sonyericsson/idd/probe/android/camera/CinemaProArchive$CinemaArchivePlayerClosed$ClosedBy;)Lcom/sonyericsson/idd/probe/android/camera/CinemaProArchive$CinemaArchivePlayerClosed$Builder;

    .line 71
    invoke-virtual {v0}, Lcom/sonyericsson/idd/probe/android/camera/CinemaProArchive$CinemaArchivePlayerClosed$Builder;->build()Lcom/sonyericsson/idd/probe/android/camera/CinemaProArchive$CinemaArchivePlayerClosed;

    move-result-object p0
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    return-object p0

    .line 73
    :catchall_0
    const-string p0, "CinemaArchivePlayerClosed build failure!"

    invoke-static {p0}, Lcom/sonymobile/album/cinema/common/idd/IddManager;->log(Ljava/lang/String;)V

    .line 74
    invoke-static {}, Lcom/sonyericsson/idd/probe/android/camera/CinemaProArchive$CinemaArchivePlayerClosed;->newBuilder()Lcom/sonyericsson/idd/probe/android/camera/CinemaProArchive$CinemaArchivePlayerClosed$Builder;

    move-result-object p0

    invoke-virtual {p0}, Lcom/sonyericsson/idd/probe/android/camera/CinemaProArchive$CinemaArchivePlayerClosed$Builder;->build()Lcom/sonyericsson/idd/probe/android/camera/CinemaProArchive$CinemaArchivePlayerClosed;

    move-result-object p0

    return-object p0
.end method

.method public send()V
    .locals 2

    .line 87
    new-instance v0, Lcom/sonymobile/album/cinema/common/idd/IddEvent;

    invoke-virtual {p0}, Lcom/sonymobile/album/cinema/idd/event/IddPlayerClosedEvent;->createProbeEvent()Lcom/google/protobuf/GeneratedMessageLite;

    move-result-object v1

    invoke-virtual {p0}, Lcom/sonymobile/album/cinema/idd/event/IddPlayerClosedEvent;->createProbeDump()Ljava/lang/String;

    move-result-object p0

    invoke-direct {v0, v1, p0}, Lcom/sonymobile/album/cinema/common/idd/IddEvent;-><init>(Lcom/google/protobuf/GeneratedMessageLite;Ljava/lang/String;)V

    invoke-static {v0}, Lcom/sonymobile/album/cinema/common/idd/IddManager;->send(Lcom/sonymobile/album/cinema/common/idd/IddEvent;)V

    return-void
.end method
