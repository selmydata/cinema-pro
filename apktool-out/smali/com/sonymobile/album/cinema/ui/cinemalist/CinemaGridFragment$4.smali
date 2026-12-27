.class Lcom/sonymobile/album/cinema/ui/cinemalist/CinemaGridFragment$4;
.super Ljava/lang/Object;
.source "CinemaGridFragment.java"

# interfaces
.implements Landroidx/appcompat/view/ActionMode$Callback;


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/sonymobile/album/cinema/ui/cinemalist/CinemaGridFragment;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lcom/sonymobile/album/cinema/ui/cinemalist/CinemaGridFragment;


# direct methods
.method constructor <init>(Lcom/sonymobile/album/cinema/ui/cinemalist/CinemaGridFragment;)V
    .locals 0

    .line 505
    iput-object p1, p0, Lcom/sonymobile/album/cinema/ui/cinemalist/CinemaGridFragment$4;->this$0:Lcom/sonymobile/album/cinema/ui/cinemalist/CinemaGridFragment;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onActionItemClicked(Landroidx/appcompat/view/ActionMode;Landroid/view/MenuItem;)Z
    .locals 3

    .line 531
    sget v0, Lcom/sonymobile/album/cinema/R$id;->action_add_favorite:I

    invoke-interface {p2}, Landroid/view/MenuItem;->getItemId()I

    move-result v1

    const/4 v2, 0x1

    if-ne v0, v1, :cond_0

    .line 532
    iget-object p0, p0, Lcom/sonymobile/album/cinema/ui/cinemalist/CinemaGridFragment$4;->this$0:Lcom/sonymobile/album/cinema/ui/cinemalist/CinemaGridFragment;

    invoke-static {p0}, Lcom/sonymobile/album/cinema/ui/cinemalist/CinemaGridFragment;->-$$Nest$mstartAddFavoriteAction(Lcom/sonymobile/album/cinema/ui/cinemalist/CinemaGridFragment;)V

    .line 533
    invoke-virtual {p1}, Landroidx/appcompat/view/ActionMode;->finish()V

    return v2

    .line 535
    :cond_0
    sget v0, Lcom/sonymobile/album/cinema/R$id;->action_remove_favorite:I

    invoke-interface {p2}, Landroid/view/MenuItem;->getItemId()I

    move-result v1

    if-ne v0, v1, :cond_1

    .line 536
    iget-object p0, p0, Lcom/sonymobile/album/cinema/ui/cinemalist/CinemaGridFragment$4;->this$0:Lcom/sonymobile/album/cinema/ui/cinemalist/CinemaGridFragment;

    invoke-static {p0}, Lcom/sonymobile/album/cinema/ui/cinemalist/CinemaGridFragment;->-$$Nest$mstartRemoveFavoriteAction(Lcom/sonymobile/album/cinema/ui/cinemalist/CinemaGridFragment;)V

    .line 537
    invoke-virtual {p1}, Landroidx/appcompat/view/ActionMode;->finish()V

    return v2

    .line 539
    :cond_1
    sget v0, Lcom/sonymobile/album/cinema/R$id;->action_share:I

    invoke-interface {p2}, Landroid/view/MenuItem;->getItemId()I

    move-result v1

    if-ne v0, v1, :cond_2

    .line 540
    iget-object p0, p0, Lcom/sonymobile/album/cinema/ui/cinemalist/CinemaGridFragment$4;->this$0:Lcom/sonymobile/album/cinema/ui/cinemalist/CinemaGridFragment;

    invoke-static {p0}, Lcom/sonymobile/album/cinema/ui/cinemalist/CinemaGridFragment;->-$$Nest$mstartShareAction(Lcom/sonymobile/album/cinema/ui/cinemalist/CinemaGridFragment;)V

    .line 541
    invoke-virtual {p1}, Landroidx/appcompat/view/ActionMode;->finish()V

    return v2

    .line 543
    :cond_2
    sget p1, Lcom/sonymobile/album/cinema/R$id;->action_delete:I

    invoke-interface {p2}, Landroid/view/MenuItem;->getItemId()I

    move-result v0

    if-ne p1, v0, :cond_3

    .line 544
    iget-object p0, p0, Lcom/sonymobile/album/cinema/ui/cinemalist/CinemaGridFragment$4;->this$0:Lcom/sonymobile/album/cinema/ui/cinemalist/CinemaGridFragment;

    invoke-static {p0}, Lcom/sonymobile/album/cinema/ui/cinemalist/CinemaGridFragment;->-$$Nest$mshowDeleteDialog(Lcom/sonymobile/album/cinema/ui/cinemalist/CinemaGridFragment;)V

    return v2

    .line 546
    :cond_3
    sget p1, Lcom/sonymobile/album/cinema/R$id;->action_select_all:I

    invoke-interface {p2}, Landroid/view/MenuItem;->getItemId()I

    move-result p2

    if-ne p1, p2, :cond_4

    .line 547
    iget-object p1, p0, Lcom/sonymobile/album/cinema/ui/cinemalist/CinemaGridFragment$4;->this$0:Lcom/sonymobile/album/cinema/ui/cinemalist/CinemaGridFragment;

    invoke-static {p1}, Lcom/sonymobile/album/cinema/ui/cinemalist/CinemaGridFragment;->-$$Nest$fgetmItemChoiceHelper(Lcom/sonymobile/album/cinema/ui/cinemalist/CinemaGridFragment;)Lcom/sonymobile/album/cinema/common/widget/ItemChoiceHelper;

    move-result-object p1

    iget-object p2, p0, Lcom/sonymobile/album/cinema/ui/cinemalist/CinemaGridFragment$4;->this$0:Lcom/sonymobile/album/cinema/ui/cinemalist/CinemaGridFragment;

    invoke-virtual {p2}, Lcom/sonymobile/album/cinema/ui/cinemalist/CinemaGridFragment;->getAdapter()Landroidx/recyclerview/widget/RecyclerView$Adapter;

    move-result-object p2

    check-cast p2, Lcom/sonymobile/album/cinema/ui/cinemalist/CinemaItemAdapter;

    invoke-virtual {p2}, Lcom/sonymobile/album/cinema/ui/cinemalist/CinemaItemAdapter;->size()I

    move-result p2

    invoke-virtual {p1, p2, v2}, Lcom/sonymobile/album/cinema/common/widget/ItemChoiceHelper;->allChoices(IZ)V

    .line 548
    iget-object p1, p0, Lcom/sonymobile/album/cinema/ui/cinemalist/CinemaGridFragment$4;->this$0:Lcom/sonymobile/album/cinema/ui/cinemalist/CinemaGridFragment;

    invoke-static {p1}, Lcom/sonymobile/album/cinema/ui/cinemalist/CinemaGridFragment;->-$$Nest$mgetSelectedFavoriteCount(Lcom/sonymobile/album/cinema/ui/cinemalist/CinemaGridFragment;)I

    move-result p2

    invoke-static {p1, p2}, Lcom/sonymobile/album/cinema/ui/cinemalist/CinemaGridFragment;->-$$Nest$fputmSelectedFavorites(Lcom/sonymobile/album/cinema/ui/cinemalist/CinemaGridFragment;I)V

    .line 549
    iget-object p0, p0, Lcom/sonymobile/album/cinema/ui/cinemalist/CinemaGridFragment$4;->this$0:Lcom/sonymobile/album/cinema/ui/cinemalist/CinemaGridFragment;

    invoke-static {p0}, Lcom/sonymobile/album/cinema/ui/cinemalist/CinemaGridFragment;->-$$Nest$fgetmActionMode(Lcom/sonymobile/album/cinema/ui/cinemalist/CinemaGridFragment;)Landroidx/appcompat/view/ActionMode;

    move-result-object p0

    invoke-virtual {p0}, Landroidx/appcompat/view/ActionMode;->invalidate()V

    return v2

    :cond_4
    const/4 p0, 0x0

    return p0
.end method

.method public onCreateActionMode(Landroidx/appcompat/view/ActionMode;Landroid/view/Menu;)Z
    .locals 2

    .line 509
    iget-object v0, p0, Lcom/sonymobile/album/cinema/ui/cinemalist/CinemaGridFragment$4;->this$0:Lcom/sonymobile/album/cinema/ui/cinemalist/CinemaGridFragment;

    invoke-static {v0}, Lcom/sonymobile/album/cinema/ui/cinemalist/CinemaGridFragment;->-$$Nest$fgetmItemChoiceHelper(Lcom/sonymobile/album/cinema/ui/cinemalist/CinemaGridFragment;)Lcom/sonymobile/album/cinema/common/widget/ItemChoiceHelper;

    move-result-object v0

    const/4 v1, 0x2

    invoke-virtual {v0, v1}, Lcom/sonymobile/album/cinema/common/widget/ItemChoiceHelper;->setChoiceMode(I)V

    .line 510
    iget-object v0, p0, Lcom/sonymobile/album/cinema/ui/cinemalist/CinemaGridFragment$4;->this$0:Lcom/sonymobile/album/cinema/ui/cinemalist/CinemaGridFragment;

    sget v1, Lcom/sonymobile/album/cinema/R$menu;->action_mode_cinema_list_multi_select:I

    invoke-static {v0, p1, p2, v1}, Lcom/sonymobile/album/cinema/ui/cinemalist/CinemaGridFragment;->-$$Nest$minflateMenu(Lcom/sonymobile/album/cinema/ui/cinemalist/CinemaGridFragment;Landroidx/appcompat/view/ActionMode;Landroid/view/Menu;I)V

    .line 511
    invoke-virtual {p1, p0}, Landroidx/appcompat/view/ActionMode;->setTag(Ljava/lang/Object;)V

    .line 512
    iget-object p0, p0, Lcom/sonymobile/album/cinema/ui/cinemalist/CinemaGridFragment$4;->this$0:Lcom/sonymobile/album/cinema/ui/cinemalist/CinemaGridFragment;

    invoke-static {p0}, Lcom/sonymobile/album/cinema/ui/cinemalist/CinemaGridFragment;->-$$Nest$mgetSelectedFavoriteCount(Lcom/sonymobile/album/cinema/ui/cinemalist/CinemaGridFragment;)I

    move-result p1

    invoke-static {p0, p1}, Lcom/sonymobile/album/cinema/ui/cinemalist/CinemaGridFragment;->-$$Nest$fputmSelectedFavorites(Lcom/sonymobile/album/cinema/ui/cinemalist/CinemaGridFragment;I)V

    const/4 p0, 0x1

    return p0
.end method

.method public onDestroyActionMode(Landroidx/appcompat/view/ActionMode;)V
    .locals 1

    .line 558
    iget-object p1, p0, Lcom/sonymobile/album/cinema/ui/cinemalist/CinemaGridFragment$4;->this$0:Lcom/sonymobile/album/cinema/ui/cinemalist/CinemaGridFragment;

    invoke-static {p1}, Lcom/sonymobile/album/cinema/ui/cinemalist/CinemaGridFragment;->-$$Nest$fgetmItemChoiceHelper(Lcom/sonymobile/album/cinema/ui/cinemalist/CinemaGridFragment;)Lcom/sonymobile/album/cinema/common/widget/ItemChoiceHelper;

    move-result-object p1

    const/4 v0, 0x0

    invoke-virtual {p1, v0}, Lcom/sonymobile/album/cinema/common/widget/ItemChoiceHelper;->setChoiceMode(I)V

    .line 559
    iget-object p0, p0, Lcom/sonymobile/album/cinema/ui/cinemalist/CinemaGridFragment$4;->this$0:Lcom/sonymobile/album/cinema/ui/cinemalist/CinemaGridFragment;

    const/4 p1, 0x0

    invoke-static {p0, p1}, Lcom/sonymobile/album/cinema/ui/cinemalist/CinemaGridFragment;->-$$Nest$fputmActionMode(Lcom/sonymobile/album/cinema/ui/cinemalist/CinemaGridFragment;Landroidx/appcompat/view/ActionMode;)V

    return-void
.end method

.method public onPrepareActionMode(Landroidx/appcompat/view/ActionMode;Landroid/view/Menu;)Z
    .locals 4

    .line 518
    iget-object v0, p0, Lcom/sonymobile/album/cinema/ui/cinemalist/CinemaGridFragment$4;->this$0:Lcom/sonymobile/album/cinema/ui/cinemalist/CinemaGridFragment;

    invoke-static {v0}, Lcom/sonymobile/album/cinema/ui/cinemalist/CinemaGridFragment;->-$$Nest$fgetmItemChoiceHelper(Lcom/sonymobile/album/cinema/ui/cinemalist/CinemaGridFragment;)Lcom/sonymobile/album/cinema/common/widget/ItemChoiceHelper;

    move-result-object v0

    invoke-virtual {v0}, Lcom/sonymobile/album/cinema/common/widget/ItemChoiceHelper;->getCheckedItemCount()I

    move-result v0

    .line 519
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

    .line 521
    iget-object p0, p0, Lcom/sonymobile/album/cinema/ui/cinemalist/CinemaGridFragment$4;->this$0:Lcom/sonymobile/album/cinema/ui/cinemalist/CinemaGridFragment;

    invoke-static {p0}, Lcom/sonymobile/album/cinema/ui/cinemalist/CinemaGridFragment;->-$$Nest$fgetmSelectedFavorites(Lcom/sonymobile/album/cinema/ui/cinemalist/CinemaGridFragment;)I

    move-result p0

    if-ne v0, p0, :cond_1

    move p0, v1

    goto :goto_1

    :cond_1
    move p0, p1

    .line 522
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

    .line 523
    sget v0, Lcom/sonymobile/album/cinema/R$id;->action_remove_favorite:I

    invoke-interface {p2, v0}, Landroid/view/Menu;->findItem(I)Landroid/view/MenuItem;

    move-result-object v0

    if-eqz p0, :cond_3

    if-eqz v2, :cond_3

    move p1, v1

    :cond_3
    invoke-interface {v0, p1}, Landroid/view/MenuItem;->setVisible(Z)Landroid/view/MenuItem;

    .line 524
    sget p0, Lcom/sonymobile/album/cinema/R$id;->action_share:I

    invoke-interface {p2, p0}, Landroid/view/Menu;->findItem(I)Landroid/view/MenuItem;

    move-result-object p0

    invoke-interface {p0, v2}, Landroid/view/MenuItem;->setVisible(Z)Landroid/view/MenuItem;

    .line 525
    sget p0, Lcom/sonymobile/album/cinema/R$id;->action_delete:I

    invoke-interface {p2, p0}, Landroid/view/Menu;->findItem(I)Landroid/view/MenuItem;

    move-result-object p0

    invoke-interface {p0, v2}, Landroid/view/MenuItem;->setVisible(Z)Landroid/view/MenuItem;

    return v1
.end method
