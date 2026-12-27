.class Lcom/sonymobile/cinemapro/view/fragment/ControlFrameFragment$RecordButtonEventListenerImpl;
.super Ljava/lang/Object;
.source "ControlFrameFragment.java"

# interfaces
.implements Lcom/sonymobile/cinemapro/RecordButtonEventNotifier$RecordButtonEventListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/sonymobile/cinemapro/view/fragment/ControlFrameFragment;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0xa
    name = "RecordButtonEventListenerImpl"
.end annotation


# instance fields
.field private mFragment:Lcom/sonymobile/cinemapro/view/fragment/ControlFrameFragment;


# direct methods
.method private constructor <init>()V
    .locals 0

    .line 1453
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method synthetic constructor <init>(Lcom/sonymobile/cinemapro/view/fragment/ControlFrameFragment$RecordButtonEventListenerImpl-IA;)V
    .locals 0

    invoke-direct {p0}, Lcom/sonymobile/cinemapro/view/fragment/ControlFrameFragment$RecordButtonEventListenerImpl;-><init>()V

    return-void
.end method


# virtual methods
.method public onRecordButtonEvent(Lcom/sonymobile/cinemapro/view/fragment/RecordControlFrameFragment$RecordButtonState;)V
    .locals 1

    .line 1463
    iget-object v0, p0, Lcom/sonymobile/cinemapro/view/fragment/ControlFrameFragment$RecordButtonEventListenerImpl;->mFragment:Lcom/sonymobile/cinemapro/view/fragment/ControlFrameFragment;

    if-eqz v0, :cond_4

    .line 1464
    invoke-static {v0}, Lcom/sonymobile/cinemapro/view/fragment/ControlFrameFragment;->-$$Nest$fgetmCameraAccessor(Lcom/sonymobile/cinemapro/view/fragment/ControlFrameFragment;)Lcom/sonymobile/cinemapro/CameraAccessor;

    move-result-object v0

    invoke-interface {v0}, Lcom/sonymobile/cinemapro/CameraAccessor;->isPreviewStateReady()Z

    move-result v0

    if-eqz v0, :cond_3

    iget-object v0, p0, Lcom/sonymobile/cinemapro/view/fragment/ControlFrameFragment$RecordButtonEventListenerImpl;->mFragment:Lcom/sonymobile/cinemapro/view/fragment/ControlFrameFragment;

    invoke-static {v0}, Lcom/sonymobile/cinemapro/view/fragment/ControlFrameFragment;->-$$Nest$misCapturing(Lcom/sonymobile/cinemapro/view/fragment/ControlFrameFragment;)Z

    move-result v0

    if-nez v0, :cond_3

    .line 1465
    sget-object v0, Lcom/sonymobile/cinemapro/view/fragment/ControlFrameFragment$18;->$SwitchMap$com$sonymobile$cinemapro$view$fragment$RecordControlFrameFragment$RecordButtonState:[I

    invoke-virtual {p1}, Lcom/sonymobile/cinemapro/view/fragment/RecordControlFrameFragment$RecordButtonState;->ordinal()I

    move-result p1

    aget p1, v0, p1

    const/4 v0, 0x1

    if-eq p1, v0, :cond_2

    const/4 v0, 0x2

    if-eq p1, v0, :cond_1

    const/4 v0, 0x3

    if-eq p1, v0, :cond_0

    goto :goto_0

    .line 1473
    :cond_0
    iget-object p0, p0, Lcom/sonymobile/cinemapro/view/fragment/ControlFrameFragment$RecordButtonEventListenerImpl;->mFragment:Lcom/sonymobile/cinemapro/view/fragment/ControlFrameFragment;

    invoke-static {p0}, Lcom/sonymobile/cinemapro/view/fragment/ControlFrameFragment;->-$$Nest$mhandleRecordButtonCanceled(Lcom/sonymobile/cinemapro/view/fragment/ControlFrameFragment;)V

    goto :goto_0

    .line 1470
    :cond_1
    iget-object p0, p0, Lcom/sonymobile/cinemapro/view/fragment/ControlFrameFragment$RecordButtonEventListenerImpl;->mFragment:Lcom/sonymobile/cinemapro/view/fragment/ControlFrameFragment;

    invoke-static {p0}, Lcom/sonymobile/cinemapro/view/fragment/ControlFrameFragment;->-$$Nest$mhandleRecordButtonReleased(Lcom/sonymobile/cinemapro/view/fragment/ControlFrameFragment;)Z

    goto :goto_0

    .line 1467
    :cond_2
    iget-object p0, p0, Lcom/sonymobile/cinemapro/view/fragment/ControlFrameFragment$RecordButtonEventListenerImpl;->mFragment:Lcom/sonymobile/cinemapro/view/fragment/ControlFrameFragment;

    invoke-static {p0}, Lcom/sonymobile/cinemapro/view/fragment/ControlFrameFragment;->-$$Nest$mhandleRecordButtonPressed(Lcom/sonymobile/cinemapro/view/fragment/ControlFrameFragment;)Z

    goto :goto_0

    .line 1480
    :cond_3
    iget-object p0, p0, Lcom/sonymobile/cinemapro/view/fragment/ControlFrameFragment$RecordButtonEventListenerImpl;->mFragment:Lcom/sonymobile/cinemapro/view/fragment/ControlFrameFragment;

    invoke-static {p0}, Lcom/sonymobile/cinemapro/view/fragment/ControlFrameFragment;->-$$Nest$mhandleRecordButtonCanceled(Lcom/sonymobile/cinemapro/view/fragment/ControlFrameFragment;)V

    :cond_4
    :goto_0
    return-void
.end method

.method setFragment(Lcom/sonymobile/cinemapro/view/fragment/ControlFrameFragment;)V
    .locals 0

    .line 1458
    iput-object p1, p0, Lcom/sonymobile/cinemapro/view/fragment/ControlFrameFragment$RecordButtonEventListenerImpl;->mFragment:Lcom/sonymobile/cinemapro/view/fragment/ControlFrameFragment;

    return-void
.end method
