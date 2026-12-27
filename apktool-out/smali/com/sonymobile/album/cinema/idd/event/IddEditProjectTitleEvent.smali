.class public Lcom/sonymobile/album/cinema/idd/event/IddEditProjectTitleEvent;
.super Ljava/lang/Object;
.source "IddEditProjectTitleEvent.java"


# static fields
.field private static final EVENT_NAME:Ljava/lang/String; = "CinemaArchiveEditProjectTitle"


# instance fields
.field private mIsEditCompleted:Z


# direct methods
.method public constructor <init>(Z)V
    .locals 0

    .line 24
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 25
    iput-boolean p1, p0, Lcom/sonymobile/album/cinema/idd/event/IddEditProjectTitleEvent;->mIsEditCompleted:Z

    return-void
.end method

.method public static create()Lcom/sonymobile/album/cinema/idd/event/IddEditProjectTitleEvent;
    .locals 2

    .line 21
    new-instance v0, Lcom/sonymobile/album/cinema/idd/event/IddEditProjectTitleEvent;

    const/4 v1, 0x0

    invoke-direct {v0, v1}, Lcom/sonymobile/album/cinema/idd/event/IddEditProjectTitleEvent;-><init>(Z)V

    return-object v0
.end method


# virtual methods
.method public createProbeDump()Ljava/lang/String;
    .locals 2

    .line 46
    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "\nIDD: start\nIDD: type: CinemaArchiveEditProjectTitle \nIDD: is_edit_completed: "

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    iget-boolean p0, p0, Lcom/sonymobile/album/cinema/idd/event/IddEditProjectTitleEvent;->mIsEditCompleted:Z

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

    .line 36
    :try_start_0
    invoke-static {}, Lcom/sonyericsson/idd/probe/android/camera/CinemaProArchive$CinemaArchiveProjectTitleEdited;->newBuilder()Lcom/sonyericsson/idd/probe/android/camera/CinemaProArchive$CinemaArchiveProjectTitleEdited$Builder;

    move-result-object v0

    .line 37
    iget-boolean p0, p0, Lcom/sonymobile/album/cinema/idd/event/IddEditProjectTitleEvent;->mIsEditCompleted:Z

    invoke-virtual {v0, p0}, Lcom/sonyericsson/idd/probe/android/camera/CinemaProArchive$CinemaArchiveProjectTitleEdited$Builder;->setIsEditCompleted(Z)Lcom/sonyericsson/idd/probe/android/camera/CinemaProArchive$CinemaArchiveProjectTitleEdited$Builder;

    .line 38
    invoke-virtual {v0}, Lcom/sonyericsson/idd/probe/android/camera/CinemaProArchive$CinemaArchiveProjectTitleEdited$Builder;->build()Lcom/sonyericsson/idd/probe/android/camera/CinemaProArchive$CinemaArchiveProjectTitleEdited;

    move-result-object p0
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    return-object p0

    .line 40
    :catchall_0
    const-string p0, "CinemaArchiveEditProjectTitleEvent build failure!"

    invoke-static {p0}, Lcom/sonymobile/album/cinema/common/idd/IddManager;->log(Ljava/lang/String;)V

    .line 41
    invoke-static {}, Lcom/sonyericsson/idd/probe/android/camera/CinemaProArchive$CinemaArchiveProjectTitleEdited;->newBuilder()Lcom/sonyericsson/idd/probe/android/camera/CinemaProArchive$CinemaArchiveProjectTitleEdited$Builder;

    move-result-object p0

    invoke-virtual {p0}, Lcom/sonyericsson/idd/probe/android/camera/CinemaProArchive$CinemaArchiveProjectTitleEdited$Builder;->build()Lcom/sonyericsson/idd/probe/android/camera/CinemaProArchive$CinemaArchiveProjectTitleEdited;

    move-result-object p0

    return-object p0
.end method

.method public isEditCompleted(Z)Lcom/sonymobile/album/cinema/idd/event/IddEditProjectTitleEvent;
    .locals 0

    .line 29
    iput-boolean p1, p0, Lcom/sonymobile/album/cinema/idd/event/IddEditProjectTitleEvent;->mIsEditCompleted:Z

    return-object p0
.end method

.method public send()V
    .locals 2

    .line 53
    new-instance v0, Lcom/sonymobile/album/cinema/common/idd/IddEvent;

    invoke-virtual {p0}, Lcom/sonymobile/album/cinema/idd/event/IddEditProjectTitleEvent;->createProbeEvent()Lcom/google/protobuf/GeneratedMessageLite;

    move-result-object v1

    invoke-virtual {p0}, Lcom/sonymobile/album/cinema/idd/event/IddEditProjectTitleEvent;->createProbeDump()Ljava/lang/String;

    move-result-object p0

    invoke-direct {v0, v1, p0}, Lcom/sonymobile/album/cinema/common/idd/IddEvent;-><init>(Lcom/google/protobuf/GeneratedMessageLite;Ljava/lang/String;)V

    invoke-static {v0}, Lcom/sonymobile/album/cinema/common/idd/IddManager;->send(Lcom/sonymobile/album/cinema/common/idd/IddEvent;)V

    return-void
.end method
