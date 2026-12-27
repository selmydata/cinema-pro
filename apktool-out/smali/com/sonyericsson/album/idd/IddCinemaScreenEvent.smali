.class public Lcom/sonyericsson/album/idd/IddCinemaScreenEvent;
.super Ljava/lang/Object;
.source "IddCinemaScreenEvent.java"


# static fields
.field private static final EMPTY_STRING:Ljava/lang/String; = ""

.field private static final EVENT_NAME:Ljava/lang/String; = "CinemaArchiveScreenEvent"

.field private static final UNKNOWN_PACKAGE:Ljava/lang/String; = "unknown"


# instance fields
.field private mNumberOfContents:Ljava/lang/Integer;

.field private mScreenFrom:Ljava/lang/String;

.field private mScreenTo:Ljava/lang/String;


# direct methods
.method public constructor <init>(Lcom/sonyericsson/album/idd/IddCinemaScreenName;Ljava/lang/Integer;)V
    .locals 1

    .line 33
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 34
    sget-object v0, Lcom/sonyericsson/album/idd/IddCinemaScreenName;->UNKNOWN:Lcom/sonyericsson/album/idd/IddCinemaScreenName;

    invoke-static {p1, v0}, Lcom/sonyericsson/album/idd/IddCinemaHelper;->toString(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/String;

    move-result-object p1

    iput-object p1, p0, Lcom/sonyericsson/album/idd/IddCinemaScreenEvent;->mScreenTo:Ljava/lang/String;

    .line 35
    iput-object p2, p0, Lcom/sonyericsson/album/idd/IddCinemaScreenEvent;->mNumberOfContents:Ljava/lang/Integer;

    return-void
.end method

.method public static create()Lcom/sonyericsson/album/idd/IddCinemaScreenEvent;
    .locals 2

    .line 29
    new-instance v0, Lcom/sonyericsson/album/idd/IddCinemaScreenEvent;

    const/4 v1, 0x0

    invoke-direct {v0, v1, v1}, Lcom/sonyericsson/album/idd/IddCinemaScreenEvent;-><init>(Lcom/sonyericsson/album/idd/IddCinemaScreenName;Ljava/lang/Integer;)V

    return-object v0
.end method


# virtual methods
.method public contentNum(Ljava/lang/Integer;)Lcom/sonyericsson/album/idd/IddCinemaScreenEvent;
    .locals 0

    .line 49
    iput-object p1, p0, Lcom/sonyericsson/album/idd/IddCinemaScreenEvent;->mNumberOfContents:Ljava/lang/Integer;

    return-object p0
.end method

.method public createProbeDump()Ljava/lang/String;
    .locals 2

    .line 81
    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "\nIDD: start\nIDD: type: CinemaArchiveScreenEvent \nIDD: screen_to: "

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    iget-object v1, p0, Lcom/sonyericsson/album/idd/IddCinemaScreenEvent;->mScreenTo:Ljava/lang/String;

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, " \nIDD: screen_from: "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    iget-object v1, p0, Lcom/sonyericsson/album/idd/IddCinemaScreenEvent;->mScreenFrom:Ljava/lang/String;

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, " \nIDD: number_of_contents: "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    iget-object p0, p0, Lcom/sonyericsson/album/idd/IddCinemaScreenEvent;->mNumberOfContents:Ljava/lang/Integer;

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
    .locals 4

    .line 56
    :try_start_0
    invoke-static {}, Lcom/sonyericsson/idd/probe/android/camera/CinemaProArchive$CinemaArchiveScreenChanged;->newBuilder()Lcom/sonyericsson/idd/probe/android/camera/CinemaProArchive$CinemaArchiveScreenChanged$Builder;

    move-result-object v0

    .line 57
    iget-object v1, p0, Lcom/sonyericsson/album/idd/IddCinemaScreenEvent;->mScreenTo:Ljava/lang/String;
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    const-string v2, "unknown"

    if-eqz v1, :cond_0

    .line 58
    :try_start_1
    invoke-static {}, Lcom/sonyericsson/album/idd/common/DataSenderManager;->getInstance()Lcom/sonyericsson/album/idd/common/DataSenderManager;

    move-result-object v1

    iget-object v3, p0, Lcom/sonyericsson/album/idd/IddCinemaScreenEvent;->mScreenTo:Ljava/lang/String;

    invoke-virtual {v1, v3}, Lcom/sonyericsson/album/idd/common/DataSenderManager;->getProbeScreenName(Ljava/lang/String;)Lcom/sonyericsson/idd/probe/android/camera/CinemaProArchive$CinemaArchiveCommon$ScreenName;

    move-result-object v1

    invoke-virtual {v0, v1}, Lcom/sonyericsson/idd/probe/android/camera/CinemaProArchive$CinemaArchiveScreenChanged$Builder;->setScreenTo(Lcom/sonyericsson/idd/probe/android/camera/CinemaProArchive$CinemaArchiveCommon$ScreenName;)Lcom/sonyericsson/idd/probe/android/camera/CinemaProArchive$CinemaArchiveScreenChanged$Builder;

    goto :goto_0

    .line 60
    :cond_0
    invoke-static {}, Lcom/sonyericsson/album/idd/common/DataSenderManager;->getInstance()Lcom/sonyericsson/album/idd/common/DataSenderManager;

    move-result-object v1

    invoke-virtual {v1, v2}, Lcom/sonyericsson/album/idd/common/DataSenderManager;->getProbeScreenName(Ljava/lang/String;)Lcom/sonyericsson/idd/probe/android/camera/CinemaProArchive$CinemaArchiveCommon$ScreenName;

    move-result-object v1

    invoke-virtual {v0, v1}, Lcom/sonyericsson/idd/probe/android/camera/CinemaProArchive$CinemaArchiveScreenChanged$Builder;->setScreenTo(Lcom/sonyericsson/idd/probe/android/camera/CinemaProArchive$CinemaArchiveCommon$ScreenName;)Lcom/sonyericsson/idd/probe/android/camera/CinemaProArchive$CinemaArchiveScreenChanged$Builder;

    .line 63
    :goto_0
    iget-object v1, p0, Lcom/sonyericsson/album/idd/IddCinemaScreenEvent;->mScreenFrom:Ljava/lang/String;

    if-eqz v1, :cond_1

    .line 65
    invoke-static {}, Lcom/sonyericsson/album/idd/common/DataSenderManager;->getInstance()Lcom/sonyericsson/album/idd/common/DataSenderManager;

    move-result-object v1

    iget-object v2, p0, Lcom/sonyericsson/album/idd/IddCinemaScreenEvent;->mScreenFrom:Ljava/lang/String;

    invoke-virtual {v1, v2}, Lcom/sonyericsson/album/idd/common/DataSenderManager;->getProbeScreenName(Ljava/lang/String;)Lcom/sonyericsson/idd/probe/android/camera/CinemaProArchive$CinemaArchiveCommon$ScreenName;

    move-result-object v1

    .line 64
    invoke-virtual {v0, v1}, Lcom/sonyericsson/idd/probe/android/camera/CinemaProArchive$CinemaArchiveScreenChanged$Builder;->setScreenFrom(Lcom/sonyericsson/idd/probe/android/camera/CinemaProArchive$CinemaArchiveCommon$ScreenName;)Lcom/sonyericsson/idd/probe/android/camera/CinemaProArchive$CinemaArchiveScreenChanged$Builder;

    goto :goto_1

    .line 67
    :cond_1
    invoke-static {}, Lcom/sonyericsson/album/idd/common/DataSenderManager;->getInstance()Lcom/sonyericsson/album/idd/common/DataSenderManager;

    move-result-object v1

    invoke-virtual {v1, v2}, Lcom/sonyericsson/album/idd/common/DataSenderManager;->getProbeScreenName(Ljava/lang/String;)Lcom/sonyericsson/idd/probe/android/camera/CinemaProArchive$CinemaArchiveCommon$ScreenName;

    move-result-object v1

    invoke-virtual {v0, v1}, Lcom/sonyericsson/idd/probe/android/camera/CinemaProArchive$CinemaArchiveScreenChanged$Builder;->setScreenFrom(Lcom/sonyericsson/idd/probe/android/camera/CinemaProArchive$CinemaArchiveCommon$ScreenName;)Lcom/sonyericsson/idd/probe/android/camera/CinemaProArchive$CinemaArchiveScreenChanged$Builder;

    .line 70
    :goto_1
    iget-object p0, p0, Lcom/sonyericsson/album/idd/IddCinemaScreenEvent;->mNumberOfContents:Ljava/lang/Integer;

    if-eqz p0, :cond_2

    .line 71
    invoke-virtual {p0}, Ljava/lang/Integer;->intValue()I

    move-result p0

    invoke-virtual {v0, p0}, Lcom/sonyericsson/idd/probe/android/camera/CinemaProArchive$CinemaArchiveScreenChanged$Builder;->setNumberOfContents(I)Lcom/sonyericsson/idd/probe/android/camera/CinemaProArchive$CinemaArchiveScreenChanged$Builder;

    .line 73
    :cond_2
    invoke-virtual {v0}, Lcom/sonyericsson/idd/probe/android/camera/CinemaProArchive$CinemaArchiveScreenChanged$Builder;->build()Lcom/sonyericsson/idd/probe/android/camera/CinemaProArchive$CinemaArchiveScreenChanged;

    move-result-object p0
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    return-object p0

    .line 75
    :catchall_0
    invoke-static {}, Lcom/sonyericsson/album/idd/common/DataSenderManager;->getInstance()Lcom/sonyericsson/album/idd/common/DataSenderManager;

    move-result-object p0

    const-string v0, "CinemaArchiveScreenEvent build failure!"

    invoke-virtual {p0, v0}, Lcom/sonyericsson/album/idd/common/DataSenderManager;->log(Ljava/lang/String;)V

    .line 76
    invoke-static {}, Lcom/sonyericsson/idd/probe/android/camera/CinemaProArchive$CinemaArchiveScreenChanged;->newBuilder()Lcom/sonyericsson/idd/probe/android/camera/CinemaProArchive$CinemaArchiveScreenChanged$Builder;

    move-result-object p0

    invoke-virtual {p0}, Lcom/sonyericsson/idd/probe/android/camera/CinemaProArchive$CinemaArchiveScreenChanged$Builder;->build()Lcom/sonyericsson/idd/probe/android/camera/CinemaProArchive$CinemaArchiveScreenChanged;

    move-result-object p0

    return-object p0
.end method

.method public from(Lcom/sonyericsson/album/idd/IddCinemaScreenName;)Lcom/sonyericsson/album/idd/IddCinemaScreenEvent;
    .locals 1

    .line 44
    sget-object v0, Lcom/sonyericsson/album/idd/IddCinemaScreenName;->UNKNOWN:Lcom/sonyericsson/album/idd/IddCinemaScreenName;

    invoke-static {p1, v0}, Lcom/sonyericsson/album/idd/IddCinemaHelper;->toString(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/String;

    move-result-object p1

    iput-object p1, p0, Lcom/sonyericsson/album/idd/IddCinemaScreenEvent;->mScreenFrom:Ljava/lang/String;

    return-object p0
.end method

.method public to(Lcom/sonyericsson/album/idd/IddCinemaScreenName;)Lcom/sonyericsson/album/idd/IddCinemaScreenEvent;
    .locals 1

    .line 39
    sget-object v0, Lcom/sonyericsson/album/idd/IddCinemaScreenName;->UNKNOWN:Lcom/sonyericsson/album/idd/IddCinemaScreenName;

    invoke-static {p1, v0}, Lcom/sonyericsson/album/idd/IddCinemaHelper;->toString(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/String;

    move-result-object p1

    iput-object p1, p0, Lcom/sonyericsson/album/idd/IddCinemaScreenEvent;->mScreenTo:Ljava/lang/String;

    return-object p0
.end method

.method public trackEvent()V
    .locals 3

    .line 90
    invoke-static {}, Lcom/sonyericsson/album/idd/common/DataSenderManager;->getInstance()Lcom/sonyericsson/album/idd/common/DataSenderManager;

    move-result-object v0

    new-instance v1, Lcom/sonyericsson/album/idd/common/IddEvent;

    .line 91
    invoke-virtual {p0}, Lcom/sonyericsson/album/idd/IddCinemaScreenEvent;->createProbeEvent()Lcom/google/protobuf/GeneratedMessageLite;

    move-result-object v2

    invoke-virtual {p0}, Lcom/sonyericsson/album/idd/IddCinemaScreenEvent;->createProbeDump()Ljava/lang/String;

    move-result-object p0

    invoke-direct {v1, v2, p0}, Lcom/sonyericsson/album/idd/common/IddEvent;-><init>(Lcom/google/protobuf/GeneratedMessageLite;Ljava/lang/String;)V

    invoke-virtual {v0, v1}, Lcom/sonyericsson/album/idd/common/DataSenderManager;->sendEvent(Lcom/sonyericsson/album/idd/common/IddEvent;)V

    return-void
.end method
