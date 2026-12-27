.class Lcom/sonymobile/cinemapro/view/fragment/ControlFrameFragment$AudioResourceChangedListenerImpl$1;
.super Ljava/lang/Object;
.source "ControlFrameFragment.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/sonymobile/cinemapro/view/fragment/ControlFrameFragment$AudioResourceChangedListenerImpl;->onAudioResourceChanged()V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$1:Lcom/sonymobile/cinemapro/view/fragment/ControlFrameFragment$AudioResourceChangedListenerImpl;


# direct methods
.method constructor <init>(Lcom/sonymobile/cinemapro/view/fragment/ControlFrameFragment$AudioResourceChangedListenerImpl;)V
    .locals 0

    .line 1633
    iput-object p1, p0, Lcom/sonymobile/cinemapro/view/fragment/ControlFrameFragment$AudioResourceChangedListenerImpl$1;->this$1:Lcom/sonymobile/cinemapro/view/fragment/ControlFrameFragment$AudioResourceChangedListenerImpl;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .locals 1

    .line 1636
    iget-object v0, p0, Lcom/sonymobile/cinemapro/view/fragment/ControlFrameFragment$AudioResourceChangedListenerImpl$1;->this$1:Lcom/sonymobile/cinemapro/view/fragment/ControlFrameFragment$AudioResourceChangedListenerImpl;

    iget-object v0, v0, Lcom/sonymobile/cinemapro/view/fragment/ControlFrameFragment$AudioResourceChangedListenerImpl;->this$0:Lcom/sonymobile/cinemapro/view/fragment/ControlFrameFragment;

    iget-object p0, p0, Lcom/sonymobile/cinemapro/view/fragment/ControlFrameFragment$AudioResourceChangedListenerImpl$1;->this$1:Lcom/sonymobile/cinemapro/view/fragment/ControlFrameFragment$AudioResourceChangedListenerImpl;

    iget-object p0, p0, Lcom/sonymobile/cinemapro/view/fragment/ControlFrameFragment$AudioResourceChangedListenerImpl;->this$0:Lcom/sonymobile/cinemapro/view/fragment/ControlFrameFragment;

    invoke-virtual {p0}, Lcom/sonymobile/cinemapro/view/fragment/ControlFrameFragment;->getView()Landroid/view/View;

    move-result-object p0

    invoke-static {v0, p0}, Lcom/sonymobile/cinemapro/view/fragment/ControlFrameFragment;->-$$Nest$mupdateMic(Lcom/sonymobile/cinemapro/view/fragment/ControlFrameFragment;Landroid/view/View;)V

    return-void
.end method
