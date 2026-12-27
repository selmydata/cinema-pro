.class Lcom/sonymobile/album/cinema/ui/project/ClipCombineDelegate;
.super Ljava/lang/Object;
.source "ClipCombineDelegate.java"

# interfaces
.implements Landroid/content/ServiceConnection;


# static fields
.field public static final REQUEST_COMBINE_CLIP:I = 0x3e8


# instance fields
.field private mContext:Landroid/content/Context;

.field private final mFragment:Landroidx/fragment/app/Fragment;

.field private mService:Lcom/sonymobile/album/cinema/service/IVideoCombineService;


# direct methods
.method public constructor <init>(Landroidx/fragment/app/Fragment;)V
    .locals 0

    .line 40
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 41
    iput-object p1, p0, Lcom/sonymobile/album/cinema/ui/project/ClipCombineDelegate;->mFragment:Landroidx/fragment/app/Fragment;

    return-void
.end method

.method private getPendingIntent()Landroid/app/PendingIntent;
    .locals 2

    .line 93
    iget-object v0, p0, Lcom/sonymobile/album/cinema/ui/project/ClipCombineDelegate;->mContext:Landroid/content/Context;

    invoke-static {v0}, Landroidx/core/app/TaskStackBuilder;->create(Landroid/content/Context;)Landroidx/core/app/TaskStackBuilder;

    move-result-object v0

    iget-object p0, p0, Lcom/sonymobile/album/cinema/ui/project/ClipCombineDelegate;->mFragment:Landroidx/fragment/app/Fragment;

    .line 94
    invoke-virtual {p0}, Landroidx/fragment/app/Fragment;->getActivity()Landroidx/fragment/app/FragmentActivity;

    move-result-object p0

    invoke-virtual {p0}, Landroidx/fragment/app/FragmentActivity;->getIntent()Landroid/content/Intent;

    move-result-object p0

    invoke-virtual {v0, p0}, Landroidx/core/app/TaskStackBuilder;->addNextIntentWithParentStack(Landroid/content/Intent;)Landroidx/core/app/TaskStackBuilder;

    move-result-object p0

    const/16 v0, 0x28b

    const/high16 v1, 0xc000000

    .line 95
    invoke-virtual {p0, v0, v1}, Landroidx/core/app/TaskStackBuilder;->getPendingIntent(II)Landroid/app/PendingIntent;

    move-result-object p0

    return-object p0
.end method

.method private isCombiningCombineService()Z
    .locals 0

    .line 86
    :try_start_0
    iget-object p0, p0, Lcom/sonymobile/album/cinema/ui/project/ClipCombineDelegate;->mService:Lcom/sonymobile/album/cinema/service/IVideoCombineService;

    invoke-interface {p0}, Lcom/sonymobile/album/cinema/service/IVideoCombineService;->isCombining()Z

    move-result p0
    :try_end_0
    .catch Landroid/os/RemoteException; {:try_start_0 .. :try_end_0} :catch_0

    return p0

    :catch_0
    const/4 p0, 0x0

    return p0
.end method


# virtual methods
.method public onAttach(Landroid/content/Context;)V
    .locals 0

    .line 45
    iput-object p1, p0, Lcom/sonymobile/album/cinema/ui/project/ClipCombineDelegate;->mContext:Landroid/content/Context;

    return-void
.end method

.method public onDetach()V
    .locals 1

    const/4 v0, 0x0

    .line 59
    iput-object v0, p0, Lcom/sonymobile/album/cinema/ui/project/ClipCombineDelegate;->mContext:Landroid/content/Context;

    return-void
.end method

.method public onServiceConnected(Landroid/content/ComponentName;Landroid/os/IBinder;)V
    .locals 0

    .line 71
    check-cast p2, Lcom/sonymobile/album/cinema/service/IVideoCombineService;

    iput-object p2, p0, Lcom/sonymobile/album/cinema/ui/project/ClipCombineDelegate;->mService:Lcom/sonymobile/album/cinema/service/IVideoCombineService;

    .line 72
    invoke-direct {p0}, Lcom/sonymobile/album/cinema/ui/project/ClipCombineDelegate;->isCombiningCombineService()Z

    move-result p1

    if-eqz p1, :cond_0

    .line 73
    iget-object p1, p0, Lcom/sonymobile/album/cinema/ui/project/ClipCombineDelegate;->mFragment:Landroidx/fragment/app/Fragment;

    iget-object p2, p0, Lcom/sonymobile/album/cinema/ui/project/ClipCombineDelegate;->mContext:Landroid/content/Context;

    .line 74
    invoke-direct {p0}, Lcom/sonymobile/album/cinema/ui/project/ClipCombineDelegate;->getPendingIntent()Landroid/app/PendingIntent;

    move-result-object p0

    invoke-static {p2, p0}, Lcom/sonymobile/album/cinema/ui/project/ClipCombineActivity;->getShowProgressActionIntent(Landroid/content/Context;Landroid/app/PendingIntent;)Landroid/content/Intent;

    move-result-object p0

    const/16 p2, 0x3e8

    .line 73
    invoke-virtual {p1, p0, p2}, Landroidx/fragment/app/Fragment;->startActivityForResult(Landroid/content/Intent;I)V

    :cond_0
    return-void
.end method

.method public onServiceDisconnected(Landroid/content/ComponentName;)V
    .locals 0

    return-void
.end method

.method public onStart()V
    .locals 3

    .line 49
    new-instance v0, Landroid/content/Intent;

    iget-object v1, p0, Lcom/sonymobile/album/cinema/ui/project/ClipCombineDelegate;->mContext:Landroid/content/Context;

    const-class v2, Lcom/sonymobile/album/cinema/service/VideoCombineService;

    invoke-direct {v0, v1, v2}, Landroid/content/Intent;-><init>(Landroid/content/Context;Ljava/lang/Class;)V

    .line 50
    iget-object v1, p0, Lcom/sonymobile/album/cinema/ui/project/ClipCombineDelegate;->mContext:Landroid/content/Context;

    const/16 v2, 0x81

    invoke-virtual {v1, v0, p0, v2}, Landroid/content/Context;->bindService(Landroid/content/Intent;Landroid/content/ServiceConnection;I)Z

    return-void
.end method

.method public onStop()V
    .locals 1

    .line 55
    iget-object v0, p0, Lcom/sonymobile/album/cinema/ui/project/ClipCombineDelegate;->mContext:Landroid/content/Context;

    invoke-virtual {v0, p0}, Landroid/content/Context;->unbindService(Landroid/content/ServiceConnection;)V

    return-void
.end method

.method public startCombineAction(Ljava/lang/String;Landroid/os/Bundle;Ljava/util/ArrayList;Lcom/sonymobile/cinemapro/common/util/storage/StorageType;)V
    .locals 7
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/lang/String;",
            "Landroid/os/Bundle;",
            "Ljava/util/ArrayList<",
            "Landroid/net/Uri;",
            ">;",
            "Lcom/sonymobile/cinemapro/common/util/storage/StorageType;",
            ")V"
        }
    .end annotation

    .line 64
    iget-object v0, p0, Lcom/sonymobile/album/cinema/ui/project/ClipCombineDelegate;->mFragment:Landroidx/fragment/app/Fragment;

    iget-object v1, p0, Lcom/sonymobile/album/cinema/ui/project/ClipCombineDelegate;->mContext:Landroid/content/Context;

    .line 66
    invoke-direct {p0}, Lcom/sonymobile/album/cinema/ui/project/ClipCombineDelegate;->getPendingIntent()Landroid/app/PendingIntent;

    move-result-object v5

    move-object v2, p1

    move-object v3, p2

    move-object v4, p3

    move-object v6, p4

    .line 65
    invoke-static/range {v1 .. v6}, Lcom/sonymobile/album/cinema/ui/project/ClipCombineActivity;->getCombineClipsActionIntent(Landroid/content/Context;Ljava/lang/String;Landroid/os/Bundle;Ljava/util/ArrayList;Landroid/app/PendingIntent;Lcom/sonymobile/cinemapro/common/util/storage/StorageType;)Landroid/content/Intent;

    move-result-object p0

    const/16 p1, 0x3e8

    .line 64
    invoke-virtual {v0, p0, p1}, Landroidx/fragment/app/Fragment;->startActivityForResult(Landroid/content/Intent;I)V

    return-void
.end method
