.class public Lcom/sonyericsson/album/idd/IddCinemaScreenEventDelegate;
.super Ljava/lang/Object;
.source "IddCinemaScreenEventDelegate.java"


# instance fields
.field private mLaunchedFrom:Lcom/sonyericsson/album/idd/IddCinemaScreenName;

.field private mScreenName:Lcom/sonyericsson/album/idd/IddCinemaScreenName;

.field private mShouldSendIddEvent:Z


# direct methods
.method public constructor <init>()V
    .locals 1

    .line 12
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    const/4 v0, 0x0

    .line 14
    iput-boolean v0, p0, Lcom/sonyericsson/album/idd/IddCinemaScreenEventDelegate;->mShouldSendIddEvent:Z

    return-void
.end method


# virtual methods
.method public onStart()V
    .locals 1

    const/4 v0, 0x1

    .line 21
    iput-boolean v0, p0, Lcom/sonyericsson/album/idd/IddCinemaScreenEventDelegate;->mShouldSendIddEvent:Z

    return-void
.end method

.method public onStop()V
    .locals 1

    const/4 v0, 0x0

    .line 25
    iput-boolean v0, p0, Lcom/sonyericsson/album/idd/IddCinemaScreenEventDelegate;->mShouldSendIddEvent:Z

    const/4 v0, 0x0

    .line 26
    iput-object v0, p0, Lcom/sonyericsson/album/idd/IddCinemaScreenEventDelegate;->mLaunchedFrom:Lcom/sonyericsson/album/idd/IddCinemaScreenName;

    return-void
.end method

.method public setLaunchedFrom(Lcom/sonyericsson/album/idd/IddCinemaScreenName;)V
    .locals 0

    .line 52
    iput-object p1, p0, Lcom/sonyericsson/album/idd/IddCinemaScreenEventDelegate;->mLaunchedFrom:Lcom/sonyericsson/album/idd/IddCinemaScreenName;

    return-void
.end method

.method public trackScreenEventIfNeed(Ljava/lang/String;)Z
    .locals 2

    const/4 v0, 0x0

    if-nez p1, :cond_0

    return v0

    .line 34
    :cond_0
    invoke-static {p1}, Lcom/sonyericsson/album/idd/IddCinemaHelper;->getContentTypes(Ljava/lang/String;)Landroid/util/Pair;

    move-result-object p1

    if-eqz p1, :cond_3

    .line 36
    iget-object p1, p1, Landroid/util/Pair;->first:Ljava/lang/Object;

    check-cast p1, Lcom/sonyericsson/album/idd/IddCinemaScreenName;

    iput-object p1, p0, Lcom/sonyericsson/album/idd/IddCinemaScreenEventDelegate;->mScreenName:Lcom/sonyericsson/album/idd/IddCinemaScreenName;

    .line 38
    iget-boolean p1, p0, Lcom/sonyericsson/album/idd/IddCinemaScreenEventDelegate;->mShouldSendIddEvent:Z

    if-eqz p1, :cond_2

    .line 39
    invoke-static {}, Lcom/sonyericsson/album/idd/IddCinemaScreenEvent;->create()Lcom/sonyericsson/album/idd/IddCinemaScreenEvent;

    move-result-object p1

    iget-object v1, p0, Lcom/sonyericsson/album/idd/IddCinemaScreenEventDelegate;->mScreenName:Lcom/sonyericsson/album/idd/IddCinemaScreenName;

    invoke-virtual {p1, v1}, Lcom/sonyericsson/album/idd/IddCinemaScreenEvent;->to(Lcom/sonyericsson/album/idd/IddCinemaScreenName;)Lcom/sonyericsson/album/idd/IddCinemaScreenEvent;

    move-result-object p1

    .line 40
    iget-object v1, p0, Lcom/sonyericsson/album/idd/IddCinemaScreenEventDelegate;->mLaunchedFrom:Lcom/sonyericsson/album/idd/IddCinemaScreenName;

    if-eqz v1, :cond_1

    .line 41
    invoke-virtual {p1, v1}, Lcom/sonyericsson/album/idd/IddCinemaScreenEvent;->from(Lcom/sonyericsson/album/idd/IddCinemaScreenName;)Lcom/sonyericsson/album/idd/IddCinemaScreenEvent;

    .line 43
    :cond_1
    invoke-virtual {p1}, Lcom/sonyericsson/album/idd/IddCinemaScreenEvent;->trackEvent()V

    .line 44
    iput-boolean v0, p0, Lcom/sonyericsson/album/idd/IddCinemaScreenEventDelegate;->mShouldSendIddEvent:Z

    :cond_2
    const/4 p0, 0x1

    return p0

    :cond_3
    return v0
.end method
