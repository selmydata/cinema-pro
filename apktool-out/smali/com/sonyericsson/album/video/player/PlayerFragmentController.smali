.class public Lcom/sonyericsson/album/video/player/PlayerFragmentController;
.super Ljava/lang/Object;
.source "PlayerFragmentController.java"


# instance fields
.field private final mActivity:Landroid/app/Activity;

.field private mAutoStart:Z

.field private final mFragmentManager:Landroid/app/FragmentManager;

.field private final mIntentParameterHolder:Lcom/sonyericsson/album/video/player/IntentParameterHolder;

.field private mIsAddRouteListener:Z

.field private mIsBackgroundScanStarted:Z

.field private mIsInitialized:Z

.field private mNeedReplacePlayerFragment:Z

.field private final mPlaybackTracker:Lcom/sonyericsson/album/video/player/PlaybackTracker;

.field private final mPlayerTransitionManager:Lcom/sonyericsson/album/video/player/PlayerTransitionManager;

.field private mStorageBroadcastReceiver:Lcom/sonyericsson/album/video/player/StorageBroadcastReceiver;

.field private final mStorageListner:Lcom/sonyericsson/album/video/player/StorageBroadcastReceiver$Listener;


# direct methods
.method static bridge synthetic -$$Nest$fgetmActivity(Lcom/sonyericsson/album/video/player/PlayerFragmentController;)Landroid/app/Activity;
    .locals 0

    iget-object p0, p0, Lcom/sonyericsson/album/video/player/PlayerFragmentController;->mActivity:Landroid/app/Activity;

    return-object p0
.end method

.method static bridge synthetic -$$Nest$fgetmPlayerTransitionManager(Lcom/sonyericsson/album/video/player/PlayerFragmentController;)Lcom/sonyericsson/album/video/player/PlayerTransitionManager;
    .locals 0

    iget-object p0, p0, Lcom/sonyericsson/album/video/player/PlayerFragmentController;->mPlayerTransitionManager:Lcom/sonyericsson/album/video/player/PlayerTransitionManager;

    return-object p0
.end method

.method public constructor <init>(Landroid/app/Activity;Landroid/app/FragmentManager;Lcom/sonyericsson/album/video/player/PlayerTransitionManager;)V
    .locals 1

    .line 55
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 23
    new-instance v0, Lcom/sonyericsson/album/video/player/PlayerFragmentController$1;

    invoke-direct {v0, p0}, Lcom/sonyericsson/album/video/player/PlayerFragmentController$1;-><init>(Lcom/sonyericsson/album/video/player/PlayerFragmentController;)V

    iput-object v0, p0, Lcom/sonyericsson/album/video/player/PlayerFragmentController;->mStorageListner:Lcom/sonyericsson/album/video/player/StorageBroadcastReceiver$Listener;

    const/4 v0, 0x1

    .line 50
    iput-boolean v0, p0, Lcom/sonyericsson/album/video/player/PlayerFragmentController;->mAutoStart:Z

    if-eqz p1, :cond_0

    if-eqz p2, :cond_0

    if-eqz p3, :cond_0

    .line 59
    iput-object p2, p0, Lcom/sonyericsson/album/video/player/PlayerFragmentController;->mFragmentManager:Landroid/app/FragmentManager;

    .line 60
    iput-object p1, p0, Lcom/sonyericsson/album/video/player/PlayerFragmentController;->mActivity:Landroid/app/Activity;

    .line 61
    iput-object p3, p0, Lcom/sonyericsson/album/video/player/PlayerFragmentController;->mPlayerTransitionManager:Lcom/sonyericsson/album/video/player/PlayerTransitionManager;

    .line 62
    new-instance p2, Lcom/sonyericsson/album/video/player/IntentParameterHolder;

    invoke-direct {p2, p1}, Lcom/sonyericsson/album/video/player/IntentParameterHolder;-><init>(Landroid/content/Context;)V

    iput-object p2, p0, Lcom/sonyericsson/album/video/player/PlayerFragmentController;->mIntentParameterHolder:Lcom/sonyericsson/album/video/player/IntentParameterHolder;

    .line 63
    new-instance p2, Lcom/sonyericsson/album/video/player/PlaybackTracker;

    invoke-direct {p2, p1}, Lcom/sonyericsson/album/video/player/PlaybackTracker;-><init>(Landroid/content/Context;)V

    iput-object p2, p0, Lcom/sonyericsson/album/video/player/PlayerFragmentController;->mPlaybackTracker:Lcom/sonyericsson/album/video/player/PlaybackTracker;

    return-void

    .line 57
    :cond_0
    new-instance p0, Ljava/lang/IllegalArgumentException;

    const-string p1, "Params is null"

    invoke-direct {p0, p1}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    throw p0
.end method

.method private addMediaRouteListenerIfNeed()V
    .locals 1

    .line 237
    iget-boolean v0, p0, Lcom/sonyericsson/album/video/player/PlayerFragmentController;->mIsAddRouteListener:Z

    if-nez v0, :cond_0

    const/4 v0, 0x1

    .line 238
    iput-boolean v0, p0, Lcom/sonyericsson/album/video/player/PlayerFragmentController;->mIsAddRouteListener:Z

    :cond_0
    return-void
.end method

.method private registerBackgroundScanClientIfNeed()V
    .locals 1

    .line 225
    iget-boolean v0, p0, Lcom/sonyericsson/album/video/player/PlayerFragmentController;->mIsBackgroundScanStarted:Z

    if-nez v0, :cond_0

    const/4 v0, 0x1

    .line 226
    iput-boolean v0, p0, Lcom/sonyericsson/album/video/player/PlayerFragmentController;->mIsBackgroundScanStarted:Z

    :cond_0
    return-void
.end method

.method private removeCapability(Z)V
    .locals 0

    if-eqz p1, :cond_0

    .line 250
    iget-object p1, p0, Lcom/sonyericsson/album/video/player/PlayerFragmentController;->mIntentParameterHolder:Lcom/sonyericsson/album/video/player/IntentParameterHolder;

    invoke-virtual {p1}, Lcom/sonyericsson/album/video/player/IntentParameterHolder;->getIntent()Landroid/content/Intent;

    move-result-object p1

    if-eqz p1, :cond_0

    .line 252
    iget-object p0, p0, Lcom/sonyericsson/album/video/player/PlayerFragmentController;->mIntentParameterHolder:Lcom/sonyericsson/album/video/player/IntentParameterHolder;

    const-string p1, "capability_prefs"

    invoke-virtual {p0, p1}, Lcom/sonyericsson/album/video/player/IntentParameterHolder;->removeExtra(Ljava/lang/String;)V

    :cond_0
    return-void
.end method

.method private removeMediaRouteListenerIfNeed()V
    .locals 1

    .line 243
    iget-boolean v0, p0, Lcom/sonyericsson/album/video/player/PlayerFragmentController;->mIsAddRouteListener:Z

    if-eqz v0, :cond_0

    const/4 v0, 0x0

    .line 244
    iput-boolean v0, p0, Lcom/sonyericsson/album/video/player/PlayerFragmentController;->mIsAddRouteListener:Z

    :cond_0
    return-void
.end method

.method private startReplacePlayerFragment(Z)V
    .locals 2

    .line 258
    iget-object v0, p0, Lcom/sonyericsson/album/video/player/PlayerFragmentController;->mIntentParameterHolder:Lcom/sonyericsson/album/video/player/IntentParameterHolder;

    invoke-virtual {v0}, Lcom/sonyericsson/album/video/player/IntentParameterHolder;->getIntent()Landroid/content/Intent;

    move-result-object v0

    if-eqz v0, :cond_0

    .line 259
    iget-object v0, p0, Lcom/sonyericsson/album/video/player/PlayerFragmentController;->mIntentParameterHolder:Lcom/sonyericsson/album/video/player/IntentParameterHolder;

    const-string v1, "key_check_remote_playback"

    invoke-virtual {v0, v1, p1}, Lcom/sonyericsson/album/video/player/IntentParameterHolder;->putExtra(Ljava/lang/String;Z)Landroid/content/Intent;

    .line 261
    iget-object p1, p0, Lcom/sonyericsson/album/video/player/PlayerFragmentController;->mIntentParameterHolder:Lcom/sonyericsson/album/video/player/IntentParameterHolder;

    const-string v0, "key_auto_start"

    iget-boolean v1, p0, Lcom/sonyericsson/album/video/player/PlayerFragmentController;->mAutoStart:Z

    invoke-virtual {p1, v0, v1}, Lcom/sonyericsson/album/video/player/IntentParameterHolder;->putExtra(Ljava/lang/String;Z)Landroid/content/Intent;

    .line 262
    iget-object p1, p0, Lcom/sonyericsson/album/video/player/PlayerFragmentController;->mPlayerTransitionManager:Lcom/sonyericsson/album/video/player/PlayerTransitionManager;

    iget-object v0, p0, Lcom/sonyericsson/album/video/player/PlayerFragmentController;->mActivity:Landroid/app/Activity;

    iget-object p0, p0, Lcom/sonyericsson/album/video/player/PlayerFragmentController;->mIntentParameterHolder:Lcom/sonyericsson/album/video/player/IntentParameterHolder;

    invoke-virtual {p0}, Lcom/sonyericsson/album/video/player/IntentParameterHolder;->getIntent()Landroid/content/Intent;

    move-result-object p0

    invoke-virtual {p1, v0, p0}, Lcom/sonyericsson/album/video/player/PlayerTransitionManager;->start(Landroid/app/Activity;Landroid/content/Intent;)Z

    :cond_0
    return-void
.end method

.method private unregisterBackgroundScanClientIfNeed()V
    .locals 1

    .line 231
    iget-boolean v0, p0, Lcom/sonyericsson/album/video/player/PlayerFragmentController;->mIsBackgroundScanStarted:Z

    if-eqz v0, :cond_0

    const/4 v0, 0x0

    .line 232
    iput-boolean v0, p0, Lcom/sonyericsson/album/video/player/PlayerFragmentController;->mIsBackgroundScanStarted:Z

    :cond_0
    return-void
.end method


# virtual methods
.method public finishPlayback()V
    .locals 1

    .line 91
    invoke-direct {p0}, Lcom/sonyericsson/album/video/player/PlayerFragmentController;->removeMediaRouteListenerIfNeed()V

    .line 92
    invoke-direct {p0}, Lcom/sonyericsson/album/video/player/PlayerFragmentController;->unregisterBackgroundScanClientIfNeed()V

    .line 94
    iget-object v0, p0, Lcom/sonyericsson/album/video/player/PlayerFragmentController;->mStorageBroadcastReceiver:Lcom/sonyericsson/album/video/player/StorageBroadcastReceiver;

    if-eqz v0, :cond_0

    .line 95
    invoke-virtual {v0}, Lcom/sonyericsson/album/video/player/StorageBroadcastReceiver;->unregister()V

    const/4 v0, 0x0

    .line 96
    iput-object v0, p0, Lcom/sonyericsson/album/video/player/PlayerFragmentController;->mStorageBroadcastReceiver:Lcom/sonyericsson/album/video/player/StorageBroadcastReceiver;

    .line 99
    :cond_0
    iget-object v0, p0, Lcom/sonyericsson/album/video/player/PlayerFragmentController;->mIntentParameterHolder:Lcom/sonyericsson/album/video/player/IntentParameterHolder;

    invoke-virtual {v0}, Lcom/sonyericsson/album/video/player/IntentParameterHolder;->clear()V

    const/4 v0, 0x0

    .line 100
    iput-boolean v0, p0, Lcom/sonyericsson/album/video/player/PlayerFragmentController;->mIsInitialized:Z

    .line 102
    iget-object p0, p0, Lcom/sonyericsson/album/video/player/PlayerFragmentController;->mPlaybackTracker:Lcom/sonyericsson/album/video/player/PlaybackTracker;

    invoke-virtual {p0}, Lcom/sonyericsson/album/video/player/PlaybackTracker;->stopPlaybackTrack()V

    return-void
.end method

.method public getIntent()Landroid/content/Intent;
    .locals 0

    .line 203
    iget-object p0, p0, Lcom/sonyericsson/album/video/player/PlayerFragmentController;->mIntentParameterHolder:Lcom/sonyericsson/album/video/player/IntentParameterHolder;

    invoke-virtual {p0}, Lcom/sonyericsson/album/video/player/IntentParameterHolder;->getIntent()Landroid/content/Intent;

    move-result-object p0

    return-object p0
.end method

.method public getPlayerFragment()Lcom/sonyericsson/album/video/player/PlayerFragment;
    .locals 1

    .line 221
    iget-object p0, p0, Lcom/sonyericsson/album/video/player/PlayerFragmentController;->mFragmentManager:Landroid/app/FragmentManager;

    const-string v0, "PlayerFragment"

    invoke-virtual {p0, v0}, Landroid/app/FragmentManager;->findFragmentByTag(Ljava/lang/String;)Landroid/app/Fragment;

    move-result-object p0

    check-cast p0, Lcom/sonyericsson/album/video/player/PlayerFragment;

    return-object p0
.end method

.method public hasFocus()Z
    .locals 1

    .line 207
    invoke-virtual {p0}, Lcom/sonyericsson/album/video/player/PlayerFragmentController;->getPlayerFragment()Lcom/sonyericsson/album/video/player/PlayerFragment;

    move-result-object p0

    const/4 v0, 0x0

    if-nez p0, :cond_0

    return v0

    .line 212
    :cond_0
    invoke-virtual {p0}, Landroid/app/Fragment;->getView()Landroid/view/View;

    move-result-object p0

    if-nez p0, :cond_1

    return v0

    .line 217
    :cond_1
    invoke-virtual {p0}, Landroid/view/View;->hasFocus()Z

    move-result p0

    return p0
.end method

.method public initPlayback(Landroid/content/Intent;)V
    .locals 1

    .line 71
    iget-boolean v0, p0, Lcom/sonyericsson/album/video/player/PlayerFragmentController;->mIsInitialized:Z

    if-eqz v0, :cond_0

    return-void

    :cond_0
    const/4 v0, 0x1

    .line 75
    iput-boolean v0, p0, Lcom/sonyericsson/album/video/player/PlayerFragmentController;->mIsInitialized:Z

    .line 77
    invoke-direct {p0}, Lcom/sonyericsson/album/video/player/PlayerFragmentController;->registerBackgroundScanClientIfNeed()V

    .line 78
    invoke-direct {p0}, Lcom/sonyericsson/album/video/player/PlayerFragmentController;->addMediaRouteListenerIfNeed()V

    .line 80
    invoke-virtual {p0, p1}, Lcom/sonyericsson/album/video/player/PlayerFragmentController;->updatePlaybackIntent(Landroid/content/Intent;)V

    .line 82
    iget-object p0, p0, Lcom/sonyericsson/album/video/player/PlayerFragmentController;->mPlaybackTracker:Lcom/sonyericsson/album/video/player/PlaybackTracker;

    invoke-virtual {p0}, Lcom/sonyericsson/album/video/player/PlaybackTracker;->startPlaybackTrack()V

    return-void
.end method

.method public isInitialized()Z
    .locals 0

    .line 123
    iget-boolean p0, p0, Lcom/sonyericsson/album/video/player/PlayerFragmentController;->mIsInitialized:Z

    return p0
.end method

.method public onError()V
    .locals 3

    .line 171
    invoke-virtual {p0}, Lcom/sonyericsson/album/video/player/PlayerFragmentController;->getPlayerFragment()Lcom/sonyericsson/album/video/player/PlayerFragment;

    move-result-object v0

    if-eqz v0, :cond_0

    .line 173
    new-instance v1, Landroid/os/Bundle;

    invoke-direct {v1}, Landroid/os/Bundle;-><init>()V

    .line 174
    iget-object p0, p0, Lcom/sonyericsson/album/video/player/PlayerFragmentController;->mActivity:Landroid/app/Activity;

    sget v2, Lcom/sonyericsson/album/video/R$string;->video_playback_error_generic_failure_txt:I

    .line 175
    invoke-virtual {p0, v2}, Landroid/app/Activity;->getString(I)Ljava/lang/String;

    move-result-object p0

    .line 174
    const-string v2, "error_message"

    invoke-virtual {v1, v2, p0}, Landroid/os/Bundle;->putString(Ljava/lang/String;Ljava/lang/String;)V

    .line 176
    invoke-virtual {v0, v1}, Lcom/sonyericsson/album/video/player/PlayerFragment;->onPlaybackError(Landroid/os/Bundle;)V

    :cond_0
    return-void
.end method

.method public onKeyDown(ILandroid/view/KeyEvent;)Z
    .locals 0

    .line 181
    invoke-virtual {p0}, Lcom/sonyericsson/album/video/player/PlayerFragmentController;->getPlayerFragment()Lcom/sonyericsson/album/video/player/PlayerFragment;

    move-result-object p0

    if-nez p0, :cond_0

    const/4 p0, 0x0

    return p0

    .line 185
    :cond_0
    invoke-virtual {p0, p1, p2}, Lcom/sonyericsson/album/video/player/PlayerFragment;->onKeyDown(ILandroid/view/KeyEvent;)Z

    move-result p0

    return p0
.end method

.method public onKeyUp(ILandroid/view/KeyEvent;)Z
    .locals 0

    .line 189
    invoke-virtual {p0}, Lcom/sonyericsson/album/video/player/PlayerFragmentController;->getPlayerFragment()Lcom/sonyericsson/album/video/player/PlayerFragment;

    move-result-object p0

    if-nez p0, :cond_0

    const/4 p0, 0x0

    return p0

    .line 193
    :cond_0
    invoke-virtual {p0, p1, p2}, Lcom/sonyericsson/album/video/player/PlayerFragment;->onKeyUp(ILandroid/view/KeyEvent;)Z

    move-result p0

    return p0
.end method

.method public onPause()V
    .locals 0

    return-void
.end method

.method public onResume()V
    .locals 2

    .line 131
    iget-object v0, p0, Lcom/sonyericsson/album/video/player/PlayerFragmentController;->mStorageBroadcastReceiver:Lcom/sonyericsson/album/video/player/StorageBroadcastReceiver;

    const/4 v1, 0x0

    if-eqz v0, :cond_0

    .line 132
    invoke-virtual {v0, v1}, Lcom/sonyericsson/album/video/player/StorageBroadcastReceiver;->setSavedInstanceStateCalled(Z)V

    .line 135
    :cond_0
    invoke-virtual {p0}, Lcom/sonyericsson/album/video/player/PlayerFragmentController;->getPlayerFragment()Lcom/sonyericsson/album/video/player/PlayerFragment;

    move-result-object v0

    if-nez v0, :cond_1

    return-void

    .line 139
    :cond_1
    iget-boolean v0, p0, Lcom/sonyericsson/album/video/player/PlayerFragmentController;->mNeedReplacePlayerFragment:Z

    if-eqz v0, :cond_2

    const/4 v0, 0x1

    .line 140
    invoke-direct {p0, v0}, Lcom/sonyericsson/album/video/player/PlayerFragmentController;->startReplacePlayerFragment(Z)V

    .line 141
    iput-boolean v1, p0, Lcom/sonyericsson/album/video/player/PlayerFragmentController;->mNeedReplacePlayerFragment:Z

    :cond_2
    return-void
.end method

.method public onSaveInstanceState(Landroid/os/Bundle;)V
    .locals 0

    .line 197
    iget-object p0, p0, Lcom/sonyericsson/album/video/player/PlayerFragmentController;->mStorageBroadcastReceiver:Lcom/sonyericsson/album/video/player/StorageBroadcastReceiver;

    if-eqz p0, :cond_0

    const/4 p1, 0x1

    .line 198
    invoke-virtual {p0, p1}, Lcom/sonyericsson/album/video/player/StorageBroadcastReceiver;->setSavedInstanceStateCalled(Z)V

    :cond_0
    return-void
.end method

.method public onStart()V
    .locals 1

    .line 155
    invoke-virtual {p0}, Lcom/sonyericsson/album/video/player/PlayerFragmentController;->getPlayerFragment()Lcom/sonyericsson/album/video/player/PlayerFragment;

    move-result-object v0

    if-nez v0, :cond_0

    return-void

    .line 158
    :cond_0
    invoke-direct {p0}, Lcom/sonyericsson/album/video/player/PlayerFragmentController;->addMediaRouteListenerIfNeed()V

    .line 159
    invoke-direct {p0}, Lcom/sonyericsson/album/video/player/PlayerFragmentController;->registerBackgroundScanClientIfNeed()V

    return-void
.end method

.method public onStop()V
    .locals 0

    .line 166
    invoke-direct {p0}, Lcom/sonyericsson/album/video/player/PlayerFragmentController;->removeMediaRouteListenerIfNeed()V

    .line 167
    invoke-direct {p0}, Lcom/sonyericsson/album/video/player/PlayerFragmentController;->unregisterBackgroundScanClientIfNeed()V

    return-void
.end method

.method public updatePlaybackIntent(Landroid/content/Intent;)V
    .locals 3

    .line 106
    iget-boolean v0, p0, Lcom/sonyericsson/album/video/player/PlayerFragmentController;->mIsInitialized:Z

    if-nez v0, :cond_0

    return-void

    .line 110
    :cond_0
    iget-object v0, p0, Lcom/sonyericsson/album/video/player/PlayerFragmentController;->mIntentParameterHolder:Lcom/sonyericsson/album/video/player/IntentParameterHolder;

    invoke-virtual {v0, p1}, Lcom/sonyericsson/album/video/player/IntentParameterHolder;->setInitParameter(Landroid/content/Intent;)V

    .line 112
    iget-object p1, p0, Lcom/sonyericsson/album/video/player/PlayerFragmentController;->mStorageBroadcastReceiver:Lcom/sonyericsson/album/video/player/StorageBroadcastReceiver;

    if-eqz p1, :cond_1

    .line 113
    invoke-virtual {p1}, Lcom/sonyericsson/album/video/player/StorageBroadcastReceiver;->unregister()V

    const/4 p1, 0x0

    .line 114
    iput-object p1, p0, Lcom/sonyericsson/album/video/player/PlayerFragmentController;->mStorageBroadcastReceiver:Lcom/sonyericsson/album/video/player/StorageBroadcastReceiver;

    .line 117
    :cond_1
    new-instance p1, Lcom/sonyericsson/album/video/player/StorageBroadcastReceiver;

    iget-object v0, p0, Lcom/sonyericsson/album/video/player/PlayerFragmentController;->mActivity:Landroid/app/Activity;

    iget-object v1, p0, Lcom/sonyericsson/album/video/player/PlayerFragmentController;->mStorageListner:Lcom/sonyericsson/album/video/player/StorageBroadcastReceiver$Listener;

    iget-object v2, p0, Lcom/sonyericsson/album/video/player/PlayerFragmentController;->mIntentParameterHolder:Lcom/sonyericsson/album/video/player/IntentParameterHolder;

    .line 118
    invoke-virtual {v2}, Lcom/sonyericsson/album/video/player/IntentParameterHolder;->getIntent()Landroid/content/Intent;

    move-result-object v2

    invoke-direct {p1, v0, v1, v2, p0}, Lcom/sonyericsson/album/video/player/StorageBroadcastReceiver;-><init>(Landroid/app/Activity;Lcom/sonyericsson/album/video/player/StorageBroadcastReceiver$Listener;Landroid/content/Intent;Lcom/sonyericsson/album/video/player/PlayerFragmentController;)V

    iput-object p1, p0, Lcom/sonyericsson/album/video/player/PlayerFragmentController;->mStorageBroadcastReceiver:Lcom/sonyericsson/album/video/player/StorageBroadcastReceiver;

    .line 119
    invoke-virtual {p1}, Lcom/sonyericsson/album/video/player/StorageBroadcastReceiver;->register()V

    return-void
.end method
