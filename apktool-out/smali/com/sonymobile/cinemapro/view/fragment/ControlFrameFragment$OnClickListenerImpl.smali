.class abstract Lcom/sonymobile/cinemapro/view/fragment/ControlFrameFragment$OnClickListenerImpl;
.super Ljava/lang/Object;
.source "ControlFrameFragment.java"

# interfaces
.implements Landroid/view/View$OnClickListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/sonymobile/cinemapro/view/fragment/ControlFrameFragment;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x40a
    name = "OnClickListenerImpl"
.end annotation


# instance fields
.field private mFragment:Lcom/sonymobile/cinemapro/view/fragment/ControlFrameFragment;


# direct methods
.method private constructor <init>(Lcom/sonymobile/cinemapro/view/fragment/ControlFrameFragment;)V
    .locals 0

    .line 1374
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 1375
    iput-object p1, p0, Lcom/sonymobile/cinemapro/view/fragment/ControlFrameFragment$OnClickListenerImpl;->mFragment:Lcom/sonymobile/cinemapro/view/fragment/ControlFrameFragment;

    return-void
.end method

.method synthetic constructor <init>(Lcom/sonymobile/cinemapro/view/fragment/ControlFrameFragment;Lcom/sonymobile/cinemapro/view/fragment/ControlFrameFragment$OnClickListenerImpl-IA;)V
    .locals 0

    invoke-direct {p0, p1}, Lcom/sonymobile/cinemapro/view/fragment/ControlFrameFragment$OnClickListenerImpl;-><init>(Lcom/sonymobile/cinemapro/view/fragment/ControlFrameFragment;)V

    return-void
.end method


# virtual methods
.method public onClick(Landroid/view/View;)V
    .locals 1

    .line 1380
    iget-object v0, p0, Lcom/sonymobile/cinemapro/view/fragment/ControlFrameFragment$OnClickListenerImpl;->mFragment:Lcom/sonymobile/cinemapro/view/fragment/ControlFrameFragment;

    invoke-static {v0}, Lcom/sonymobile/cinemapro/view/fragment/ControlFrameFragment;->-$$Nest$fgetmCameraAccessor(Lcom/sonymobile/cinemapro/view/fragment/ControlFrameFragment;)Lcom/sonymobile/cinemapro/CameraAccessor;

    move-result-object v0

    invoke-interface {v0}, Lcom/sonymobile/cinemapro/CameraAccessor;->isPreviewStateReady()Z

    move-result v0

    if-eqz v0, :cond_0

    iget-object v0, p0, Lcom/sonymobile/cinemapro/view/fragment/ControlFrameFragment$OnClickListenerImpl;->mFragment:Lcom/sonymobile/cinemapro/view/fragment/ControlFrameFragment;

    invoke-static {v0}, Lcom/sonymobile/cinemapro/view/fragment/ControlFrameFragment;->-$$Nest$misCapturing(Lcom/sonymobile/cinemapro/view/fragment/ControlFrameFragment;)Z

    move-result v0

    if-nez v0, :cond_0

    .line 1381
    invoke-virtual {p0, p1}, Lcom/sonymobile/cinemapro/view/fragment/ControlFrameFragment$OnClickListenerImpl;->onClickEvent(Landroid/view/View;)V

    :cond_0
    return-void
.end method

.method abstract onClickEvent(Landroid/view/View;)V
.end method
