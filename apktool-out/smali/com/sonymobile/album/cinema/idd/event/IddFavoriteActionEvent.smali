.class public Lcom/sonymobile/album/cinema/idd/event/IddFavoriteActionEvent;
.super Ljava/lang/Object;
.source "IddFavoriteActionEvent.java"


# static fields
.field private static final EMPTY_STRING:Ljava/lang/String; = ""

.field private static final EVENT_NAME:Ljava/lang/String; = "CinemaArchiveAddFlagsEvent"


# instance fields
.field private mContentType:Ljava/lang/String;

.field private mNumberOfContents:I

.field private mScreenName:Ljava/lang/String;


# direct methods
.method public constructor <init>(Lcom/sonymobile/cinemapro/common/util/idd/value/IddScreenName;ILcom/sonymobile/cinemapro/common/util/idd/value/IddContentType;)V
    .locals 1

    .line 34
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 35
    sget-object v0, Lcom/sonymobile/cinemapro/common/util/idd/value/IddScreenName;->UNKNOWN:Lcom/sonymobile/cinemapro/common/util/idd/value/IddScreenName;

    invoke-static {p1, v0}, Lcom/sonymobile/cinemapro/common/util/idd/value/IddValues;->toString(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/String;

    move-result-object p1

    iput-object p1, p0, Lcom/sonymobile/album/cinema/idd/event/IddFavoriteActionEvent;->mScreenName:Ljava/lang/String;

    .line 36
    iput p2, p0, Lcom/sonymobile/album/cinema/idd/event/IddFavoriteActionEvent;->mNumberOfContents:I

    .line 37
    sget-object p1, Lcom/sonymobile/cinemapro/common/util/idd/value/IddContentType;->UNKNOWN:Lcom/sonymobile/cinemapro/common/util/idd/value/IddContentType;

    invoke-static {p3, p1}, Lcom/sonymobile/cinemapro/common/util/idd/value/IddValues;->toString(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/String;

    move-result-object p1

    iput-object p1, p0, Lcom/sonymobile/album/cinema/idd/event/IddFavoriteActionEvent;->mContentType:Ljava/lang/String;

    return-void
.end method

.method public static create()Lcom/sonymobile/album/cinema/idd/event/IddFavoriteActionEvent;
    .locals 3

    .line 30
    new-instance v0, Lcom/sonymobile/album/cinema/idd/event/IddFavoriteActionEvent;

    const/4 v1, 0x0

    const/4 v2, 0x0

    invoke-direct {v0, v1, v2, v1}, Lcom/sonymobile/album/cinema/idd/event/IddFavoriteActionEvent;-><init>(Lcom/sonymobile/cinemapro/common/util/idd/value/IddScreenName;ILcom/sonymobile/cinemapro/common/util/idd/value/IddContentType;)V

    return-object v0
.end method


# virtual methods
.method public contents(Lcom/sonymobile/cinemapro/common/util/idd/value/IddContentType;I)Lcom/sonymobile/album/cinema/idd/event/IddFavoriteActionEvent;
    .locals 1

    .line 46
    sget-object v0, Lcom/sonymobile/cinemapro/common/util/idd/value/IddContentType;->UNKNOWN:Lcom/sonymobile/cinemapro/common/util/idd/value/IddContentType;

    invoke-static {p1, v0}, Lcom/sonymobile/cinemapro/common/util/idd/value/IddValues;->toString(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/String;

    move-result-object p1

    iput-object p1, p0, Lcom/sonymobile/album/cinema/idd/event/IddFavoriteActionEvent;->mContentType:Ljava/lang/String;

    .line 47
    iput p2, p0, Lcom/sonymobile/album/cinema/idd/event/IddFavoriteActionEvent;->mNumberOfContents:I

    return-object p0
.end method

.method public createProbeDump()Ljava/lang/String;
    .locals 2

    .line 74
    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "\nIDD: start\nIDD: type: CinemaArchiveAddFlagsEvent \nIDD: screen: "

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    iget-object v1, p0, Lcom/sonymobile/album/cinema/idd/event/IddFavoriteActionEvent;->mScreenName:Ljava/lang/String;

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, " \nIDD: number_of_contents: "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    iget v1, p0, Lcom/sonymobile/album/cinema/idd/event/IddFavoriteActionEvent;->mNumberOfContents:I

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, " \nIDD: content_type: "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    iget-object p0, p0, Lcom/sonymobile/album/cinema/idd/event/IddFavoriteActionEvent;->mContentType:Ljava/lang/String;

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

    .line 54
    :try_start_0
    invoke-static {}, Lcom/sonyericsson/idd/probe/android/camera/CinemaProArchive$CinemaArchiveFlagAdded;->newBuilder()Lcom/sonyericsson/idd/probe/android/camera/CinemaProArchive$CinemaArchiveFlagAdded$Builder;

    move-result-object v0

    .line 55
    iget-object v1, p0, Lcom/sonymobile/album/cinema/idd/event/IddFavoriteActionEvent;->mScreenName:Ljava/lang/String;
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    const-string v2, "unknown"

    if-eqz v1, :cond_0

    .line 56
    :try_start_1
    invoke-static {v1}, Lcom/sonymobile/album/cinema/common/idd/IddManager;->getProbeScreenName(Ljava/lang/String;)Lcom/sonyericsson/idd/probe/android/camera/CinemaProArchive$CinemaArchiveCommon$ScreenName;

    move-result-object v1

    invoke-virtual {v0, v1}, Lcom/sonyericsson/idd/probe/android/camera/CinemaProArchive$CinemaArchiveFlagAdded$Builder;->setScreen(Lcom/sonyericsson/idd/probe/android/camera/CinemaProArchive$CinemaArchiveCommon$ScreenName;)Lcom/sonyericsson/idd/probe/android/camera/CinemaProArchive$CinemaArchiveFlagAdded$Builder;

    goto :goto_0

    .line 58
    :cond_0
    invoke-static {v2}, Lcom/sonymobile/album/cinema/common/idd/IddManager;->getProbeScreenName(Ljava/lang/String;)Lcom/sonyericsson/idd/probe/android/camera/CinemaProArchive$CinemaArchiveCommon$ScreenName;

    move-result-object v1

    invoke-virtual {v0, v1}, Lcom/sonyericsson/idd/probe/android/camera/CinemaProArchive$CinemaArchiveFlagAdded$Builder;->setScreen(Lcom/sonyericsson/idd/probe/android/camera/CinemaProArchive$CinemaArchiveCommon$ScreenName;)Lcom/sonyericsson/idd/probe/android/camera/CinemaProArchive$CinemaArchiveFlagAdded$Builder;

    .line 60
    :goto_0
    iget v1, p0, Lcom/sonymobile/album/cinema/idd/event/IddFavoriteActionEvent;->mNumberOfContents:I

    invoke-virtual {v0, v1}, Lcom/sonyericsson/idd/probe/android/camera/CinemaProArchive$CinemaArchiveFlagAdded$Builder;->setNumberOfContents(I)Lcom/sonyericsson/idd/probe/android/camera/CinemaProArchive$CinemaArchiveFlagAdded$Builder;

    .line 61
    iget-object p0, p0, Lcom/sonymobile/album/cinema/idd/event/IddFavoriteActionEvent;->mContentType:Ljava/lang/String;

    if-eqz p0, :cond_1

    .line 62
    invoke-static {p0}, Lcom/sonymobile/album/cinema/common/idd/IddManager;->getProbeContentType(Ljava/lang/String;)Lcom/sonyericsson/idd/probe/android/camera/CinemaProArchive$CinemaArchiveCommon$ContentType;

    move-result-object p0

    invoke-virtual {v0, p0}, Lcom/sonyericsson/idd/probe/android/camera/CinemaProArchive$CinemaArchiveFlagAdded$Builder;->setContentType(Lcom/sonyericsson/idd/probe/android/camera/CinemaProArchive$CinemaArchiveCommon$ContentType;)Lcom/sonyericsson/idd/probe/android/camera/CinemaProArchive$CinemaArchiveFlagAdded$Builder;

    goto :goto_1

    .line 64
    :cond_1
    invoke-static {v2}, Lcom/sonymobile/album/cinema/common/idd/IddManager;->getProbeContentType(Ljava/lang/String;)Lcom/sonyericsson/idd/probe/android/camera/CinemaProArchive$CinemaArchiveCommon$ContentType;

    move-result-object p0

    invoke-virtual {v0, p0}, Lcom/sonyericsson/idd/probe/android/camera/CinemaProArchive$CinemaArchiveFlagAdded$Builder;->setContentType(Lcom/sonyericsson/idd/probe/android/camera/CinemaProArchive$CinemaArchiveCommon$ContentType;)Lcom/sonyericsson/idd/probe/android/camera/CinemaProArchive$CinemaArchiveFlagAdded$Builder;

    .line 66
    :goto_1
    invoke-virtual {v0}, Lcom/sonyericsson/idd/probe/android/camera/CinemaProArchive$CinemaArchiveFlagAdded$Builder;->build()Lcom/sonyericsson/idd/probe/android/camera/CinemaProArchive$CinemaArchiveFlagAdded;

    move-result-object p0
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    return-object p0

    .line 68
    :catchall_0
    const-string p0, "CinemaArchiveAddFlagsEvent build failure!"

    invoke-static {p0}, Lcom/sonymobile/album/cinema/common/idd/IddManager;->log(Ljava/lang/String;)V

    .line 69
    invoke-static {}, Lcom/sonyericsson/idd/probe/android/camera/CinemaProArchive$CinemaArchiveFlagAdded;->newBuilder()Lcom/sonyericsson/idd/probe/android/camera/CinemaProArchive$CinemaArchiveFlagAdded$Builder;

    move-result-object p0

    invoke-virtual {p0}, Lcom/sonyericsson/idd/probe/android/camera/CinemaProArchive$CinemaArchiveFlagAdded$Builder;->build()Lcom/sonyericsson/idd/probe/android/camera/CinemaProArchive$CinemaArchiveFlagAdded;

    move-result-object p0

    return-object p0
.end method

.method public from(Lcom/sonymobile/cinemapro/common/util/idd/value/IddScreenName;)Lcom/sonymobile/album/cinema/idd/event/IddFavoriteActionEvent;
    .locals 1

    .line 41
    sget-object v0, Lcom/sonymobile/cinemapro/common/util/idd/value/IddScreenName;->UNKNOWN:Lcom/sonymobile/cinemapro/common/util/idd/value/IddScreenName;

    invoke-static {p1, v0}, Lcom/sonymobile/cinemapro/common/util/idd/value/IddValues;->toString(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/String;

    move-result-object p1

    iput-object p1, p0, Lcom/sonymobile/album/cinema/idd/event/IddFavoriteActionEvent;->mScreenName:Ljava/lang/String;

    return-object p0
.end method

.method public send()V
    .locals 2

    .line 83
    new-instance v0, Lcom/sonymobile/album/cinema/common/idd/IddEvent;

    invoke-virtual {p0}, Lcom/sonymobile/album/cinema/idd/event/IddFavoriteActionEvent;->createProbeEvent()Lcom/google/protobuf/GeneratedMessageLite;

    move-result-object v1

    invoke-virtual {p0}, Lcom/sonymobile/album/cinema/idd/event/IddFavoriteActionEvent;->createProbeDump()Ljava/lang/String;

    move-result-object p0

    invoke-direct {v0, v1, p0}, Lcom/sonymobile/album/cinema/common/idd/IddEvent;-><init>(Lcom/google/protobuf/GeneratedMessageLite;Ljava/lang/String;)V

    invoke-static {v0}, Lcom/sonymobile/album/cinema/common/idd/IddManager;->send(Lcom/sonymobile/album/cinema/common/idd/IddEvent;)V

    return-void
.end method
