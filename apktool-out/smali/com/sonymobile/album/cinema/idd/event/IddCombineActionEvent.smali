.class public Lcom/sonymobile/album/cinema/idd/event/IddCombineActionEvent;
.super Ljava/lang/Object;
.source "IddCombineActionEvent.java"


# static fields
.field private static final EMPTY_STRING:Ljava/lang/String; = ""

.field private static final EVENT_NAME:Ljava/lang/String; = "CinemaArchiveCreateFilmEvent"


# instance fields
.field private mEventType:Ljava/lang/String;

.field private mNumberOfContents:I


# direct methods
.method public constructor <init>(Lcom/sonymobile/cinemapro/common/util/idd/value/IddCombineEventType;I)V
    .locals 1

    .line 31
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 32
    sget-object v0, Lcom/sonymobile/cinemapro/common/util/idd/value/IddCombineEventType;->UNKNOWN:Lcom/sonymobile/cinemapro/common/util/idd/value/IddCombineEventType;

    invoke-static {p1, v0}, Lcom/sonymobile/cinemapro/common/util/idd/value/IddValues;->toString(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/String;

    move-result-object p1

    iput-object p1, p0, Lcom/sonymobile/album/cinema/idd/event/IddCombineActionEvent;->mEventType:Ljava/lang/String;

    .line 33
    iput p2, p0, Lcom/sonymobile/album/cinema/idd/event/IddCombineActionEvent;->mNumberOfContents:I

    return-void
.end method

.method public static create()Lcom/sonymobile/album/cinema/idd/event/IddCombineActionEvent;
    .locals 3

    .line 28
    new-instance v0, Lcom/sonymobile/album/cinema/idd/event/IddCombineActionEvent;

    const/4 v1, 0x0

    const/4 v2, 0x0

    invoke-direct {v0, v1, v2}, Lcom/sonymobile/album/cinema/idd/event/IddCombineActionEvent;-><init>(Lcom/sonymobile/cinemapro/common/util/idd/value/IddCombineEventType;I)V

    return-object v0
.end method

.method private getProbeEventType(Ljava/lang/String;)Lcom/sonyericsson/idd/probe/android/camera/CinemaProArchive$CinemaArchiveFilmCreated$CombineEventType;
    .locals 3

    .line 73
    invoke-virtual {p1}, Ljava/lang/String;->toLowerCase()Ljava/lang/String;

    move-result-object p0

    invoke-virtual {p0}, Ljava/lang/String;->hashCode()I

    move-result p1

    const/4 v0, 0x3

    const/4 v1, 0x2

    const/4 v2, 0x1

    sparse-switch p1, :sswitch_data_0

    goto :goto_0

    :sswitch_0
    const-string p1, "start"

    invoke-virtual {p0, p1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p0

    if-eqz p0, :cond_0

    const/4 p0, 0x0

    goto :goto_1

    :sswitch_1
    const-string p1, "error"

    invoke-virtual {p0, p1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p0

    if-eqz p0, :cond_0

    move p0, v0

    goto :goto_1

    :sswitch_2
    const-string p1, "unknown"

    invoke-virtual {p0, p1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p0

    if-eqz p0, :cond_0

    const/4 p0, 0x4

    goto :goto_1

    :sswitch_3
    const-string p1, "finish"

    invoke-virtual {p0, p1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p0

    if-eqz p0, :cond_0

    move p0, v1

    goto :goto_1

    :sswitch_4
    const-string p1, "cancel"

    invoke-virtual {p0, p1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p0

    if-eqz p0, :cond_0

    move p0, v2

    goto :goto_1

    :cond_0
    :goto_0
    const/4 p0, -0x1

    :goto_1
    if-eqz p0, :cond_4

    if-eq p0, v2, :cond_3

    if-eq p0, v1, :cond_2

    if-eq p0, v0, :cond_1

    .line 84
    sget-object p0, Lcom/sonyericsson/idd/probe/android/camera/CinemaProArchive$CinemaArchiveFilmCreated$CombineEventType;->UNKNOWN:Lcom/sonyericsson/idd/probe/android/camera/CinemaProArchive$CinemaArchiveFilmCreated$CombineEventType;

    return-object p0

    .line 81
    :cond_1
    sget-object p0, Lcom/sonyericsson/idd/probe/android/camera/CinemaProArchive$CinemaArchiveFilmCreated$CombineEventType;->ERROR:Lcom/sonyericsson/idd/probe/android/camera/CinemaProArchive$CinemaArchiveFilmCreated$CombineEventType;

    return-object p0

    .line 79
    :cond_2
    sget-object p0, Lcom/sonyericsson/idd/probe/android/camera/CinemaProArchive$CinemaArchiveFilmCreated$CombineEventType;->FINISH:Lcom/sonyericsson/idd/probe/android/camera/CinemaProArchive$CinemaArchiveFilmCreated$CombineEventType;

    return-object p0

    .line 77
    :cond_3
    sget-object p0, Lcom/sonyericsson/idd/probe/android/camera/CinemaProArchive$CinemaArchiveFilmCreated$CombineEventType;->CANCEL:Lcom/sonyericsson/idd/probe/android/camera/CinemaProArchive$CinemaArchiveFilmCreated$CombineEventType;

    return-object p0

    .line 75
    :cond_4
    sget-object p0, Lcom/sonyericsson/idd/probe/android/camera/CinemaProArchive$CinemaArchiveFilmCreated$CombineEventType;->START:Lcom/sonyericsson/idd/probe/android/camera/CinemaProArchive$CinemaArchiveFilmCreated$CombineEventType;

    return-object p0

    nop

    :sswitch_data_0
    .sparse-switch
        -0x5185d186 -> :sswitch_4
        -0x4bf6736d -> :sswitch_3
        -0x10fa53b6 -> :sswitch_2
        0x5c4d208 -> :sswitch_1
        0x68ac462 -> :sswitch_0
    .end sparse-switch
.end method


# virtual methods
.method public createProbeDump()Ljava/lang/String;
    .locals 2

    .line 60
    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "\nIDD: start\nIDD: type: CinemaArchiveCreateFilmEvent \nIDD: number_of_contents: "

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    iget v1, p0, Lcom/sonymobile/album/cinema/idd/event/IddCombineActionEvent;->mNumberOfContents:I

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, " \nIDD: event_type: "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    iget-object p0, p0, Lcom/sonymobile/album/cinema/idd/event/IddCombineActionEvent;->mEventType:Ljava/lang/String;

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

    .line 45
    :try_start_0
    invoke-static {}, Lcom/sonyericsson/idd/probe/android/camera/CinemaProArchive$CinemaArchiveFilmCreated;->newBuilder()Lcom/sonyericsson/idd/probe/android/camera/CinemaProArchive$CinemaArchiveFilmCreated$Builder;

    move-result-object v0

    .line 46
    iget v1, p0, Lcom/sonymobile/album/cinema/idd/event/IddCombineActionEvent;->mNumberOfContents:I

    invoke-virtual {v0, v1}, Lcom/sonyericsson/idd/probe/android/camera/CinemaProArchive$CinemaArchiveFilmCreated$Builder;->setNumberOfContents(I)Lcom/sonyericsson/idd/probe/android/camera/CinemaProArchive$CinemaArchiveFilmCreated$Builder;

    .line 47
    iget-object v1, p0, Lcom/sonymobile/album/cinema/idd/event/IddCombineActionEvent;->mEventType:Ljava/lang/String;

    if-eqz v1, :cond_0

    .line 48
    invoke-direct {p0, v1}, Lcom/sonymobile/album/cinema/idd/event/IddCombineActionEvent;->getProbeEventType(Ljava/lang/String;)Lcom/sonyericsson/idd/probe/android/camera/CinemaProArchive$CinemaArchiveFilmCreated$CombineEventType;

    move-result-object p0

    invoke-virtual {v0, p0}, Lcom/sonyericsson/idd/probe/android/camera/CinemaProArchive$CinemaArchiveFilmCreated$Builder;->setEventType(Lcom/sonyericsson/idd/probe/android/camera/CinemaProArchive$CinemaArchiveFilmCreated$CombineEventType;)Lcom/sonyericsson/idd/probe/android/camera/CinemaProArchive$CinemaArchiveFilmCreated$Builder;

    goto :goto_0

    .line 50
    :cond_0
    const-string v1, "unknown"

    invoke-direct {p0, v1}, Lcom/sonymobile/album/cinema/idd/event/IddCombineActionEvent;->getProbeEventType(Ljava/lang/String;)Lcom/sonyericsson/idd/probe/android/camera/CinemaProArchive$CinemaArchiveFilmCreated$CombineEventType;

    move-result-object p0

    invoke-virtual {v0, p0}, Lcom/sonyericsson/idd/probe/android/camera/CinemaProArchive$CinemaArchiveFilmCreated$Builder;->setEventType(Lcom/sonyericsson/idd/probe/android/camera/CinemaProArchive$CinemaArchiveFilmCreated$CombineEventType;)Lcom/sonyericsson/idd/probe/android/camera/CinemaProArchive$CinemaArchiveFilmCreated$Builder;

    .line 52
    :goto_0
    invoke-virtual {v0}, Lcom/sonyericsson/idd/probe/android/camera/CinemaProArchive$CinemaArchiveFilmCreated$Builder;->build()Lcom/sonyericsson/idd/probe/android/camera/CinemaProArchive$CinemaArchiveFilmCreated;

    move-result-object p0
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    return-object p0

    .line 54
    :catchall_0
    const-string p0, "CinemaArchiveCreateFilmEvent build failure!"

    invoke-static {p0}, Lcom/sonymobile/album/cinema/common/idd/IddManager;->log(Ljava/lang/String;)V

    .line 55
    invoke-static {}, Lcom/sonyericsson/idd/probe/android/camera/CinemaProArchive$CinemaArchiveFilmCreated;->newBuilder()Lcom/sonyericsson/idd/probe/android/camera/CinemaProArchive$CinemaArchiveFilmCreated$Builder;

    move-result-object p0

    invoke-virtual {p0}, Lcom/sonyericsson/idd/probe/android/camera/CinemaProArchive$CinemaArchiveFilmCreated$Builder;->build()Lcom/sonyericsson/idd/probe/android/camera/CinemaProArchive$CinemaArchiveFilmCreated;

    move-result-object p0

    return-object p0
.end method

.method public events(Lcom/sonymobile/cinemapro/common/util/idd/value/IddCombineEventType;I)Lcom/sonymobile/album/cinema/idd/event/IddCombineActionEvent;
    .locals 1

    .line 37
    sget-object v0, Lcom/sonymobile/cinemapro/common/util/idd/value/IddCombineEventType;->UNKNOWN:Lcom/sonymobile/cinemapro/common/util/idd/value/IddCombineEventType;

    invoke-static {p1, v0}, Lcom/sonymobile/cinemapro/common/util/idd/value/IddValues;->toString(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/String;

    move-result-object p1

    iput-object p1, p0, Lcom/sonymobile/album/cinema/idd/event/IddCombineActionEvent;->mEventType:Ljava/lang/String;

    .line 38
    iput p2, p0, Lcom/sonymobile/album/cinema/idd/event/IddCombineActionEvent;->mNumberOfContents:I

    return-object p0
.end method

.method public send()V
    .locals 2

    .line 68
    new-instance v0, Lcom/sonymobile/album/cinema/common/idd/IddEvent;

    invoke-virtual {p0}, Lcom/sonymobile/album/cinema/idd/event/IddCombineActionEvent;->createProbeEvent()Lcom/google/protobuf/GeneratedMessageLite;

    move-result-object v1

    invoke-virtual {p0}, Lcom/sonymobile/album/cinema/idd/event/IddCombineActionEvent;->createProbeDump()Ljava/lang/String;

    move-result-object p0

    invoke-direct {v0, v1, p0}, Lcom/sonymobile/album/cinema/common/idd/IddEvent;-><init>(Lcom/google/protobuf/GeneratedMessageLite;Ljava/lang/String;)V

    invoke-static {v0}, Lcom/sonymobile/album/cinema/common/idd/IddManager;->send(Lcom/sonymobile/album/cinema/common/idd/IddEvent;)V

    return-void
.end method
