.class Lcom/sonymobile/album/cinema/ui/screengrab/ScreenGrabListFragment$3;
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

    .line 486
    iput-object p1, p0, Lcom/sonymobile/album/cinema/ui/screengrab/ScreenGrabListFragment$3;->this$0:Lcom/sonymobile/album/cinema/ui/screengrab/ScreenGrabListFragment;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onActionItemClicked(Landroidx/appcompat/view/ActionMode;Landroid/view/MenuItem;)Z
    .locals 2

    .line 512
    sget v0, Lcom/sonymobile/album/cinema/R$id;->action_add_favorite:I

    invoke-interface {p2}, Landroid/view/MenuItem;->getItemId()I

    move-result v1

    if-ne v0, v1, :cond_0

    .line 513
    iget-object p0, p0, Lcom/sonymobile/album/cinema/ui/screengrab/ScreenGrabListFragment$3;->this$0:Lcom/sonymobile/album/cinema/ui/screengrab/ScreenGrabListFragment;

    invoke-static {p0}, Lcom/sonymobile/album/cinema/ui/screengrab/ScreenGrabListFragment;->-$$Nest$mstartAddFavoriteAction(Lcom/sonymobile/album/cinema/ui/screengrab/ScreenGrabListFragment;)V

    goto :goto_0

    .line 514
    :cond_0
    sget v0, Lcom/sonymobile/album/cinema/R$id;->action_remove_favorite:I

    invoke-interface {p2}, Landroid/view/MenuItem;->getItemId()I

    move-result p2

    if-ne v0, p2, :cond_1

    .line 515
    iget-object p0, p0, Lcom/sonymobile/album/cinema/ui/screengrab/ScreenGrabListFragment$3;->this$0:Lcom/sonymobile/album/cinema/ui/screengrab/ScreenGrabListFragment;

    invoke-static {p0}, Lcom/sonymobile/album/cinema/ui/screengrab/ScreenGrabListFragment;->-$$Nest$mstartRemoveFavoriteAction(Lcom/sonymobile/album/cinema/ui/screengrab/ScreenGrabListFragment;)V

    .line 517
    :cond_1
    :goto_0
    invoke-virtual {p1}, Landroidx/appcompat/view/ActionMode;->finish()V

    const/4 p0, 0x1

    return p0
.end method

.method public onCreateActionMode(Landroidx/appcompat/view/ActionMode;Landroid/view/Menu;)Z
    .locals 2

    .line 490
    iget-object v0, p0, Lcom/sonymobile/album/cinema/ui/screengrab/ScreenGrabListFragment$3;->this$0:Lcom/sonymobile/album/cinema/ui/screengrab/ScreenGrabListFragment;

    invoke-static {v0}, Lcom/sonymobile/album/cinema/ui/screengrab/ScreenGrabListFragment;->-$$Nest$fgetmItemChoiceHelper(Lcom/sonymobile/album/cinema/ui/screengrab/ScreenGrabListFragment;)Lcom/sonymobile/album/cinema/common/widget/ItemChoiceHelper;

    move-result-object v0

    const/4 v1, 0x2

    invoke-virtual {v0, v1}, Lcom/sonymobile/album/cinema/common/widget/ItemChoiceHelper;->setChoiceMode(I)V

    .line 491
    iget-object v0, p0, Lcom/sonymobile/album/cinema/ui/screengrab/ScreenGrabListFragment$3;->this$0:Lcom/sonymobile/album/cinema/ui/screengrab/ScreenGrabListFragment;

    sget v1, Lcom/sonymobile/album/cinema/R$menu;->action_mode_favorite:I

    invoke-static {v0, p1, p2, v1}, Lcom/sonymobile/album/cinema/ui/screengrab/ScreenGrabListFragment;->-$$Nest$minflateMenu(Lcom/sonymobile/album/cinema/ui/screengrab/ScreenGrabListFragment;Landroidx/appcompat/view/ActionMode;Landroid/view/Menu;I)V

    .line 492
    invoke-virtual {p1, p0}, Landroidx/appcompat/view/ActionMode;->setTag(Ljava/lang/Object;)V

    .line 493
    iget-object p0, p0, Lcom/sonymobile/album/cinema/ui/screengrab/ScreenGrabListFragment$3;->this$0:Lcom/sonymobile/album/cinema/ui/screengrab/ScreenGrabListFragment;

    invoke-static {p0}, Lcom/sonymobile/album/cinema/ui/screengrab/ScreenGrabListFragment;->-$$Nest$mgetSelectedFavoriteCount(Lcom/sonymobile/album/cinema/ui/screengrab/ScreenGrabListFragment;)I

    move-result p1

    invoke-static {p0, p1}, Lcom/sonymobile/album/cinema/ui/screengrab/ScreenGrabListFragment;->-$$Nest$fputmSelectedFavorites(Lcom/sonymobile/album/cinema/ui/screengrab/ScreenGrabListFragment;I)V

    const/4 p0, 0x1

    return p0
.end method

.method public onDestroyActionMode(Landroidx/appcompat/view/ActionMode;)V
    .locals 1

    .line 523
    iget-object p1, p0, Lcom/sonymobile/album/cinema/ui/screengrab/ScreenGrabListFragment$3;->this$0:Lcom/sonymobile/album/cinema/ui/screengrab/ScreenGrabListFragment;

    invoke-static {p1}, Lcom/sonymobile/album/cinema/ui/screengrab/ScreenGrabListFragment;->-$$Nest$fgetmItemChoiceHelper(Lcom/sonymobile/album/cinema/ui/screengrab/ScreenGrabListFragment;)Lcom/sonymobile/album/cinema/common/widget/ItemChoiceHelper;

    move-result-object p1

    const/4 v0, 0x0

    invoke-virtual {p1, v0}, Lcom/sonymobile/album/cinema/common/widget/ItemChoiceHelper;->setChoiceMode(I)V

    .line 524
    iget-object p0, p0, Lcom/sonymobile/album/cinema/ui/screengrab/ScreenGrabListFragment$3;->this$0:Lcom/sonymobile/album/cinema/ui/screengrab/ScreenGrabListFragment;

    const/4 p1, 0x0

    invoke-static {p0, p1}, Lcom/sonymobile/album/cinema/ui/screengrab/ScreenGrabListFragment;->-$$Nest$fputmActionMode(Lcom/sonymobile/album/cinema/ui/screengrab/ScreenGrabListFragment;Landroidx/appcompat/view/ActionMode;)V

    return-void
.end method

.method public onPrepareActionMode(Landroidx/appcompat/view/ActionMode;Landroid/view/Menu;)Z
    .locals 4

    .line 499
    iget-object v0, p0, Lcom/sonymobile/album/cinema/ui/screengrab/ScreenGrabListFragment$3;->this$0:Lcom/sonymobile/album/cinema/ui/screengrab/ScreenGrabListFragment;

    invoke-static {v0}, Lcom/sonymobile/album/cinema/ui/screengrab/ScreenGrabListFragment;->-$$Nest$fgetmItemChoiceHelper(Lcom/sonymobile/album/cinema/ui/screengrab/ScreenGrabListFragment;)Lcom/sonymobile/album/cinema/common/widget/ItemChoiceHelper;

    move-result-object v0

    invoke-virtual {v0}, Lcom/sonymobile/album/cinema/common/widget/ItemChoiceHelper;->getCheckedItemCount()I

    move-result v0

    .line 500
    invoke-static {v0}, Ljava/lang/String;->valueOf(I)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {p1, v1}, Landroidx/appcompat/view/ActionMode;->setTitle(Ljava/lang/CharSequence;)V

    const/4 p1, 0x0

    const/4 v1, 0x1

    if-lez v0, :cond_0

    move v2, v1

    goto :goto_0

    :cond_0
    move v2, p1

    .line 502
    :goto_0
    sget v3, Lcom/sonymobile/album/cinema/R$id;->action_add_favorite:I

    invoke-interface {p2, v3}, Landroid/view/Menu;->findItem(I)Landroid/view/MenuItem;

    move-result-object v3

    invoke-interface {v3, v2}, Landroid/view/MenuItem;->setEnabled(Z)Landroid/view/MenuItem;

    .line 503
    sget v3, Lcom/sonymobile/album/cinema/R$id;->action_remove_favorite:I

    invoke-interface {p2, v3}, Landroid/view/Menu;->findItem(I)Landroid/view/MenuItem;

    move-result-object v3

    invoke-interface {v3, v2}, Landroid/view/MenuItem;->setEnabled(Z)Landroid/view/MenuItem;

    if-eqz v0, :cond_1

    .line 504
    iget-object p0, p0, Lcom/sonymobile/album/cinema/ui/screengrab/ScreenGrabListFragment$3;->this$0:Lcom/sonymobile/album/cinema/ui/screengrab/ScreenGrabListFragment;

    invoke-static {p0}, Lcom/sonymobile/album/cinema/ui/screengrab/ScreenGrabListFragment;->-$$Nest$fgetmSelectedFavorites(Lcom/sonymobile/album/cinema/ui/screengrab/ScreenGrabListFragment;)I

    move-result p0

    if-ne v0, p0, :cond_1

    move p1, v1

    .line 505
    :cond_1
    sget p0, Lcom/sonymobile/album/cinema/R$id;->action_add_favorite:I

    invoke-interface {p2, p0}, Landroid/view/Menu;->findItem(I)Landroid/view/MenuItem;

    move-result-object p0

    xor-int/lit8 v0, p1, 0x1

    invoke-interface {p0, v0}, Landroid/view/MenuItem;->setVisible(Z)Landroid/view/MenuItem;

    .line 506
    sget p0, Lcom/sonymobile/album/cinema/R$id;->action_remove_favorite:I

    invoke-interface {p2, p0}, Landroid/view/Menu;->findItem(I)Landroid/view/MenuItem;

    move-result-object p0

    invoke-interface {p0, p1}, Landroid/view/MenuItem;->setVisible(Z)Landroid/view/MenuItem;

    return v1
.end method
