.class public Lcom/sonyericsson/album/idd/IddCinemaLaunchEditorEvent;
.super Ljava/lang/Object;
.source "IddCinemaLaunchEditorEvent.java"


# static fields
.field private static final EVENT_NAME:Ljava/lang/String; = "CinemaArchiveLaunchEditor"

.field public static final TRIMMED_VIDEO:Ljava/lang/String; = "-edited-"


# instance fields
.field private mIsFirstTrim:Z


# direct methods
.method public constructor <init>(Z)V
    .locals 0

    .line 29
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 30
    iput-boolean p1, p0, Lcom/sonyericsson/album/idd/IddCinemaLaunchEditorEvent;->mIsFirstTrim:Z

    return-void
.end method

.method public static create()Lcom/sonyericsson/album/idd/IddCinemaLaunchEditorEvent;
    .locals 2

    .line 26
    new-instance v0, Lcom/sonyericsson/album/idd/IddCinemaLaunchEditorEvent;

    const/4 v1, 0x1

    invoke-direct {v0, v1}, Lcom/sonyericsson/album/idd/IddCinemaLaunchEditorEvent;-><init>(Z)V

    return-object v0
.end method


# virtual methods
.method public createProbeDump()Ljava/lang/String;
    .locals 2

    .line 51
    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "\nIDD: start\nIDD: type: CinemaArchiveLaunchEditor \nIDD: is_first_trim: "

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    iget-boolean p0, p0, Lcom/sonyericsson/album/idd/IddCinemaLaunchEditorEvent;->mIsFirstTrim:Z

    invoke-virtual {v0, p0}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    move-result-object p0

    const-string v0, " \nIDD: end"

    invoke-virtual {p0, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method

.method public createProbeEvent()Lcom/google/protobuf/GeneratedMessageLite;
    .locals 1

    .line 41
    :try_start_0
    invoke-static {}, Lcom/sonyericsson/idd/probe/android/camera/CinemaProArchive$CinemaArchiveEditorLaunched;->newBuilder()Lcom/sonyericsson/idd/probe/android/camera/CinemaProArchive$CinemaArchiveEditorLaunched$Builder;

    move-result-object v0

    .line 42
    iget-boolean p0, p0, Lcom/sonyericsson/album/idd/IddCinemaLaunchEditorEvent;->mIsFirstTrim:Z

    invoke-virtual {v0, p0}, Lcom/sonyericsson/idd/probe/android/camera/CinemaProArchive$CinemaArchiveEditorLaunched$Builder;->setIsFirstTrim(Z)Lcom/sonyericsson/idd/probe/android/camera/CinemaProArchive$CinemaArchiveEditorLaunched$Builder;

    .line 43
    invoke-virtual {v0}, Lcom/sonyericsson/idd/probe/android/camera/CinemaProArchive$CinemaArchiveEditorLaunched$Builder;->build()Lcom/sonyericsson/idd/probe/android/camera/CinemaProArchive$CinemaArchiveEditorLaunched;

    move-result-object p0
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    return-object p0

    .line 45
    :catchall_0
    invoke-static {}, Lcom/sonyericsson/album/idd/common/DataSenderManager;->getInstance()Lcom/sonyericsson/album/idd/common/DataSenderManager;

    move-result-object p0

    const-string v0, "CinemaArchiveLaunchEditorEvent build failure!"

    invoke-virtual {p0, v0}, Lcom/sonyericsson/album/idd/common/DataSenderManager;->log(Ljava/lang/String;)V

    .line 46
    invoke-static {}, Lcom/sonyericsson/idd/probe/android/camera/CinemaProArchive$CinemaArchiveEditorLaunched;->newBuilder()Lcom/sonyericsson/idd/probe/android/camera/CinemaProArchive$CinemaArchiveEditorLaunched$Builder;

    move-result-object p0

    invoke-virtual {p0}, Lcom/sonyericsson/idd/probe/android/camera/CinemaProArchive$CinemaArchiveEditorLaunched$Builder;->build()Lcom/sonyericsson/idd/probe/android/camera/CinemaProArchive$CinemaArchiveEditorLaunched;

    move-result-object p0

    return-object p0
.end method

.method public setIsFirstTrim(Z)Lcom/sonyericsson/album/idd/IddCinemaLaunchEditorEvent;
    .locals 0

    .line 34
    iput-boolean p1, p0, Lcom/sonyericsson/album/idd/IddCinemaLaunchEditorEvent;->mIsFirstTrim:Z

    return-object p0
.end method

.method public trackEvent()V
    .locals 3

    .line 58
    invoke-static {}, Lcom/sonyericsson/album/idd/common/DataSenderManager;->getInstance()Lcom/sonyericsson/album/idd/common/DataSenderManager;

    move-result-object v0

    new-instance v1, Lcom/sonyericsson/album/idd/common/IddEvent;

    .line 59
    invoke-virtual {p0}, Lcom/sonyericsson/album/idd/IddCinemaLaunchEditorEvent;->createProbeEvent()Lcom/google/protobuf/GeneratedMessageLite;

    move-result-object v2

    invoke-virtual {p0}, Lcom/sonyericsson/album/idd/IddCinemaLaunchEditorEvent;->createProbeDump()Ljava/lang/String;

    move-result-object p0

    invoke-direct {v1, v2, p0}, Lcom/sonyericsson/album/idd/common/IddEvent;-><init>(Lcom/google/protobuf/GeneratedMessageLite;Ljava/lang/String;)V

    invoke-virtual {v0, v1}, Lcom/sonyericsson/album/idd/common/DataSenderManager;->sendEvent(Lcom/sonyericsson/album/idd/common/IddEvent;)V

    return-void
.end method
