.class public Lcom/sonymobile/album/cinema/idd/event/IddSendActionEvent;
.super Ljava/lang/Object;
.source "IddSendActionEvent.java"


# static fields
.field private static final EMPTY_STRING:Ljava/lang/String; = ""

.field private static final EVENT_NAME:Ljava/lang/String; = "CinemaArchiveShareEvent"

.field private static final UNKNOWN_PACKAGE:Ljava/lang/String; = "unknown"


# instance fields
.field private mContentType:Ljava/lang/String;

.field private mNumberOfContents:I

.field private mPackageName:Ljava/lang/String;

.field private mScreenName:Ljava/lang/String;


# direct methods
.method public constructor <init>(Lcom/sonymobile/cinemapro/common/util/idd/value/IddScreenName;Ljava/lang/String;Lcom/sonymobile/cinemapro/common/util/idd/value/IddContentType;I)V
    .locals 1

    .line 37
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 38
    sget-object v0, Lcom/sonymobile/cinemapro/common/util/idd/value/IddScreenName;->UNKNOWN:Lcom/sonymobile/cinemapro/common/util/idd/value/IddScreenName;

    invoke-static {p1, v0}, Lcom/sonymobile/cinemapro/common/util/idd/value/IddValues;->toString(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/String;

    move-result-object p1

    iput-object p1, p0, Lcom/sonymobile/album/cinema/idd/event/IddSendActionEvent;->mScreenName:Ljava/lang/String;

    .line 39
    const-string p1, "unknown"

    invoke-static {p2, p1}, Lcom/sonymobile/cinemapro/common/util/idd/value/IddValues;->toString(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/String;

    move-result-object p1

    iput-object p1, p0, Lcom/sonymobile/album/cinema/idd/event/IddSendActionEvent;->mPackageName:Ljava/lang/String;

    .line 40
    sget-object p1, Lcom/sonymobile/cinemapro/common/util/idd/value/IddContentType;->UNKNOWN:Lcom/sonymobile/cinemapro/common/util/idd/value/IddContentType;

    invoke-static {p3, p1}, Lcom/sonymobile/cinemapro/common/util/idd/value/IddValues;->toString(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/String;

    move-result-object p1

    iput-object p1, p0, Lcom/sonymobile/album/cinema/idd/event/IddSendActionEvent;->mContentType:Ljava/lang/String;

    .line 41
    iput p4, p0, Lcom/sonymobile/album/cinema/idd/event/IddSendActionEvent;->mNumberOfContents:I

    return-void
.end method

.method public static create()Lcom/sonymobile/album/cinema/idd/event/IddSendActionEvent;
    .locals 3

    .line 33
    new-instance v0, Lcom/sonymobile/album/cinema/idd/event/IddSendActionEvent;

    const/4 v1, 0x0

    const/4 v2, 0x0

    invoke-direct {v0, v1, v1, v1, v2}, Lcom/sonymobile/album/cinema/idd/event/IddSendActionEvent;-><init>(Lcom/sonymobile/cinemapro/common/util/idd/value/IddScreenName;Ljava/lang/String;Lcom/sonymobile/cinemapro/common/util/idd/value/IddContentType;I)V

    return-object v0
.end method


# virtual methods
.method public contents(Lcom/sonymobile/cinemapro/common/util/idd/value/IddContentType;I)Lcom/sonymobile/album/cinema/idd/event/IddSendActionEvent;
    .locals 1

    .line 55
    sget-object v0, Lcom/sonymobile/cinemapro/common/util/idd/value/IddContentType;->UNKNOWN:Lcom/sonymobile/cinemapro/common/util/idd/value/IddContentType;

    invoke-static {p1, v0}, Lcom/sonymobile/cinemapro/common/util/idd/value/IddValues;->toString(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/String;

    move-result-object p1

    iput-object p1, p0, Lcom/sonymobile/album/cinema/idd/event/IddSendActionEvent;->mContentType:Ljava/lang/String;

    .line 56
    iput p2, p0, Lcom/sonymobile/album/cinema/idd/event/IddSendActionEvent;->mNumberOfContents:I

    return-object p0
.end method

.method public createProbeDump()Ljava/lang/String;
    .locals 2

    .line 84
    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "\nIDD: start\nIDD: type: CinemaArchiveShareEvent \nIDD: screen: "

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    iget-object v1, p0, Lcom/sonymobile/album/cinema/idd/event/IddSendActionEvent;->mScreenName:Ljava/lang/String;

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, " \nIDD: number_of_contents: "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    iget v1, p0, Lcom/sonymobile/album/cinema/idd/event/IddSendActionEvent;->mNumberOfContents:I

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, " \nIDD: share_to: "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    iget-object v1, p0, Lcom/sonymobile/album/cinema/idd/event/IddSendActionEvent;->mPackageName:Ljava/lang/String;

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, " \nIDD: content_type: "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    iget-object p0, p0, Lcom/sonymobile/album/cinema/idd/event/IddSendActionEvent;->mContentType:Ljava/lang/String;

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
    .locals 3

    .line 63
    :try_start_0
    invoke-static {}, Lcom/sonyericsson/idd/probe/android/camera/CinemaProArchive$CinemaArchiveContentsShared;->newBuilder()Lcom/sonyericsson/idd/probe/android/camera/CinemaProArchive$CinemaArchiveContentsShared$Builder;

    move-result-object v0

    .line 64
    iget-object v1, p0, Lcom/sonymobile/album/cinema/idd/event/IddSendActionEvent;->mScreenName:Ljava/lang/String;
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    const-string v2, "unknown"

    if-eqz v1, :cond_0

    .line 65
    :try_start_1
    invoke-static {v1}, Lcom/sonymobile/album/cinema/common/idd/IddManager;->getProbeScreenName(Ljava/lang/String;)Lcom/sonyericsson/idd/probe/android/camera/CinemaProArchive$CinemaArchiveCommon$ScreenName;

    move-result-object v1

    invoke-virtual {v0, v1}, Lcom/sonyericsson/idd/probe/android/camera/CinemaProArchive$CinemaArchiveContentsShared$Builder;->setScreen(Lcom/sonyericsson/idd/probe/android/camera/CinemaProArchive$CinemaArchiveCommon$ScreenName;)Lcom/sonyericsson/idd/probe/android/camera/CinemaProArchive$CinemaArchiveContentsShared$Builder;

    goto :goto_0

    .line 67
    :cond_0
    invoke-static {v2}, Lcom/sonymobile/album/cinema/common/idd/IddManager;->getProbeScreenName(Ljava/lang/String;)Lcom/sonyericsson/idd/probe/android/camera/CinemaProArchive$CinemaArchiveCommon$ScreenName;

    move-result-object v1

    invoke-virtual {v0, v1}, Lcom/sonyericsson/idd/probe/android/camera/CinemaProArchive$CinemaArchiveContentsShared$Builder;->setScreen(Lcom/sonyericsson/idd/probe/android/camera/CinemaProArchive$CinemaArchiveCommon$ScreenName;)Lcom/sonyericsson/idd/probe/android/camera/CinemaProArchive$CinemaArchiveContentsShared$Builder;

    .line 69
    :goto_0
    iget v1, p0, Lcom/sonymobile/album/cinema/idd/event/IddSendActionEvent;->mNumberOfContents:I

    invoke-virtual {v0, v1}, Lcom/sonyericsson/idd/probe/android/camera/CinemaProArchive$CinemaArchiveContentsShared$Builder;->setNumberOfContents(I)Lcom/sonyericsson/idd/probe/android/camera/CinemaProArchive$CinemaArchiveContentsShared$Builder;

    .line 70
    iget-object v1, p0, Lcom/sonymobile/album/cinema/idd/event/IddSendActionEvent;->mPackageName:Ljava/lang/String;

    if-nez v1, :cond_1

    const-string v1, ""

    :cond_1
    invoke-virtual {v0, v1}, Lcom/sonyericsson/idd/probe/android/camera/CinemaProArchive$CinemaArchiveContentsShared$Builder;->setShareTo(Ljava/lang/String;)Lcom/sonyericsson/idd/probe/android/camera/CinemaProArchive$CinemaArchiveContentsShared$Builder;

    .line 71
    iget-object p0, p0, Lcom/sonymobile/album/cinema/idd/event/IddSendActionEvent;->mContentType:Ljava/lang/String;

    if-eqz p0, :cond_2

    .line 72
    invoke-static {p0}, Lcom/sonymobile/album/cinema/common/idd/IddManager;->getProbeContentType(Ljava/lang/String;)Lcom/sonyericsson/idd/probe/android/camera/CinemaProArchive$CinemaArchiveCommon$ContentType;

    move-result-object p0

    invoke-virtual {v0, p0}, Lcom/sonyericsson/idd/probe/android/camera/CinemaProArchive$CinemaArchiveContentsShared$Builder;->setContentType(Lcom/sonyericsson/idd/probe/android/camera/CinemaProArchive$CinemaArchiveCommon$ContentType;)Lcom/sonyericsson/idd/probe/android/camera/CinemaProArchive$CinemaArchiveContentsShared$Builder;

    goto :goto_1

    .line 74
    :cond_2
    invoke-static {v2}, Lcom/sonymobile/album/cinema/common/idd/IddManager;->getProbeContentType(Ljava/lang/String;)Lcom/sonyericsson/idd/probe/android/camera/CinemaProArchive$CinemaArchiveCommon$ContentType;

    move-result-object p0

    invoke-virtual {v0, p0}, Lcom/sonyericsson/idd/probe/android/camera/CinemaProArchive$CinemaArchiveContentsShared$Builder;->setContentType(Lcom/sonyericsson/idd/probe/android/camera/CinemaProArchive$CinemaArchiveCommon$ContentType;)Lcom/sonyericsson/idd/probe/android/camera/CinemaProArchive$CinemaArchiveContentsShared$Builder;

    .line 76
    :goto_1
    invoke-virtual {v0}, Lcom/sonyericsson/idd/probe/android/camera/CinemaProArchive$CinemaArchiveContentsShared$Builder;->build()Lcom/sonyericsson/idd/probe/android/camera/CinemaProArchive$CinemaArchiveContentsShared;

    move-result-object p0
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    return-object p0

    .line 78
    :catchall_0
    const-string p0, "CinemaArchiveShareEvent build failure!"

    invoke-static {p0}, Lcom/sonymobile/album/cinema/common/idd/IddManager;->log(Ljava/lang/String;)V

    .line 79
    invoke-static {}, Lcom/sonyericsson/idd/probe/android/camera/CinemaProArchive$CinemaArchiveContentsShared;->newBuilder()Lcom/sonyericsson/idd/probe/android/camera/CinemaProArchive$CinemaArchiveContentsShared$Builder;

    move-result-object p0

    invoke-virtual {p0}, Lcom/sonyericsson/idd/probe/android/camera/CinemaProArchive$CinemaArchiveContentsShared$Builder;->build()Lcom/sonyericsson/idd/probe/android/camera/CinemaProArchive$CinemaArchiveContentsShared;

    move-result-object p0

    return-object p0
.end method

.method public from(Lcom/sonymobile/cinemapro/common/util/idd/value/IddScreenName;)Lcom/sonymobile/album/cinema/idd/event/IddSendActionEvent;
    .locals 1

    .line 45
    sget-object v0, Lcom/sonymobile/cinemapro/common/util/idd/value/IddScreenName;->UNKNOWN:Lcom/sonymobile/cinemapro/common/util/idd/value/IddScreenName;

    invoke-static {p1, v0}, Lcom/sonymobile/cinemapro/common/util/idd/value/IddValues;->toString(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/String;

    move-result-object p1

    iput-object p1, p0, Lcom/sonymobile/album/cinema/idd/event/IddSendActionEvent;->mScreenName:Ljava/lang/String;

    return-object p0
.end method

.method public send()V
    .locals 2

    .line 94
    new-instance v0, Lcom/sonymobile/album/cinema/common/idd/IddEvent;

    invoke-virtual {p0}, Lcom/sonymobile/album/cinema/idd/event/IddSendActionEvent;->createProbeEvent()Lcom/google/protobuf/GeneratedMessageLite;

    move-result-object v1

    invoke-virtual {p0}, Lcom/sonymobile/album/cinema/idd/event/IddSendActionEvent;->createProbeDump()Ljava/lang/String;

    move-result-object p0

    invoke-direct {v0, v1, p0}, Lcom/sonymobile/album/cinema/common/idd/IddEvent;-><init>(Lcom/google/protobuf/GeneratedMessageLite;Ljava/lang/String;)V

    invoke-static {v0}, Lcom/sonymobile/album/cinema/common/idd/IddManager;->send(Lcom/sonymobile/album/cinema/common/idd/IddEvent;)V

    return-void
.end method

.method public to(Landroid/content/ComponentName;)Lcom/sonymobile/album/cinema/idd/event/IddSendActionEvent;
    .locals 0

    if-eqz p1, :cond_0

    .line 50
    invoke-virtual {p1}, Landroid/content/ComponentName;->getPackageName()Ljava/lang/String;

    move-result-object p1

    goto :goto_0

    :cond_0
    const-string p1, "unknown"

    :goto_0
    iput-object p1, p0, Lcom/sonymobile/album/cinema/idd/event/IddSendActionEvent;->mPackageName:Ljava/lang/String;

    return-object p0
.end method
