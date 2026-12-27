.class Lcom/sonymobile/album/cinema/ui/screengrab/ScreenGrabListFragment$4;
.super Ljava/lang/Object;
.source "ScreenGrabListFragment.java"

# interfaces
.implements Landroidx/appcompat/view/ActionMode$Callback;


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/sonymobile/album/cinema/ui/screengrab/ScreenGrabListFragment;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lcom/sonymobile/album/cinema/ui/screengrab/ScreenGrabListFragment;


# direct methods
.method constructor <init>(Lcom/sonymobile/album/cinema/ui/screengrab/ScreenGrabListFragment;)V
    .locals 0

    .line 528
    iput-object p1, p0, Lcom/sonymobile/album/cinema/ui/screengrab/ScreenGrabListFragment$4;->this$0:Lcom/sonymobile/album/cinema/ui/screengrab/ScreenGrabListFragment;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onActionItemClicked(Landroidx/appcompat/view/ActionMode;Landroid/view/MenuItem;)Z
    .locals 0

    .line 548
    iget-object p0, p0, Lcom/sonymobile/album/cinema/ui/screengrab/ScreenGrabListFragment$4;->this$0:Lcom/sonymobile/album/cinema/ui/screengrab/ScreenGrabListFragment;

    invoke-static {p0}, Lcom/sonymobile/album/cinema/ui/screengrab/ScreenGrabListFragment;->-$$Nest$mstartShareAction(Lcom/sonymobile/album/cinema/ui/screengrab/ScreenGrabListFragment;)V

    .line 549
    invoke-virtual {p1}, Landroidx/appcompat/view/ActionMode;->finish()V

    const/4 p0, 0x1

    return p0
.end method

.method public onCreateActionMode(Landroidx/appcompat/view/ActionMode;Landroid/view/Menu;)Z
    .locals 2

    .line 532
    iget-object v0, p0, Lcom/sonymobile/album/cinema/ui/screengrab/ScreenGrabListFragment$4;->this$0:Lcom/sonymobile/album/cinema/ui/screengrab/ScreenGrabListFragment;

    invoke-static {v0}, Lcom/sonymobile/album/cinema/ui/screengrab/ScreenGrabListFragment;->-$$Nest$fgetmItemChoiceHelper(Lcom/sonymobile/album/cinema/ui/screengrab/ScreenGrabListFragment;)Lcom/sonymobile/album/cinema/common/widget/ItemChoiceHelper;

    move-result-object v0

    const/4 v1, 0x2

    invoke-virtual {v0, v1}, Lcom/sonymobile/album/cinema/common/widget/ItemChoiceHelper;->setChoiceMode(I)V

    .line 533
    iget-object v0, p0, Lcom/sonymobile/album/cinema/ui/screengrab/ScreenGrabListFragment$4;->this$0:Lcom/sonymobile/album/cinema/ui/screengrab/ScreenGrabListFragment;

    sget v1, Lcom/sonymobile/album/cinema/R$menu;->action_mode_share:I

    invoke-static {v0, p1, p2, v1}, Lcom/sonymobile/album/cinema/ui/screengrab/ScreenGrabListFragment;->-$$Nest$minflateMenu(Lcom/sonymobile/album/cinema/ui/screengrab/ScreenGrabListFragment;Landroidx/appcompat/view/ActionMode;Landroid/view/Menu;I)V

    .line 534
    invoke-virtual {p1, p0}, Landroidx/appcompat/view/ActionMode;->setTag(Ljava/lang/Object;)V

    const/4 p0, 0x1

    return p0
.end method

.method public onDestroyActionMode(Landroidx/appcompat/view/ActionMode;)V
    .locals 1

    .line 555
    iget-object p1, p0, Lcom/sonymobile/album/cinema/ui/screengrab/ScreenGrabListFragment$4;->this$0:Lcom/sonymobile/album/cinema/ui/screengrab/ScreenGrabListFragment;

    invoke-static {p1}, Lcom/sonymobile/album/cinema/ui/screengrab/ScreenGrabListFragment;->-$$Nest$fgetmItemChoiceHelper(Lcom/sonymobile/album/cinema/ui/screengrab/ScreenGrabListFragment;)Lcom/sonymobile/album/cinema/common/widget/ItemChoiceHelper;

    move-result-object p1

    const/4 v0, 0x0

    invoke-virtual {p1, v0}, Lcom/sonymobile/album/cinema/common/widget/ItemChoiceHelper;->setChoiceMode(I)V

    .line 556
    iget-object p0, p0, Lcom/sonymobile/album/cinema/ui/screengrab/ScreenGrabListFragment$4;->this$0:Lcom/sonymobile/album/cinema/ui/screengrab/ScreenGrabListFragment;

    const/4 p1, 0x0

    invoke-static {p0, p1}, Lcom/sonymobile/album/cinema/ui/screengrab/ScreenGrabListFragment;->-$$Nest$fputmActionMode(Lcom/sonymobile/album/cinema/ui/screengrab/ScreenGrabListFragment;Landroidx/appcompat/view/ActionMode;)V

    return-void
.end method

.method public onPrepareActionMode(Landroidx/appcompat/view/ActionMode;Landroid/view/Menu;)Z
    .locals 1

    .line 540
    iget-object p0, p0, Lcom/sonymobile/album/cinema/ui/screengrab/ScreenGrabListFragment$4;->this$0:Lcom/sonymobile/album/cinema/ui/screengrab/ScreenGrabListFragment;

    invoke-static {p0}, Lcom/sonymobile/album/cinema/ui/screengrab/ScreenGrabListFragment;->-$$Nest$fgetmItemChoiceHelper(Lcom/sonymobile/album/cinema/ui/screengrab/ScreenGrabListFragment;)Lcom/sonymobile/album/cinema/common/widget/ItemChoiceHelper;

    move-result-object p0

    invoke-virtual {p0}, Lcom/sonymobile/album/cinema/common/widget/ItemChoiceHelper;->getCheckedItemCount()I

    move-result p0

    .line 541
    invoke-static {p0}, Ljava/lang/String;->valueOf(I)Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p1, v0}, Landroidx/appcompat/view/ActionMode;->setTitle(Ljava/lang/CharSequence;)V

    .line 542
    sget p1, Lcom/sonymobile/album/cinema/R$id;->action_share:I

    invoke-interface {p2, p1}, Landroid/view/Menu;->findItem(I)Landroid/view/MenuItem;

    move-result-object p1

    const/4 p2, 0x1

    if-lez p0, :cond_0

    move p0, p2

    goto :goto_0

    :cond_0
    const/4 p0, 0x0

    :goto_0
    invoke-interface {p1, p0}, Landroid/view/MenuItem;->setEnabled(Z)Landroid/view/MenuItem;

    return p2
.end method
