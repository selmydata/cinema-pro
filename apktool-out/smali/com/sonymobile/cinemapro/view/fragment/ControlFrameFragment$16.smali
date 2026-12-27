.class Lcom/sonymobile/cinemapro/view/fragment/ControlFrameFragment$16;
.super Landroidx/fragment/app/FragmentManager$FragmentLifecycleCallbacks;
.source "ControlFrameFragment.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/sonymobile/cinemapro/view/fragment/ControlFrameFragment;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lcom/sonymobile/cinemapro/view/fragment/ControlFrameFragment;


# direct methods
.method constructor <init>(Lcom/sonymobile/cinemapro/view/fragment/ControlFrameFragment;)V
    .locals 0

    .line 493
    iput-object p1, p0, Lcom/sonymobile/cinemapro/view/fragment/ControlFrameFragment$16;->this$0:Lcom/sonymobile/cinemapro/view/fragment/ControlFrameFragment;

    invoke-direct {p0}, Landroidx/fragment/app/FragmentManager$FragmentLifecycleCallbacks;-><init>()V

    return-void
.end method


# virtual methods
.method public onFragmentAttached(Landroidx/fragment/app/FragmentManager;Landroidx/fragment/app/Fragment;Landroid/content/Context;)V
    .locals 0

    .line 497
    invoke-super {p0, p1, p2, p3}, Landroidx/fragment/app/FragmentManager$FragmentLifecycleCallbacks;->onFragmentAttached(Landroidx/fragment/app/FragmentManager;Landroidx/fragment/app/Fragment;Landroid/content/Context;)V

    .line 498
    instance-of p1, p2, Lcom/sonymobile/cinemapro/view/settingdialog/BaseDialog;

    if-eqz p1, :cond_0

    .line 499
    iget-object p1, p0, Lcom/sonymobile/cinemapro/view/fragment/ControlFrameFragment$16;->this$0:Lcom/sonymobile/cinemapro/view/fragment/ControlFrameFragment;

    const/4 p2, 0x0

    invoke-static {p1, p2}, Lcom/sonymobile/cinemapro/view/fragment/ControlFrameFragment;->-$$Nest$msetMenuListClickable(Lcom/sonymobile/cinemapro/view/fragment/ControlFrameFragment;Z)V

    .line 500
    iget-object p0, p0, Lcom/sonymobile/cinemapro/view/fragment/ControlFrameFragment$16;->this$0:Lcom/sonymobile/cinemapro/view/fragment/ControlFrameFragment;

    invoke-static {p0, p2}, Lcom/sonymobile/cinemapro/view/fragment/ControlFrameFragment;->-$$Nest$msetOtherViewsClickable(Lcom/sonymobile/cinemapro/view/fragment/ControlFrameFragment;Z)V

    :cond_0
    return-void
.end method

.method public onFragmentDetached(Landroidx/fragment/app/FragmentManager;Landroidx/fragment/app/Fragment;)V
    .locals 0

    .line 506
    invoke-super {p0, p1, p2}, Landroidx/fragment/app/FragmentManager$FragmentLifecycleCallbacks;->onFragmentDetached(Landroidx/fragment/app/FragmentManager;Landroidx/fragment/app/Fragment;)V

    .line 507
    instance-of p1, p2, Lcom/sonymobile/cinemapro/view/settingdialog/BaseDialog;

    if-eqz p1, :cond_0

    .line 508
    iget-object p1, p0, Lcom/sonymobile/cinemapro/view/fragment/ControlFrameFragment$16;->this$0:Lcom/sonymobile/cinemapro/view/fragment/ControlFrameFragment;

    const/4 p2, 0x1

    invoke-static {p1, p2}, Lcom/sonymobile/cinemapro/view/fragment/ControlFrameFragment;->-$$Nest$msetMenuListClickable(Lcom/sonymobile/cinemapro/view/fragment/ControlFrameFragment;Z)V

    .line 509
    iget-object p1, p0, Lcom/sonymobile/cinemapro/view/fragment/ControlFrameFragment$16;->this$0:Lcom/sonymobile/cinemapro/view/fragment/ControlFrameFragment;

    invoke-static {p1, p2}, Lcom/sonymobile/cinemapro/view/fragment/ControlFrameFragment;->-$$Nest$msetOtherViewsClickable(Lcom/sonymobile/cinemapro/view/fragment/ControlFrameFragment;Z)V

    .line 510
    iget-object p0, p0, Lcom/sonymobile/cinemapro/view/fragment/ControlFrameFragment$16;->this$0:Lcom/sonymobile/cinemapro/view/fragment/ControlFrameFragment;

    invoke-static {p0}, Lcom/sonymobile/cinemapro/view/fragment/ControlFrameFragment;->-$$Nest$mfocusToRecButton(Lcom/sonymobile/cinemapro/view/fragment/ControlFrameFragment;)V

    :cond_0
    return-void
.end method
