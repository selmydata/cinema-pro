.class Lcom/sonymobile/cinemapro/view/fragment/ControlFrameFragment$StoreCompletedListenerImpl;
.super Ljava/lang/Object;
.source "ControlFrameFragment.java"

# interfaces
.implements Lcom/sonyericsson/cameracommon/storage/Storage$OnStoreCompletedListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/sonymobile/cinemapro/view/fragment/ControlFrameFragment;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0xa
    name = "StoreCompletedListenerImpl"
.end annotation


# instance fields
.field private mFragment:Lcom/sonymobile/cinemapro/view/fragment/ControlFrameFragment;


# direct methods
.method static bridge synthetic -$$Nest$fgetmFragment(Lcom/sonymobile/cinemapro/view/fragment/ControlFrameFragment$StoreCompletedListenerImpl;)Lcom/sonymobile/cinemapro/view/fragment/ControlFrameFragment;
    .locals 0

    iget-object p0, p0, Lcom/sonymobile/cinemapro/view/fragment/ControlFrameFragment$StoreCompletedListenerImpl;->mFragment:Lcom/sonymobile/cinemapro/view/fragment/ControlFrameFragment;

    return-object p0
.end method

.method private constructor <init>()V
    .locals 0

    .line 1426
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method synthetic constructor <init>(Lcom/sonymobile/cinemapro/view/fragment/ControlFrameFragment$StoreCompletedListenerImpl-IA;)V
    .locals 0

    invoke-direct {p0}, Lcom/sonymobile/cinemapro/view/fragment/ControlFrameFragment$StoreCompletedListenerImpl;-><init>()V

    return-void
.end method


# virtual methods
.method public onStoreCompleted(Landroid/net/Uri;Lcom/sonyericsson/cameracommon/storage/SavingRequest;Lcom/sonymobile/cinemapro/common/util/storage/StorageType;)V
    .locals 0

    .line 1436
    iget-object p1, p0, Lcom/sonymobile/cinemapro/view/fragment/ControlFrameFragment$StoreCompletedListenerImpl;->mFragment:Lcom/sonymobile/cinemapro/view/fragment/ControlFrameFragment;

    if-eqz p1, :cond_0

    .line 1437
    new-instance p1, Landroid/os/Handler;

    invoke-static {}, Landroid/os/Looper;->getMainLooper()Landroid/os/Looper;

    move-result-object p2

    invoke-direct {p1, p2}, Landroid/os/Handler;-><init>(Landroid/os/Looper;)V

    .line 1438
    new-instance p2, Lcom/sonymobile/cinemapro/view/fragment/ControlFrameFragment$StoreCompletedListenerImpl$1;

    invoke-direct {p2, p0}, Lcom/sonymobile/cinemapro/view/fragment/ControlFrameFragment$StoreCompletedListenerImpl$1;-><init>(Lcom/sonymobile/cinemapro/view/fragment/ControlFrameFragment$StoreCompletedListenerImpl;)V

    invoke-virtual {p1, p2}, Landroid/os/Handler;->post(Ljava/lang/Runnable;)Z

    :cond_0
    return-void
.end method

.method public onStoreFailed(Landroid/net/Uri;Lcom/sonyericsson/cameracommon/storage/SavingRequest;I)V
    .locals 0

    .line 1449
    const-string p0, "Failed to store video or capture."

    filled-new-array {p0}, [Ljava/lang/String;

    move-result-object p0

    invoke-static {p0}, Lcom/sonymobile/cinemapro/common/util/CamLog;->d([Ljava/lang/String;)V

    return-void
.end method

.method setFragment(Lcom/sonymobile/cinemapro/view/fragment/ControlFrameFragment;)V
    .locals 0

    .line 1431
    iput-object p1, p0, Lcom/sonymobile/cinemapro/view/fragment/ControlFrameFragment$StoreCompletedListenerImpl;->mFragment:Lcom/sonymobile/cinemapro/view/fragment/ControlFrameFragment;

    return-void
.end method
