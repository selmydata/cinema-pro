.class Lcom/sonymobile/album/cinema/ui/screengrab/ScreenGrabListFragment$2;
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

    .line 428
    iput-object p1, p0, Lcom/sonymobile/album/cinema/ui/screengrab/ScreenGrabListFragment$2;->this$0:Lcom/sonymobile/album/cinema/ui/screengrab/ScreenGrabListFragment;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onActionItemClicked(Landroidx/appcompat/view/ActionMode;Landroid/view/MenuItem;)Z
    .locals 3

    .line 454
    sget v0, Lcom/sonymobile/album/cinema/R$id;->action_add_favorite:I

    invoke-interface {p2}, Landroid/view/MenuItem;->getItemId()I

    move-result v1

    const/4 v2, 0x1

    if-ne v0, v1, :cond_0

    .line 455
    iget-object p0, p0, Lcom/sonymobile/album/cinema/ui/screengrab/ScreenGrabListFragment$2;->this$0:Lcom/sonymobile/album/cinema/ui/screengrab/ScreenGrabListFragment;

    invoke-static {p0}, Lcom/sonymobile/album/cinema/ui/screengrab/ScreenGrabListFragment;->-$$Nest$mstartAddFavoriteAction(Lcom/sonymobile/album/cinema/ui/screengrab/ScreenGrabListFragment;)V

    .line 456
    invoke-virtual {p1}, Landroidx/appcompat/view/ActionMode;->finish()V

    return v2

    .line 458
    :cond_0
    sget v0, Lcom/sonymobile/album/cinema/R$id;->action_remove_favorite:I

    invoke-interface {p2}, Landroid/view/MenuItem;->getItemId()I

    move-result v1

    if-ne v0, v1, :cond_1

    .line 459
    iget-object p0, p0, Lcom/sonymobile/album/cinema/ui/screengrab/ScreenGrabListFragment$2;->this$0:Lcom/sonymobile/album/cinema/ui/screengrab/ScreenGrabListFragment;

    invoke-static {p0}, Lcom/sonymobile/album/cinema/ui/screengrab/ScreenGrabListFragment;->-$$Nest$mstartRemoveFavoriteAction(Lcom/sonymobile/album/cinema/ui/screengrab/ScreenGrabListFragment;)V

    .line 460
    invoke-virtual {p1}, Landroidx/appcompat/view/ActionMode;->finish()V

    return v2

    .line 462
    :cond_1
    sget v0, Lcom/sonymobile/album/cinema/R$id;->action_share:I

    invoke-interface {p2}, Landroid/view/MenuItem;->getItemId()I

    move-result v1

    if-ne v0, v1, :cond_2

    .line 463
    iget-object p0, p0, Lcom/sonymobile/album/cinema/ui/screengrab/ScreenGrabListFragment$2;->this$0:Lcom/sonymobile/album/cinema/ui/screengrab/ScreenGrabListFragment;

    invoke-static {p0}, Lcom/sonymobile/album/cinema/ui/screengrab/ScreenGrabListFragment;->-$$Nest$mstartShareAction(Lcom/sonymobile/album/cinema/ui/screengrab/ScreenGrabListFragment;)V

    .line 464
    invoke-virtual {p1}, Landroidx/appcompat/view/ActionMode;->finish()V

    return v2

    .line 466
    :cond_2
    sget p1, Lcom/sonymobile/album/cinema/R$id;->action_delete:I

    invoke-interface {p2}, Landroid/view/MenuItem;->getItemId()I

    move-result v0

    if-ne p1, v0, :cond_3

    .line 467
    iget-object p0, p0, Lcom/sonymobile/album/cinema/ui/screengrab/ScreenGrabListFragment$2;->this$0:Lcom/sonymobile/album/cinema/ui/screengrab/ScreenGrabListFragment;

    invoke-static {p0}, Lcom/sonymobile/album/cinema/ui/screengrab/ScreenGrabListFragment;->-$$Nest$mshowDeleteDialog(Lcom/sonymobile/album/cinema/ui/screengrab/ScreenGrabListFragment;)V

    return v2

    .line 469
    :cond_3
    sget p1, Lcom/sonymobile/album/cinema/R$id;->action_select_all:I

    invoke-interface {p2}, Landroid/view/MenuItem;->getItemId()I

    move-result p2

    if-ne p1, p2, :cond_4

    .line 470
    iget-object p1, p0, Lcom/sonymobile/album/cinema/ui/screengrab/ScreenGrabListFragment$2;->this$0:Lcom/sonymobile/album/cinema/ui/screengrab/ScreenGrabListFragment;

    invoke-static {p1}, Lcom/sonymobile/album/cinema/ui/screengrab/ScreenGrabListFragment;->-$$Nest$fgetmItemChoiceHelper(Lcom/sonymobile/album/cinema/ui/screengrab/ScreenGrabListFragment;)Lcom/sonymobile/album/cinema/common/widget/ItemChoiceHelper;

    move-result-object p1

    iget-object p2, p0, Lcom/sonymobile/album/cinema/ui/screengrab/ScreenGrabListFragment$2;->this$0:Lcom/sonymobile/album/cinema/ui/screengrab/ScreenGrabListFragment;

    invoke-virtual {p2}, Lcom/sonymobile/album/cinema/ui/screengrab/ScreenGrabListFragment;->getAdapter()Landroidx/recyclerview/widget/RecyclerView$Adapter;

    move-result-object p2

    check-cast p2, Lcom/sonymobile/album/cinema/ui/screengrab/ScreenGrabListAdapter;

    invoke-virtual {p2}, Lcom/sonymobile/album/cinema/ui/screengrab/ScreenGrabListAdapter;->size()I

    move-result p2

    invoke-virtual {p1, p2, v2}, Lcom/sonymobile/album/cinema/common/widget/ItemChoiceHelper;->allChoices(IZ)V

    .line 471
    iget-object p1, p0, Lcom/sonymobile/album/cinema/ui/screengrab/ScreenGrabListFragment$2;->this$0:Lcom/sonymobile/album/cinema/ui/screengrab/ScreenGrabListFragment;

    invoke-static {p1}, Lcom/sonymobile/album/cinema/ui/screengrab/ScreenGrabListFragment;->-$$Nest$mgetSelectedFavoriteCount(Lcom/sonymobile/album/cinema/ui/screengrab/ScreenGrabListFragment;)I

    move-result p2

    invoke-static {p1, p2}, Lcom/sonymobile/album/cinema/ui/screengrab/ScreenGrabListFragment;->-$$Nest$fputmSelectedFavorites(Lcom/sonymobile/album/cinema/ui/screengrab/ScreenGrabListFragment;I)V

    .line 472
    iget-object p0, p0, Lcom/sonymobile/album/cinema/ui/screengrab/ScreenGrabListFragment$2;->this$0:Lcom/sonymobile/album/cinema/ui/screengrab/ScreenGrabListFragment;

    invoke-static {p0}, Lcom/sonymobile/album/cinema/ui/screengrab/ScreenGrabListFragment;->-$$Nest$fgetmActionMode(Lcom/sonymobile/album/cinema/ui/screengrab/ScreenGrabListFragment;)Landroidx/appcompat/view/ActionMode;

    move-result-object p0

    invoke-virtual {p0}, Landroidx/appcompat/view/ActionMode;->invalidate()V

    return v2

    :cond_4
    const/4 p0, 0x0

    return p0
.end method

.method public onCreateActionMode(Landroidx/appcompat/view/ActionMode;Landroid/view/Menu;)Z
    .locals 2

    .line 432
    iget-object v0, p0, Lcom/sonymobile/album/cinema/ui/screengrab/ScreenGrabListFragment$2;->this$0:Lcom/sonymobile/album/cinema/ui/screengrab/ScreenGrabListFragment;

    invoke-static {v0}, Lcom/sonymobile/album/cinema/ui/screengrab/ScreenGrabListFragment;->-$$Nest$fgetmItemChoiceHelper(Lcom/sonymobile/album/cinema/ui/screengrab/ScreenGrabListFragment;)Lcom/sonymobile/album/cinema/common/widget/ItemChoiceHelper;

    move-result-object v0

    const/4 v1, 0x2

    invoke-virtual {v0, v1}, Lcom/sonymobile/album/cinema/common/widget/ItemChoiceHelper;->setChoiceMode(I)V

    .line 433
    iget-object v0, p0, Lcom/sonymobile/album/cinema/ui/screengrab/ScreenGrabListFragment$2;->this$0:Lcom/sonymobile/album/cinema/ui/screengrab/ScreenGrabListFragment;

    sget v1, Lcom/sonymobile/album/cinema/R$menu;->action_mode_screengrab_list_multi_select:I

    invoke-static {v0, p1, p2, v1}, Lcom/sonymobile/album/cinema/ui/screengrab/ScreenGrabListFragment;->-$$Nest$minflateMenu(Lcom/sonymobile/album/cinema/ui/screengrab/ScreenGrabListFragment;Landroidx/appcompat/view/ActionMode;Landroid/view/Menu;I)V

    .line 434
    invoke-virtual {p1, p0}, Landroidx/appcompat/view/ActionMode;->setTag(Ljava/lang/Object;)V

    .line 435
    iget-object p0, p0, Lcom/sonymobile/album/cinema/ui/screengrab/ScreenGrabListFragment$2;->this$0:Lcom/sonymobile/album/cinema/ui/screengrab/ScreenGrabListFragment;

    invoke-static {p0}, Lcom/sonymobile/album/cinema/ui/screengrab/ScreenGrabListFragment;->-$$Nest$mgetSelectedFavoriteCount(Lcom/sonymobile/album/cinema/ui/screengrab/ScreenGrabListFragment;)I

    move-result p1

    invoke-static {p0, p1}, Lcom/sonymobile/album/cinema/ui/screengrab/ScreenGrabListFragment;->-$$Nest$fputmSelectedFavorites(Lcom/sonymobile/album/cinema/ui/screengrab/ScreenGrabListFragment;I)V

    const/4 p0, 0x1

    return p0
.end method

.method public onDestroyActionMode(Landroidx/appcompat/view/ActionMode;)V
    .locals 1

    .line 481
    iget-object p1, p0, Lcom/sonymobile/album/cinema/ui/screengrab/ScreenGrabListFragment$2;->this$0:Lcom/sonymobile/album/cinema/ui/screengrab/ScreenGrabListFragment;

    invoke-static {p1}, Lcom/sonymobile/album/cinema/ui/screengrab/ScreenGrabListFragment;->-$$Nest$fgetmItemChoiceHelper(Lcom/sonymobile/album/cinema/ui/screengrab/ScreenGrabListFragment;)Lcom/sonymobile/album/cinema/common/widget/ItemChoiceHelper;

    move-result-object p1

    const/4 v0, 0x0

    invoke-virtual {p1, v0}, Lcom/sonymobile/album/cinema/common/widget/ItemChoiceHelper;->setChoiceMode(I)V

    .line 482
    iget-object p0, p0, Lcom/sonymobile/album/cinema/ui/screengrab/ScreenGrabListFragment$2;->this$0:Lcom/sonymobile/album/cinema/ui/screengrab/ScreenGrabListFragment;

    const/4 p1, 0x0

    invoke-static {p0, p1}, Lcom/sonymobile/album/cinema/ui/screengrab/ScreenGrabListFragment;->-$$Nest$fputmActionMode(Lcom/sonymobile/album/cinema/ui/screengrab/ScreenGrabListFragment;Landroidx/appcompat/view/ActionMode;)V

    return-void
.end method

.method public onPrepareActionMode(Landroidx/appcompat/view/ActionMode;Landroid/view/Menu;)Z
    .locals 4

    .line 441
    iget-object v0, p0, Lcom/sonymobile/album/cinema/ui/screengrab/ScreenGrabListFragment$2;->this$0:Lcom/sonymobile/album/cinema/ui/screengrab/ScreenGrabListFragment;

    invoke-static {v0}, Lcom/sonymobile/album/cinema/ui/screengrab/ScreenGrabListFragment;->-$$Nest$fgetmItemChoiceHelper(Lcom/sonymobile/album/cinema/ui/screengrab/ScreenGrabListFragment;)Lcom/sonymobile/album/cinema/common/widget/ItemChoiceHelper;

    move-result-object v0

    invoke-virtual {v0}, Lcom/sonymobile/album/cinema/common/widget/ItemChoiceHelper;->getCheckedItemCount()I

    move-result v0

    .line 442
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

    :goto_0
    if-eqz v0, :cond_1

    .line 444
    iget-object p0, p0, Lcom/sonymobile/album/cinema/ui/screengrab/ScreenGrabListFragment$2;->this$0:Lcom/sonymobile/album/cinema/ui/screengrab/ScreenGrabListFragment;

    invoke-static {p0}, Lcom/sonymobile/album/cinema/ui/screengrab/ScreenGrabListFragment;->-$$Nest$fgetmSelectedFavorites(Lcom/sonymobile/album/cinema/ui/screengrab/ScreenGrabListFragment;)I

    move-result p0

    if-ne v0, p0, :cond_1

    move p0, v1

    goto :goto_1

    :cond_1
    move p0, p1

    .line 445
    :goto_1
    sget v0, Lcom/sonymobile/album/cinema/R$id;->action_add_favorite:I

    invoke-interface {p2, v0}, Landroid/view/Menu;->findItem(I)Landroid/view/MenuItem;

    move-result-object v0

    if-nez p0, :cond_2

    if-eqz v2, :cond_2

    move v3, v1

    goto :goto_2

    :cond_2
    move v3, p1

    :goto_2
    invoke-interface {v0, v3}, Landroid/view/MenuItem;->setVisible(Z)Landroid/view/MenuItem;

    .line 446
    sget v0, Lcom/sonymobile/album/cinema/R$id;->action_remove_favorite:I

    invoke-interface {p2, v0}, Landroid/view/Menu;->findItem(I)Landroid/view/MenuItem;

    move-result-object v0

    if-eqz p0, :cond_3

    if-eqz v2, :cond_3

    move p1, v1

    :cond_3
    invoke-interface {v0, p1}, Landroid/view/MenuItem;->setVisible(Z)Landroid/view/MenuItem;

    .line 447
    sget p0, Lcom/sonymobile/album/cinema/R$id;->action_share:I

    invoke-interface {p2, p0}, Landroid/view/Menu;->findItem(I)Landroid/view/MenuItem;

    move-result-object p0

    invoke-interface {p0, v2}, Landroid/view/MenuItem;->setVisible(Z)Landroid/view/MenuItem;

    .line 448
    sget p0, Lcom/sonymobile/album/cinema/R$id;->action_delete:I

    invoke-interface {p2, p0}, Landroid/view/Menu;->findItem(I)Landroid/view/MenuItem;

    move-result-object p0

    invoke-interface {p0, v2}, Landroid/view/MenuItem;->setVisible(Z)Landroid/view/MenuItem;

    return v1
.end method
