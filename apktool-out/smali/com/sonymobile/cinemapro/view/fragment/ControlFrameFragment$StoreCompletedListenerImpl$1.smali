.class Lcom/sonymobile/cinemapro/view/fragment/ControlFrameFragment$StoreCompletedListenerImpl$1;
.super Ljava/lang/Object;
.source "ControlFrameFragment.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/sonymobile/cinemapro/view/fragment/ControlFrameFragment$StoreCompletedListenerImpl;->onStoreCompleted(Landroid/net/Uri;Lcom/sonyericsson/cameracommon/storage/SavingRequest;Lcom/sonymobile/cinemapro/common/util/storage/StorageType;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lcom/sonymobile/cinemapro/view/fragment/ControlFrameFragment$StoreCompletedListenerImpl;


# direct methods
.method constructor <init>(Lcom/sonymobile/cinemapro/view/fragment/ControlFrameFragment$StoreCompletedListenerImpl;)V
    .locals 0

    .line 1438
    iput-object p1, p0, Lcom/sonymobile/cinemapro/view/fragment/ControlFrameFragment$StoreCompletedListenerImpl$1;->this$0:Lcom/sonymobile/cinemapro/view/fragment/ControlFrameFragment$StoreCompletedListenerImpl;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .locals 0

    .line 1441
    iget-object p0, p0, Lcom/sonymobile/cinemapro/view/fragment/ControlFrameFragment$StoreCompletedListenerImpl$1;->this$0:Lcom/sonymobile/cinemapro/view/fragment/ControlFrameFragment$StoreCompletedListenerImpl;

    invoke-static {p0}, Lcom/sonymobile/cinemapro/view/fragment/ControlFrameFragment$StoreCompletedListenerImpl;->-$$Nest$fgetmFragment(Lcom/sonymobile/cinemapro/view/fragment/ControlFrameFragment$StoreCompletedListenerImpl;)Lcom/sonymobile/cinemapro/view/fragment/ControlFrameFragment;

    move-result-object p0

    invoke-static {p0}, Lcom/sonymobile/cinemapro/view/fragment/ControlFrameFragment;->-$$Nest$monStoreCompleted(Lcom/sonymobile/cinemapro/view/fragment/ControlFrameFragment;)V

    return-void
.end method
