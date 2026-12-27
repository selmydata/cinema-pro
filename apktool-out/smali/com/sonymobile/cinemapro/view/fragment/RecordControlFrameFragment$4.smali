.class Lcom/sonymobile/cinemapro/view/fragment/RecordControlFrameFragment$4;
.super Landroidx/fragment/app/FragmentManager$FragmentLifecycleCallbacks;
.source "RecordControlFrameFragment.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/sonymobile/cinemapro/view/fragment/RecordControlFrameFragment;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lcom/sonymobile/cinemapro/view/fragment/RecordControlFrameFragment;


# direct methods
.method constructor <init>(Lcom/sonymobile/cinemapro/view/fragment/RecordControlFrameFragment;)V
    .locals 0

    .line 183
    iput-object p1, p0, Lcom/sonymobile/cinemapro/view/fragment/RecordControlFrameFragment$4;->this$0:Lcom/sonymobile/cinemapro/view/fragment/RecordControlFrameFragment;

    invoke-direct {p0}, Landroidx/fragment/app/FragmentManager$FragmentLifecycleCallbacks;-><init>()V

    return-void
.end method


# virtual methods
.method public onFragmentAttached(Landroidx/fragment/app/FragmentManager;Landroidx/fragment/app/Fragment;Landroid/content/Context;)V
    .locals 0

    .line 187
    invoke-super {p0, p1, p2, p3}, Landroidx/fragment/app/FragmentManager$FragmentLifecycleCallbacks;->onFragmentAttached(Landroidx/fragment/app/FragmentManager;Landroidx/fragment/app/Fragment;Landroid/content/Context;)V

    .line 188
    instance-of p1, p2, Lcom/sonymobile/cinemapro/view/settingdialog/BaseDialog;

    if-eqz p1, :cond_0

    .line 189
    iget-object p0, p0, Lcom/sonymobile/cinemapro/view/fragment/RecordControlFrameFragment$4;->this$0:Lcom/sonymobile/cinemapro/view/fragment/RecordControlFrameFragment;

    invoke-static {p0}, Lcom/sonymobile/cinemapro/view/fragment/RecordControlFrameFragment;->-$$Nest$mgetRecordButton(Lcom/sonymobile/cinemapro/view/fragment/RecordControlFrameFragment;)Landroid/view/View;

    move-result-object p0

    if-eqz p0, :cond_0

    const/4 p1, 0x0

    .line 191
    invoke-virtual {p0, p1}, Landroid/view/View;->setClickable(Z)V

    :cond_0
    return-void
.end method

.method public onFragmentDetached(Landroidx/fragment/app/FragmentManager;Landroidx/fragment/app/Fragment;)V
    .locals 0

    .line 198
    invoke-super {p0, p1, p2}, Landroidx/fragment/app/FragmentManager$FragmentLifecycleCallbacks;->onFragmentDetached(Landroidx/fragment/app/FragmentManager;Landroidx/fragment/app/Fragment;)V

    .line 199
    instance-of p1, p2, Lcom/sonymobile/cinemapro/view/settingdialog/BaseDialog;

    if-eqz p1, :cond_0

    .line 200
    iget-object p0, p0, Lcom/sonymobile/cinemapro/view/fragment/RecordControlFrameFragment$4;->this$0:Lcom/sonymobile/cinemapro/view/fragment/RecordControlFrameFragment;

    invoke-static {p0}, Lcom/sonymobile/cinemapro/view/fragment/RecordControlFrameFragment;->-$$Nest$mgetRecordButton(Lcom/sonymobile/cinemapro/view/fragment/RecordControlFrameFragment;)Landroid/view/View;

    move-result-object p0

    if-eqz p0, :cond_0

    const/4 p1, 0x1

    .line 202
    invoke-virtual {p0, p1}, Landroid/view/View;->setClickable(Z)V

    :cond_0
    return-void
.end method
