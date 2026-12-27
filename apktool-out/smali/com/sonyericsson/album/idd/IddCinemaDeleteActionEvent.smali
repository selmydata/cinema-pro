.class public Lcom/sonyericsson/album/idd/IddCinemaDeleteActionEvent;
.super Ljava/lang/Object;
.source "IddCinemaDeleteActionEvent.java"


# static fields
.field private static final EMPTY_STRING:Ljava/lang/String; = ""

.field private static final EVENT_NAME:Ljava/lang/String; = "CinemaArchiveDeleteEvent"


# instance fields
.field private mContentType:Ljava/lang/String;

.field private mNumberOfContents:I

.field private mScreenName:Ljava/lang/String;


# direct methods
.method public constructor <init>(Lcom/sonyericsson/album/idd/IddCinemaScreenName;ILcom/sonyericsson/album/idd/IddCinemaContentType;)V
    .locals 1

    .line 32
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 33
    sget-object v0, Lcom/sonyericsson/album/idd/IddCinemaScreenName;->UNKNOWN:Lcom/sonyericsson/album/idd/IddCinemaScreenName;

    invoke-static {p1, v0}, Lcom/sonyericsson/album/idd/IddCinemaHelper;->toString(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/String;

    move-result-object p1

    iput-object p1, p0, Lcom/sonyericsson/album/idd/IddCinemaDeleteActionEvent;->mScreenName:Ljava/lang/String;

    .line 34
    iput p2, p0, Lcom/sonyericsson/album/idd/IddCinemaDeleteActionEvent;->mNumberOfContents:I

    .line 35
    sget-object p1, Lcom/sonyericsson/album/idd/IddCinemaContentType;->UNKNOWN:Lcom/sonyericsson/album/idd/IddCinemaContentType;

    invoke-static {p3, p1}, Lcom/sonyericsson/album/idd/IddCinemaHelper;->toString(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/String;

    move-result-object p1

    iput-object p1, p0, Lcom/sonyericsson/album/idd/IddCinemaDeleteActionEvent;->mContentType:Ljava/lang/String;

    return-void
.end method

.method public static create()Lcom/sonyericsson/album/idd/IddCinemaDeleteActionEvent;
    .locals 3

    .line 28
    new-instance v0, Lcom/sonyericsson/album/idd/IddCinemaDeleteActionEvent;

    const/4 v1, 0x0

    const/4 v2, 0x0

    invoke-direct {v0, v1, v2, v1}, Lcom/sonyericsson/album/idd/IddCinemaDeleteActionEvent;-><init>(Lcom/sonyericsson/album/idd/IddCinemaScreenName;ILcom/sonyericsson/album/idd/IddCinemaContentType;)V

    return-object v0
.end method


# virtual methods
.method public contents(Lcom/sonyericsson/album/idd/IddCinemaContentType;I)Lcom/sonyericsson/album/idd/IddCinemaDeleteActionEvent;
    .locals 1

    .line 45
    sget-object v0, Lcom/sonyericsson/album/idd/IddCinemaContentType;->UNKNOWN:Lcom/sonyericsson/album/idd/IddCinemaContentType;

    invoke-static {p1, v0}, Lcom/sonyericsson/album/idd/IddCinemaHelper;->toString(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/String;

    move-result-object p1

    iput-object p1, p0, Lcom/sonyericsson/album/idd/IddCinemaDeleteActionEvent;->mContentType:Ljava/lang/String;

    .line 46
    iput p2, p0, Lcom/sonyericsson/album/idd/IddCinemaDeleteActionEvent;->mNumberOfContents:I

    return-object p0
.end method

.method public createProbeDump()Ljava/lang/String;
    .locals 2

    .line 76
    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "\nIDD: start\nIDD: type: CinemaArchiveDeleteEvent \nIDD: screen: "

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    iget-object v1, p0, Lcom/sonyericsson/album/idd/IddCinemaDeleteActionEvent;->mScreenName:Ljava/lang/String;

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, " \nIDD: number_of_contents: "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    iget v1, p0, Lcom/sonyericsson/album/idd/IddCinemaDeleteActionEvent;->mNumberOfContents:I

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, " \nIDD: content_type: "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    iget-object p0, p0, Lcom/sonyericsson/album/idd/IddCinemaDeleteActionEvent;->mContentType:Ljava/lang/String;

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
    .locals 4

    .line 53
    :try_start_0
    invoke-static {}, Lcom/sonyericsson/idd/probe/android/camera/CinemaProArchive$CinemaArchiveContentsDeleted;->newBuilder()Lcom/sonyericsson/idd/probe/android/camera/CinemaProArchive$CinemaArchiveContentsDeleted$Builder;

    move-result-object v0

    .line 54
    iget-object v1, p0, Lcom/sonyericsson/album/idd/IddCinemaDeleteActionEvent;->mScreenName:Ljava/lang/String;
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    const-string v2, "unknown"

    if-eqz v1, :cond_0

    .line 55
    :try_start_1
    invoke-static {}, Lcom/sonyericsson/album/idd/common/DataSenderManager;->getInstance()Lcom/sonyericsson/album/idd/common/DataSenderManager;

    move-result-object v1

    iget-object v3, p0, Lcom/sonyericsson/album/idd/IddCinemaDeleteActionEvent;->mScreenName:Ljava/lang/String;

    invoke-virtual {v1, v3}, Lcom/sonyericsson/album/idd/common/DataSenderManager;->getProbeScreenName(Ljava/lang/String;)Lcom/sonyericsson/idd/probe/android/camera/CinemaProArchive$CinemaArchiveCommon$ScreenName;

    move-result-object v1

    invoke-virtual {v0, v1}, Lcom/sonyericsson/idd/probe/android/camera/CinemaProArchive$CinemaArchiveContentsDeleted$Builder;->setScreen(Lcom/sonyericsson/idd/probe/android/camera/CinemaProArchive$CinemaArchiveCommon$ScreenName;)Lcom/sonyericsson/idd/probe/android/camera/CinemaProArchive$CinemaArchiveContentsDeleted$Builder;

    goto :goto_0

    .line 57
    :cond_0
    invoke-static {}, Lcom/sonyericsson/album/idd/common/DataSenderManager;->getInstance()Lcom/sonyericsson/album/idd/common/DataSenderManager;

    move-result-object v1

    invoke-virtual {v1, v2}, Lcom/sonyericsson/album/idd/common/DataSenderManager;->getProbeScreenName(Ljava/lang/String;)Lcom/sonyericsson/idd/probe/android/camera/CinemaProArchive$CinemaArchiveCommon$ScreenName;

    move-result-object v1

    invoke-virtual {v0, v1}, Lcom/sonyericsson/idd/probe/android/camera/CinemaProArchive$CinemaArchiveContentsDeleted$Builder;->setScreen(Lcom/sonyericsson/idd/probe/android/camera/CinemaProArchive$CinemaArchiveCommon$ScreenName;)Lcom/sonyericsson/idd/probe/android/camera/CinemaProArchive$CinemaArchiveContentsDeleted$Builder;

    .line 60
    :goto_0
    iget v1, p0, Lcom/sonyericsson/album/idd/IddCinemaDeleteActionEvent;->mNumberOfContents:I

    invoke-virtual {v0, v1}, Lcom/sonyericsson/idd/probe/android/camera/CinemaProArchive$CinemaArchiveContentsDeleted$Builder;->setNumberOfContents(I)Lcom/sonyericsson/idd/probe/android/camera/CinemaProArchive$CinemaArchiveContentsDeleted$Builder;

    .line 61
    iget-object v1, p0, Lcom/sonyericsson/album/idd/IddCinemaDeleteActionEvent;->mContentType:Ljava/lang/String;

    if-eqz v1, :cond_1

    .line 63
    invoke-static {}, Lcom/sonyericsson/album/idd/common/DataSenderManager;->getInstance()Lcom/sonyericsson/album/idd/common/DataSenderManager;

    move-result-object v1

    iget-object p0, p0, Lcom/sonyericsson/album/idd/IddCinemaDeleteActionEvent;->mContentType:Ljava/lang/String;

    invoke-virtual {v1, p0}, Lcom/sonyericsson/album/idd/common/DataSenderManager;->getProbeContentType(Ljava/lang/String;)Lcom/sonyericsson/idd/probe/android/camera/CinemaProArchive$CinemaArchiveCommon$ContentType;

    move-result-object p0

    .line 62
    invoke-virtual {v0, p0}, Lcom/sonyericsson/idd/probe/android/camera/CinemaProArchive$CinemaArchiveContentsDeleted$Builder;->setContentType(Lcom/sonyericsson/idd/probe/android/camera/CinemaProArchive$CinemaArchiveCommon$ContentType;)Lcom/sonyericsson/idd/probe/android/camera/CinemaProArchive$CinemaArchiveContentsDeleted$Builder;

    goto :goto_1

    .line 65
    :cond_1
    invoke-static {}, Lcom/sonyericsson/album/idd/common/DataSenderManager;->getInstance()Lcom/sonyericsson/album/idd/common/DataSenderManager;

    move-result-object p0

    .line 66
    invoke-static {}, Lcom/sonyericsson/album/idd/common/DataSenderManager;->getInstance()Lcom/sonyericsson/album/idd/common/DataSenderManager;

    .line 65
    invoke-virtual {p0, v2}, Lcom/sonyericsson/album/idd/common/DataSenderManager;->getProbeContentType(Ljava/lang/String;)Lcom/sonyericsson/idd/probe/android/camera/CinemaProArchive$CinemaArchiveCommon$ContentType;

    move-result-object p0

    invoke-virtual {v0, p0}, Lcom/sonyericsson/idd/probe/android/camera/CinemaProArchive$CinemaArchiveContentsDeleted$Builder;->setContentType(Lcom/sonyericsson/idd/probe/android/camera/CinemaProArchive$CinemaArchiveCommon$ContentType;)Lcom/sonyericsson/idd/probe/android/camera/CinemaProArchive$CinemaArchiveContentsDeleted$Builder;

    .line 68
    :goto_1
    invoke-virtual {v0}, Lcom/sonyericsson/idd/probe/android/camera/CinemaProArchive$CinemaArchiveContentsDeleted$Builder;->build()Lcom/sonyericsson/idd/probe/android/camera/CinemaProArchive$CinemaArchiveContentsDeleted;

    move-result-object p0
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    return-object p0

    .line 70
    :catchall_0
    invoke-static {}, Lcom/sonyericsson/album/idd/common/DataSenderManager;->getInstance()Lcom/sonyericsson/album/idd/common/DataSenderManager;

    move-result-object p0

    const-string v0, "CinemaArchiveDeleteEvent build failure!"

    invoke-virtual {p0, v0}, Lcom/sonyericsson/album/idd/common/DataSenderManager;->log(Ljava/lang/String;)V

    .line 71
    invoke-static {}, Lcom/sonyericsson/idd/probe/android/camera/CinemaProArchive$CinemaArchiveContentsDeleted;->newBuilder()Lcom/sonyericsson/idd/probe/android/camera/CinemaProArchive$CinemaArchiveContentsDeleted$Builder;

    move-result-object p0

    invoke-virtual {p0}, Lcom/sonyericsson/idd/probe/android/camera/CinemaProArchive$CinemaArchiveContentsDeleted$Builder;->build()Lcom/sonyericsson/idd/probe/android/camera/CinemaProArchive$CinemaArchiveContentsDeleted;

    move-result-object p0

    return-object p0
.end method

.method public from(Lcom/sonyericsson/album/idd/IddCinemaScreenName;)Lcom/sonyericsson/album/idd/IddCinemaDeleteActionEvent;
    .locals 1

    .line 39
    sget-object v0, Lcom/sonyericsson/album/idd/IddCinemaScreenName;->UNKNOWN:Lcom/sonyericsson/album/idd/IddCinemaScreenName;

    invoke-static {p1, v0}, Lcom/sonyericsson/album/idd/IddCinemaHelper;->toString(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/String;

    move-result-object p1

    iput-object p1, p0, Lcom/sonyericsson/album/idd/IddCinemaDeleteActionEvent;->mScreenName:Ljava/lang/String;

    return-object p0
.end method

.method public trackEvent()V
    .locals 3

    .line 85
    invoke-static {}, Lcom/sonyericsson/album/idd/common/DataSenderManager;->getInstance()Lcom/sonyericsson/album/idd/common/DataSenderManager;

    move-result-object v0

    new-instance v1, Lcom/sonyericsson/album/idd/common/IddEvent;

    .line 86
    invoke-virtual {p0}, Lcom/sonyericsson/album/idd/IddCinemaDeleteActionEvent;->createProbeEvent()Lcom/google/protobuf/GeneratedMessageLite;

    move-result-object v2

    invoke-virtual {p0}, Lcom/sonyericsson/album/idd/IddCinemaDeleteActionEvent;->createProbeDump()Ljava/lang/String;

    move-result-object p0

    invoke-direct {v1, v2, p0}, Lcom/sonyericsson/album/idd/common/IddEvent;-><init>(Lcom/google/protobuf/GeneratedMessageLite;Ljava/lang/String;)V

    invoke-virtual {v0, v1}, Lcom/sonyericsson/album/idd/common/DataSenderManager;->sendEvent(Lcom/sonyericsson/album/idd/common/IddEvent;)V

    return-void
.end method
