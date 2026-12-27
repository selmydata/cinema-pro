.class public Lcom/sonymobile/album/cinema/idd/event/IddActionRotateEvent;
.super Ljava/lang/Object;
.source "IddActionRotateEvent.java"


# static fields
.field private static final EVENT_NAME:Ljava/lang/String; = "CinemaArchiveActionRotate"


# instance fields
.field private mDirection:Ljava/lang/String;
    .annotation runtime Lcom/google/gson/annotations/SerializedName;
        value = "rotation"
    .end annotation
.end field


# direct methods
.method public constructor <init>(Lcom/sonymobile/cinemapro/common/util/idd/value/IddRotateDirection;)V
    .locals 1

    .line 23
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 24
    sget-object v0, Lcom/sonymobile/cinemapro/common/util/idd/value/IddRotateDirection;->UNKNOWN:Lcom/sonymobile/cinemapro/common/util/idd/value/IddRotateDirection;

    invoke-static {p1, v0}, Lcom/sonymobile/cinemapro/common/util/idd/value/IddValues;->toString(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/String;

    move-result-object p1

    iput-object p1, p0, Lcom/sonymobile/album/cinema/idd/event/IddActionRotateEvent;->mDirection:Ljava/lang/String;

    return-void
.end method

.method public static create()Lcom/sonymobile/album/cinema/idd/event/IddActionRotateEvent;
    .locals 2

    .line 20
    new-instance v0, Lcom/sonymobile/album/cinema/idd/event/IddActionRotateEvent;

    const/4 v1, 0x0

    invoke-direct {v0, v1}, Lcom/sonymobile/album/cinema/idd/event/IddActionRotateEvent;-><init>(Lcom/sonymobile/cinemapro/common/util/idd/value/IddRotateDirection;)V

    return-object v0
.end method


# virtual methods
.method public send()V
    .locals 0

    return-void
.end method

.method public setDirection(Lcom/sonymobile/cinemapro/common/util/idd/value/IddRotateDirection;)Lcom/sonymobile/album/cinema/idd/event/IddActionRotateEvent;
    .locals 1

    .line 28
    sget-object v0, Lcom/sonymobile/cinemapro/common/util/idd/value/IddRotateDirection;->UNKNOWN:Lcom/sonymobile/cinemapro/common/util/idd/value/IddRotateDirection;

    invoke-static {p1, v0}, Lcom/sonymobile/cinemapro/common/util/idd/value/IddValues;->toString(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/String;

    move-result-object p1

    iput-object p1, p0, Lcom/sonymobile/album/cinema/idd/event/IddActionRotateEvent;->mDirection:Ljava/lang/String;

    return-object p0
.end method
