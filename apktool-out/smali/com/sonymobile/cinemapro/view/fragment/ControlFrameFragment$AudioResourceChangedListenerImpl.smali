.class Lcom/sonymobile/cinemapro/view/fragment/ControlFrameFragment$AudioResourceChangedListenerImpl;
.super Ljava/lang/Object;
.source "ControlFrameFragment.java"

# interfaces
.implements Lcom/sonymobile/cinemapro/recorder/AudioDeviceManager$AudioResourceChangedListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/sonymobile/cinemapro/view/fragment/ControlFrameFragment;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x2
    name = "AudioResourceChangedListenerImpl"
.end annotation


# instance fields
.field final synthetic this$0:Lcom/sonymobile/cinemapro/view/fragment/ControlFrameFragment;


# direct methods
.method private constructor <init>(Lcom/sonymobile/cinemapro/view/fragment/ControlFrameFragment;)V
    .locals 0

    .line 1628
    iput-object p1, p0, Lcom/sonymobile/cinemapro/view/fragment/ControlFrameFragment$AudioResourceChangedListenerImpl;->this$0:Lcom/sonymobile/cinemapro/view/fragment/ControlFrameFragment;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method synthetic constructor <init>(Lcom/sonymobile/cinemapro/view/fragment/ControlFrameFragment;Lcom/sonymobile/cinemapro/view/fragment/ControlFrameFragment$AudioResourceChangedListenerImpl-IA;)V
    .locals 0

    invoke-direct {p0, p1}, Lcom/sonymobile/cinemapro/view/fragment/ControlFrameFragment$AudioResourceChangedListenerImpl;-><init>(Lcom/sonymobile/cinemapro/view/fragment/ControlFrameFragment;)V

    return-void
.end method


# virtual methods
.method public onAudioResourceChanged()V
    .locals 2

    .line 1633
    iget-object v0, p0, Lcom/sonymobile/cinemapro/view/fragment/ControlFrameFragment$AudioResourceChangedListenerImpl;->this$0:Lcom/sonymobile/cinemapro/view/fragment/ControlFrameFragment;

    invoke-virtual {v0}, Lcom/sonymobile/cinemapro/view/fragment/ControlFrameFragment;->getActivity()Landroidx/fragment/app/FragmentActivity;

    move-result-object v0

    new-instance v1, Lcom/sonymobile/cinemapro/view/fragment/ControlFrameFragment$AudioResourceChangedListenerImpl$1;

    invoke-direct {v1, p0}, Lcom/sonymobile/cinemapro/view/fragment/ControlFrameFragment$AudioResourceChangedListenerImpl$1;-><init>(Lcom/sonymobile/cinemapro/view/fragment/ControlFrameFragment$AudioResourceChangedListenerImpl;)V

    invoke-virtual {v0, v1}, Landroidx/fragment/app/FragmentActivity;->runOnUiThread(Ljava/lang/Runnable;)V

    return-void
.end method
