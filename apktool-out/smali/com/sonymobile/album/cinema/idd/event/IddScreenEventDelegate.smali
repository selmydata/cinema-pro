.class public Lcom/sonymobile/album/cinema/idd/event/IddScreenEventDelegate;
.super Ljava/lang/Object;
.source "IddScreenEventDelegate.java"

# interfaces
.implements Lcom/sonymobile/album/cinema/idd/event/IddScreenEventManager;


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/sonymobile/album/cinema/idd/event/IddScreenEventDelegate$Holder;
    }
.end annotation


# static fields
.field private static final KEY_HAS_OVERLAY_ACTIVITY:Ljava/lang/String;

.field private static final KEY_IS_CONFIG_CHANGE:Ljava/lang/String;

.field private static final KEY_LAUNCHED_FROM:Ljava/lang/String;

.field private static final KEY_PREFIX:Ljava/lang/String;

.field private static final KEY_SCREEN_NAME:Ljava/lang/String;

.field private static final NULL_IMPL:Lcom/sonymobile/album/cinema/idd/event/IddScreenEventManager;


# instance fields
.field private final mActivity:Ljava/lang/ref/WeakReference;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/lang/ref/WeakReference<",
            "Landroid/app/Activity;",
            ">;"
        }
    .end annotation
.end field

.field private mHasOverlayActivity:Z

.field private mIsConfigChange:Z

.field private mLaunchedFrom:Lcom/sonymobile/cinemapro/common/util/idd/value/IddScreenName;

.field private mScreenName:Lcom/sonymobile/cinemapro/common/util/idd/value/IddScreenName;

.field private mShouldSendIddEvent:Z


# direct methods
.method static constructor <clinit>()V
    .locals 3

    .line 23
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-class v1, Lcom/sonymobile/album/cinema/idd/event/IddScreenEventDelegate;

    invoke-virtual {v1}, Ljava/lang/Class;->getName()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, "."

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    sput-object v0, Lcom/sonymobile/album/cinema/idd/event/IddScreenEventDelegate;->KEY_PREFIX:Ljava/lang/String;

    .line 25
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    const-string v2, "screen_name"

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    sput-object v1, Lcom/sonymobile/album/cinema/idd/event/IddScreenEventDelegate;->KEY_SCREEN_NAME:Ljava/lang/String;

    .line 27
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    const-string v2, "launched_from"

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    sput-object v1, Lcom/sonymobile/album/cinema/idd/event/IddScreenEventDelegate;->KEY_LAUNCHED_FROM:Ljava/lang/String;

    .line 29
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    const-string v2, "is_config_change"

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    sput-object v1, Lcom/sonymobile/album/cinema/idd/event/IddScreenEventDelegate;->KEY_IS_CONFIG_CHANGE:Ljava/lang/String;

    .line 31
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, "has_overlay_activity"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    sput-object v0, Lcom/sonymobile/album/cinema/idd/event/IddScreenEventDelegate;->KEY_HAS_OVERLAY_ACTIVITY:Ljava/lang/String;

    .line 33
    new-instance v0, Lcom/sonymobile/album/cinema/idd/event/IddScreenEventDelegate$1;

    invoke-direct {v0}, Lcom/sonymobile/album/cinema/idd/event/IddScreenEventDelegate$1;-><init>()V

    sput-object v0, Lcom/sonymobile/album/cinema/idd/event/IddScreenEventDelegate;->NULL_IMPL:Lcom/sonymobile/album/cinema/idd/event/IddScreenEventManager;

    return-void
.end method

.method public constructor <init>(Landroid/app/Activity;)V
    .locals 1

    .line 76
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    const/4 v0, 0x0

    .line 58
    iput-boolean v0, p0, Lcom/sonymobile/album/cinema/idd/event/IddScreenEventDelegate;->mShouldSendIddEvent:Z

    .line 60
    iput-boolean v0, p0, Lcom/sonymobile/album/cinema/idd/event/IddScreenEventDelegate;->mIsConfigChange:Z

    .line 62
    iput-boolean v0, p0, Lcom/sonymobile/album/cinema/idd/event/IddScreenEventDelegate;->mHasOverlayActivity:Z

    .line 77
    new-instance v0, Ljava/lang/ref/WeakReference;

    invoke-direct {v0, p1}, Ljava/lang/ref/WeakReference;-><init>(Ljava/lang/Object;)V

    iput-object v0, p0, Lcom/sonymobile/album/cinema/idd/event/IddScreenEventDelegate;->mActivity:Ljava/lang/ref/WeakReference;

    return-void
.end method

.method public static get(Ljava/lang/Object;)Lcom/sonymobile/album/cinema/idd/event/IddScreenEventManager;
    .locals 1

    .line 70
    instance-of v0, p0, Lcom/sonymobile/album/cinema/idd/event/IddScreenEventDelegate$Holder;

    if-eqz v0, :cond_0

    .line 71
    check-cast p0, Lcom/sonymobile/album/cinema/idd/event/IddScreenEventDelegate$Holder;

    invoke-interface {p0}, Lcom/sonymobile/album/cinema/idd/event/IddScreenEventDelegate$Holder;->getIddScreenEventDelegate()Lcom/sonymobile/album/cinema/idd/event/IddScreenEventDelegate;

    move-result-object p0

    goto :goto_0

    :cond_0
    const/4 p0, 0x0

    :goto_0
    if-eqz p0, :cond_1

    goto :goto_1

    .line 73
    :cond_1
    sget-object p0, Lcom/sonymobile/album/cinema/idd/event/IddScreenEventDelegate;->NULL_IMPL:Lcom/sonymobile/album/cinema/idd/event/IddScreenEventManager;

    :goto_1
    return-object p0
.end method

.method private onAliveToScreen()V
    .locals 1

    .line 105
    iget-boolean v0, p0, Lcom/sonymobile/album/cinema/idd/event/IddScreenEventDelegate;->mIsConfigChange:Z

    xor-int/lit8 v0, v0, 0x1

    iput-boolean v0, p0, Lcom/sonymobile/album/cinema/idd/event/IddScreenEventDelegate;->mShouldSendIddEvent:Z

    return-void
.end method

.method private onLeaveFromScreen()V
    .locals 2

    const/4 v0, 0x0

    .line 130
    iput-boolean v0, p0, Lcom/sonymobile/album/cinema/idd/event/IddScreenEventDelegate;->mShouldSendIddEvent:Z

    .line 131
    iget-object v1, p0, Lcom/sonymobile/album/cinema/idd/event/IddScreenEventDelegate;->mActivity:Ljava/lang/ref/WeakReference;

    invoke-virtual {v1}, Ljava/lang/ref/WeakReference;->get()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Landroid/app/Activity;

    if-eqz v1, :cond_0

    .line 132
    invoke-virtual {v1}, Landroid/app/Activity;->isChangingConfigurations()Z

    move-result v1

    if-eqz v1, :cond_0

    const/4 v0, 0x1

    :cond_0
    iput-boolean v0, p0, Lcom/sonymobile/album/cinema/idd/event/IddScreenEventDelegate;->mIsConfigChange:Z

    return-void
.end method


# virtual methods
.method public onContentShown(Ljava/lang/Integer;)V
    .locals 2

    .line 138
    iget-object v0, p0, Lcom/sonymobile/album/cinema/idd/event/IddScreenEventDelegate;->mScreenName:Lcom/sonymobile/cinemapro/common/util/idd/value/IddScreenName;

    if-nez v0, :cond_0

    return-void

    .line 142
    :cond_0
    iget-boolean v0, p0, Lcom/sonymobile/album/cinema/idd/event/IddScreenEventDelegate;->mShouldSendIddEvent:Z

    if-eqz v0, :cond_3

    .line 144
    invoke-static {}, Lcom/sonymobile/album/cinema/idd/event/IddScreenEvent;->create()Lcom/sonymobile/album/cinema/idd/event/IddScreenEvent;

    move-result-object v0

    iget-object v1, p0, Lcom/sonymobile/album/cinema/idd/event/IddScreenEventDelegate;->mScreenName:Lcom/sonymobile/cinemapro/common/util/idd/value/IddScreenName;

    invoke-virtual {v0, v1}, Lcom/sonymobile/album/cinema/idd/event/IddScreenEvent;->to(Lcom/sonymobile/cinemapro/common/util/idd/value/IddScreenName;)Lcom/sonymobile/album/cinema/idd/event/IddScreenEvent;

    move-result-object v0

    .line 146
    iget-object v1, p0, Lcom/sonymobile/album/cinema/idd/event/IddScreenEventDelegate;->mLaunchedFrom:Lcom/sonymobile/cinemapro/common/util/idd/value/IddScreenName;

    if-eqz v1, :cond_1

    .line 147
    invoke-virtual {v0, v1}, Lcom/sonymobile/album/cinema/idd/event/IddScreenEvent;->from(Lcom/sonymobile/cinemapro/common/util/idd/value/IddScreenName;)Lcom/sonymobile/album/cinema/idd/event/IddScreenEvent;

    const/4 v1, 0x0

    .line 148
    iput-object v1, p0, Lcom/sonymobile/album/cinema/idd/event/IddScreenEventDelegate;->mLaunchedFrom:Lcom/sonymobile/cinemapro/common/util/idd/value/IddScreenName;

    :cond_1
    if-eqz p1, :cond_2

    .line 152
    invoke-virtual {v0, p1}, Lcom/sonymobile/album/cinema/idd/event/IddScreenEvent;->contentNum(Ljava/lang/Integer;)Lcom/sonymobile/album/cinema/idd/event/IddScreenEvent;

    .line 155
    :cond_2
    invoke-virtual {v0}, Lcom/sonymobile/album/cinema/idd/event/IddScreenEvent;->send()V

    const/4 p1, 0x0

    .line 157
    iput-boolean p1, p0, Lcom/sonymobile/album/cinema/idd/event/IddScreenEventDelegate;->mShouldSendIddEvent:Z

    :cond_3
    return-void
.end method

.method public onCreate(Landroid/os/Bundle;)V
    .locals 1

    if-eqz p1, :cond_0

    .line 82
    sget-object v0, Lcom/sonymobile/album/cinema/idd/event/IddScreenEventDelegate;->KEY_SCREEN_NAME:Ljava/lang/String;

    invoke-virtual {p1, v0}, Landroid/os/Bundle;->getSerializable(Ljava/lang/String;)Ljava/io/Serializable;

    move-result-object v0

    check-cast v0, Lcom/sonymobile/cinemapro/common/util/idd/value/IddScreenName;

    iput-object v0, p0, Lcom/sonymobile/album/cinema/idd/event/IddScreenEventDelegate;->mScreenName:Lcom/sonymobile/cinemapro/common/util/idd/value/IddScreenName;

    .line 83
    sget-object v0, Lcom/sonymobile/album/cinema/idd/event/IddScreenEventDelegate;->KEY_LAUNCHED_FROM:Ljava/lang/String;

    invoke-virtual {p1, v0}, Landroid/os/Bundle;->getSerializable(Ljava/lang/String;)Ljava/io/Serializable;

    move-result-object v0

    check-cast v0, Lcom/sonymobile/cinemapro/common/util/idd/value/IddScreenName;

    iput-object v0, p0, Lcom/sonymobile/album/cinema/idd/event/IddScreenEventDelegate;->mLaunchedFrom:Lcom/sonymobile/cinemapro/common/util/idd/value/IddScreenName;

    .line 84
    sget-object v0, Lcom/sonymobile/album/cinema/idd/event/IddScreenEventDelegate;->KEY_IS_CONFIG_CHANGE:Ljava/lang/String;

    invoke-virtual {p1, v0}, Landroid/os/Bundle;->getBoolean(Ljava/lang/String;)Z

    move-result v0

    iput-boolean v0, p0, Lcom/sonymobile/album/cinema/idd/event/IddScreenEventDelegate;->mIsConfigChange:Z

    .line 85
    sget-object v0, Lcom/sonymobile/album/cinema/idd/event/IddScreenEventDelegate;->KEY_HAS_OVERLAY_ACTIVITY:Ljava/lang/String;

    invoke-virtual {p1, v0}, Landroid/os/Bundle;->getBoolean(Ljava/lang/String;)Z

    move-result p1

    iput-boolean p1, p0, Lcom/sonymobile/album/cinema/idd/event/IddScreenEventDelegate;->mHasOverlayActivity:Z

    :cond_0
    return-void
.end method

.method public onPause()V
    .locals 1

    .line 118
    iget-boolean v0, p0, Lcom/sonymobile/album/cinema/idd/event/IddScreenEventDelegate;->mHasOverlayActivity:Z

    if-eqz v0, :cond_0

    .line 119
    invoke-direct {p0}, Lcom/sonymobile/album/cinema/idd/event/IddScreenEventDelegate;->onLeaveFromScreen()V

    :cond_0
    return-void
.end method

.method public onResume()V
    .locals 1

    .line 96
    iget-boolean v0, p0, Lcom/sonymobile/album/cinema/idd/event/IddScreenEventDelegate;->mHasOverlayActivity:Z

    if-eqz v0, :cond_0

    .line 97
    invoke-direct {p0}, Lcom/sonymobile/album/cinema/idd/event/IddScreenEventDelegate;->onAliveToScreen()V

    .line 98
    iget-boolean v0, p0, Lcom/sonymobile/album/cinema/idd/event/IddScreenEventDelegate;->mIsConfigChange:Z

    if-nez v0, :cond_0

    const/4 v0, 0x0

    .line 99
    iput-boolean v0, p0, Lcom/sonymobile/album/cinema/idd/event/IddScreenEventDelegate;->mHasOverlayActivity:Z

    :cond_0
    return-void
.end method

.method public onSaveInstanceState(Landroid/os/Bundle;)V
    .locals 2

    .line 109
    iget-object v0, p0, Lcom/sonymobile/album/cinema/idd/event/IddScreenEventDelegate;->mActivity:Ljava/lang/ref/WeakReference;

    invoke-virtual {v0}, Ljava/lang/ref/WeakReference;->get()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Landroid/app/Activity;

    if-eqz v0, :cond_0

    .line 110
    invoke-virtual {v0}, Landroid/app/Activity;->isChangingConfigurations()Z

    move-result v0

    if-eqz v0, :cond_0

    const/4 v0, 0x1

    goto :goto_0

    :cond_0
    const/4 v0, 0x0

    :goto_0
    iput-boolean v0, p0, Lcom/sonymobile/album/cinema/idd/event/IddScreenEventDelegate;->mIsConfigChange:Z

    .line 111
    sget-object v0, Lcom/sonymobile/album/cinema/idd/event/IddScreenEventDelegate;->KEY_SCREEN_NAME:Ljava/lang/String;

    iget-object v1, p0, Lcom/sonymobile/album/cinema/idd/event/IddScreenEventDelegate;->mScreenName:Lcom/sonymobile/cinemapro/common/util/idd/value/IddScreenName;

    invoke-virtual {p1, v0, v1}, Landroid/os/Bundle;->putSerializable(Ljava/lang/String;Ljava/io/Serializable;)V

    .line 112
    sget-object v0, Lcom/sonymobile/album/cinema/idd/event/IddScreenEventDelegate;->KEY_LAUNCHED_FROM:Ljava/lang/String;

    iget-object v1, p0, Lcom/sonymobile/album/cinema/idd/event/IddScreenEventDelegate;->mLaunchedFrom:Lcom/sonymobile/cinemapro/common/util/idd/value/IddScreenName;

    invoke-virtual {p1, v0, v1}, Landroid/os/Bundle;->putSerializable(Ljava/lang/String;Ljava/io/Serializable;)V

    .line 113
    sget-object v0, Lcom/sonymobile/album/cinema/idd/event/IddScreenEventDelegate;->KEY_IS_CONFIG_CHANGE:Ljava/lang/String;

    iget-boolean v1, p0, Lcom/sonymobile/album/cinema/idd/event/IddScreenEventDelegate;->mIsConfigChange:Z

    invoke-virtual {p1, v0, v1}, Landroid/os/Bundle;->putBoolean(Ljava/lang/String;Z)V

    .line 114
    sget-object v0, Lcom/sonymobile/album/cinema/idd/event/IddScreenEventDelegate;->KEY_HAS_OVERLAY_ACTIVITY:Ljava/lang/String;

    iget-boolean p0, p0, Lcom/sonymobile/album/cinema/idd/event/IddScreenEventDelegate;->mHasOverlayActivity:Z

    invoke-virtual {p1, v0, p0}, Landroid/os/Bundle;->putBoolean(Ljava/lang/String;Z)V

    return-void
.end method

.method public onStart()V
    .locals 1

    .line 90
    iget-boolean v0, p0, Lcom/sonymobile/album/cinema/idd/event/IddScreenEventDelegate;->mHasOverlayActivity:Z

    if-nez v0, :cond_0

    .line 91
    invoke-direct {p0}, Lcom/sonymobile/album/cinema/idd/event/IddScreenEventDelegate;->onAliveToScreen()V

    :cond_0
    return-void
.end method

.method public onStartOverlayActivity()V
    .locals 1

    const/4 v0, 0x1

    .line 175
    iput-boolean v0, p0, Lcom/sonymobile/album/cinema/idd/event/IddScreenEventDelegate;->mHasOverlayActivity:Z

    return-void
.end method

.method public onStop()V
    .locals 1

    .line 124
    iget-boolean v0, p0, Lcom/sonymobile/album/cinema/idd/event/IddScreenEventDelegate;->mHasOverlayActivity:Z

    if-nez v0, :cond_0

    .line 125
    invoke-direct {p0}, Lcom/sonymobile/album/cinema/idd/event/IddScreenEventDelegate;->onLeaveFromScreen()V

    :cond_0
    return-void
.end method

.method public setLaunchedFrom(Lcom/sonymobile/cinemapro/common/util/idd/value/IddScreenName;)V
    .locals 1

    .line 168
    iget-boolean v0, p0, Lcom/sonymobile/album/cinema/idd/event/IddScreenEventDelegate;->mIsConfigChange:Z

    if-nez v0, :cond_0

    .line 169
    iput-object p1, p0, Lcom/sonymobile/album/cinema/idd/event/IddScreenEventDelegate;->mLaunchedFrom:Lcom/sonymobile/cinemapro/common/util/idd/value/IddScreenName;

    :cond_0
    return-void
.end method

.method public setScreenName(Lcom/sonymobile/cinemapro/common/util/idd/value/IddScreenName;)V
    .locals 0

    .line 163
    iput-object p1, p0, Lcom/sonymobile/album/cinema/idd/event/IddScreenEventDelegate;->mScreenName:Lcom/sonymobile/cinemapro/common/util/idd/value/IddScreenName;

    return-void
.end method
