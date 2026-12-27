.class Lcom/sonymobile/cinemapro/view/fragment/ViewFinderFragment$SwitchCameraListenerImpl;
.super Ljava/lang/Object;
.source "ViewFinderFragment.java"

# interfaces
.implements Lcom/sonymobile/cinemapro/CameraAccessor$SwitchCameraListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/sonymobile/cinemapro/view/fragment/ViewFinderFragment;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0xa
    name = "SwitchCameraListenerImpl"
.end annotation


# instance fields
.field private mFragment:Lcom/sonymobile/cinemapro/view/fragment/ViewFinderFragment;


# direct methods
.method private constructor <init>()V
    .locals 0

    .line 1030
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method synthetic constructor <init>(Lcom/sonymobile/cinemapro/view/fragment/ViewFinderFragment$SwitchCameraListenerImpl-IA;)V
    .locals 0

    invoke-direct {p0}, Lcom/sonymobile/cinemapro/view/fragment/ViewFinderFragment$SwitchCameraListenerImpl;-><init>()V

    return-void
.end method


# virtual methods
.method public onFinished()V
    .locals 0

    .line 1047
    iget-object p0, p0, Lcom/sonymobile/cinemapro/view/fragment/ViewFinderFragment$SwitchCameraListenerImpl;->mFragment:Lcom/sonymobile/cinemapro/view/fragment/ViewFinderFragment;

    if-eqz p0, :cond_0

    .line 1048
    invoke-static {p0}, Lcom/sonymobile/cinemapro/view/fragment/ViewFinderFragment;->-$$Nest$mswitchTouchAutoFocusView(Lcom/sonymobile/cinemapro/view/fragment/ViewFinderFragment;)V

    :cond_0
    return-void
.end method

.method public onStarted()V
    .locals 0

    .line 1040
    iget-object p0, p0, Lcom/sonymobile/cinemapro/view/fragment/ViewFinderFragment$SwitchCameraListenerImpl;->mFragment:Lcom/sonymobile/cinemapro/view/fragment/ViewFinderFragment;

    if-eqz p0, :cond_0

    .line 1041
    invoke-static {p0}, Lcom/sonymobile/cinemapro/view/fragment/ViewFinderFragment;->-$$Nest$mdisableTouchAutoFocusView(Lcom/sonymobile/cinemapro/view/fragment/ViewFinderFragment;)V

    :cond_0
    return-void
.end method

.method setFragment(Lcom/sonymobile/cinemapro/view/fragment/ViewFinderFragment;)V
    .locals 0

    .line 1035
    iput-object p1, p0, Lcom/sonymobile/cinemapro/view/fragment/ViewFinderFragment$SwitchCameraListenerImpl;->mFragment:Lcom/sonymobile/cinemapro/view/fragment/ViewFinderFragment;

    return-void
.end method
