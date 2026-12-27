.class Lcom/sonymobile/cinemapro/view/fragment/ControlFrameFragment$KeyEventListenerImpl;
.super Ljava/lang/Object;
.source "ControlFrameFragment.java"

# interfaces
.implements Lcom/sonymobile/cinemapro/KeyEventNotifier$KeyEventListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/sonymobile/cinemapro/view/fragment/ControlFrameFragment;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0xa
    name = "KeyEventListenerImpl"
.end annotation


# instance fields
.field private mFragment:Lcom/sonymobile/cinemapro/view/fragment/ControlFrameFragment;


# direct methods
.method private constructor <init>()V
    .locals 0

    .line 1693
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method synthetic constructor <init>(Lcom/sonymobile/cinemapro/view/fragment/ControlFrameFragment$KeyEventListenerImpl-IA;)V
    .locals 0

    invoke-direct {p0}, Lcom/sonymobile/cinemapro/view/fragment/ControlFrameFragment$KeyEventListenerImpl;-><init>()V

    return-void
.end method


# virtual methods
.method public onKeyEvent(Lcom/sonymobile/cinemapro/keytranslator/KeyEventTranslator$TranslatedKeyCode;Landroid/view/KeyEvent;)Z
    .locals 1

    .line 1703
    iget-object v0, p0, Lcom/sonymobile/cinemapro/view/fragment/ControlFrameFragment$KeyEventListenerImpl;->mFragment:Lcom/sonymobile/cinemapro/view/fragment/ControlFrameFragment;

    if-eqz v0, :cond_0

    invoke-virtual {v0}, Lcom/sonymobile/cinemapro/view/fragment/ControlFrameFragment;->isHidden()Z

    move-result v0

    if-nez v0, :cond_0

    iget-object v0, p0, Lcom/sonymobile/cinemapro/view/fragment/ControlFrameFragment$KeyEventListenerImpl;->mFragment:Lcom/sonymobile/cinemapro/view/fragment/ControlFrameFragment;

    invoke-static {v0}, Lcom/sonymobile/cinemapro/view/fragment/ControlFrameFragment;->-$$Nest$fgetmCameraAccessor(Lcom/sonymobile/cinemapro/view/fragment/ControlFrameFragment;)Lcom/sonymobile/cinemapro/CameraAccessor;

    move-result-object v0

    .line 1704
    invoke-interface {v0}, Lcom/sonymobile/cinemapro/CameraAccessor;->isPreviewStateReady()Z

    move-result v0

    if-eqz v0, :cond_0

    iget-object v0, p0, Lcom/sonymobile/cinemapro/view/fragment/ControlFrameFragment$KeyEventListenerImpl;->mFragment:Lcom/sonymobile/cinemapro/view/fragment/ControlFrameFragment;

    invoke-static {v0}, Lcom/sonymobile/cinemapro/view/fragment/ControlFrameFragment;->-$$Nest$misCapturing(Lcom/sonymobile/cinemapro/view/fragment/ControlFrameFragment;)Z

    move-result v0

    if-nez v0, :cond_0

    .line 1705
    iget-object p0, p0, Lcom/sonymobile/cinemapro/view/fragment/ControlFrameFragment$KeyEventListenerImpl;->mFragment:Lcom/sonymobile/cinemapro/view/fragment/ControlFrameFragment;

    invoke-static {p0, p1, p2}, Lcom/sonymobile/cinemapro/view/fragment/ControlFrameFragment;->-$$Nest$mnotifyKeyEvent(Lcom/sonymobile/cinemapro/view/fragment/ControlFrameFragment;Lcom/sonymobile/cinemapro/keytranslator/KeyEventTranslator$TranslatedKeyCode;Landroid/view/KeyEvent;)Z

    move-result p0

    return p0

    :cond_0
    const/4 p0, 0x0

    return p0
.end method

.method setFragment(Lcom/sonymobile/cinemapro/view/fragment/ControlFrameFragment;)V
    .locals 0

    .line 1698
    iput-object p1, p0, Lcom/sonymobile/cinemapro/view/fragment/ControlFrameFragment$KeyEventListenerImpl;->mFragment:Lcom/sonymobile/cinemapro/view/fragment/ControlFrameFragment;

    return-void
.end method
