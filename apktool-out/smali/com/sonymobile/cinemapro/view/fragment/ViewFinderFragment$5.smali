.class Lcom/sonymobile/cinemapro/view/fragment/ViewFinderFragment$5;
.super Ljava/lang/Object;
.source "ViewFinderFragment.java"

# interfaces
.implements Lcom/sonymobile/cinemapro/view/widget/TouchAutoFocusView$PreviewTouchListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/sonymobile/cinemapro/view/fragment/ViewFinderFragment;->enableTouchAutoFocusView()V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lcom/sonymobile/cinemapro/view/fragment/ViewFinderFragment;


# direct methods
.method constructor <init>(Lcom/sonymobile/cinemapro/view/fragment/ViewFinderFragment;)V
    .locals 0

    .line 648
    iput-object p1, p0, Lcom/sonymobile/cinemapro/view/fragment/ViewFinderFragment$5;->this$0:Lcom/sonymobile/cinemapro/view/fragment/ViewFinderFragment;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onTouch(Landroid/graphics/Rect;)V
    .locals 0

    if-nez p1, :cond_0

    .line 652
    iget-object p0, p0, Lcom/sonymobile/cinemapro/view/fragment/ViewFinderFragment$5;->this$0:Lcom/sonymobile/cinemapro/view/fragment/ViewFinderFragment;

    invoke-static {p0}, Lcom/sonymobile/cinemapro/view/fragment/ViewFinderFragment;->-$$Nest$fgetmCameraAccessor(Lcom/sonymobile/cinemapro/view/fragment/ViewFinderFragment;)Lcom/sonymobile/cinemapro/CameraAccessor;

    move-result-object p0

    invoke-interface {p0}, Lcom/sonymobile/cinemapro/CameraAccessor;->requestClearFocus()V

    goto :goto_0

    .line 654
    :cond_0
    iget-object p0, p0, Lcom/sonymobile/cinemapro/view/fragment/ViewFinderFragment$5;->this$0:Lcom/sonymobile/cinemapro/view/fragment/ViewFinderFragment;

    invoke-static {p0}, Lcom/sonymobile/cinemapro/view/fragment/ViewFinderFragment;->-$$Nest$fgetmCameraAccessor(Lcom/sonymobile/cinemapro/view/fragment/ViewFinderFragment;)Lcom/sonymobile/cinemapro/CameraAccessor;

    move-result-object p0

    invoke-interface {p0, p1}, Lcom/sonymobile/cinemapro/CameraAccessor;->requestNotifyTouchedPosition(Landroid/graphics/Rect;)V

    :goto_0
    return-void
.end method
