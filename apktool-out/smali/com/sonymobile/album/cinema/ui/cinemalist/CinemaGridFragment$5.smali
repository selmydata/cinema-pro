.class Lcom/sonymobile/album/cinema/ui/cinemalist/CinemaGridFragment$5;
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

    .line 563
    iput-object p1, p0, Lcom/sonymobile/album/cinema/ui/cinemalist/CinemaGridFragment$5;->this$0:Lcom/sonymobile/album/cinema/ui/cinemalist/CinemaGridFragment;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onActionItemClicked(Landroidx/appcompat/view/ActionMode;Landroid/view/MenuItem;)Z
    .locals 2

    .line 589
    sget v0, Lcom/sonymobile/album/cinema/R$id;->action_add_favorite:I

    invoke-interface {p2}, Landroid/view/MenuItem;->getItemId()I

    move-result v1

    if-ne v0, v1, :cond_0

    .line 590
    iget-object p0, p0, Lcom/sonymobile/album/cinema/ui/cinemalist/CinemaGridFragment$5;->this$0:Lcom/sonymobile/album/cinema/ui/cinemalist/CinemaGridFragment;

    invoke-static {p0}, Lcom/sonymobile/album/cinema/ui/cinemalist/CinemaGridFragment;->-$$Nest$mstartAddFavoriteAction(Lcom/sonymobile/album/cinema/ui/cinemalist/CinemaGridFragment;)V

    goto :goto_0

    .line 591
    :cond_0
    sget v0, Lcom/sonymobile/album/cinema/R$id;->action_remove_favorite:I

    invoke-interface {p2}, Landroid/view/MenuItem;->getItemId()I

    move-result p2

    if-ne v0, p2, :cond_1

    .line 592
    iget-object p0, p0, Lcom/sonymobile/album/cinema/ui/cinemalist/CinemaGridFragment$5;->this$0:Lcom/sonymobile/album/cinema/ui/cinemalist/CinemaGridFragment;

    invoke-static {p0}, Lcom/sonymobile/album/cinema/ui/cinemalist/CinemaGridFragment;->-$$Nest$mstartRemoveFavoriteAction(Lcom/sonymobile/album/cinema/ui/cinemalist/CinemaGridFragment;)V

    .line 594
    :cond_1
    :goto_0
    invoke-virtual {p1}, Landroidx/appcompat/view/ActionMode;->finish()V

    const/4 p0, 0x1

    return p0
.end method

.method public onCreateActionMode(Landroidx/appcompat/view/ActionMode;Landroid/view/Menu;)Z
    .locals 2

    .line 567
    iget-object v0, p0, Lcom/sonymobile/album/cinema/ui/cinemalist/CinemaGridFragment$5;->this$0:Lcom/sonymobile/album/cinema/ui/cinemalist/CinemaGridFragment;

    invoke-static {v0}, Lcom/sonymobile/album/cinema/ui/cinemalist/CinemaGridFragment;->-$$Nest$fgetmItemChoiceHelper(Lcom/sonymobile/album/cinema/ui/cinemalist/CinemaGridFragment;)Lcom/sonymobile/album/cinema/common/widget/ItemChoiceHelper;

    move-result-object v0

    const/4 v1, 0x2

    invoke-virtual {v0, v1}, Lcom/sonymobile/album/cinema/common/widget/ItemChoiceHelper;->setChoiceMode(I)V

    .line 568
    iget-object v0, p0, Lcom/sonymobile/album/cinema/ui/cinemalist/CinemaGridFragment$5;->this$0:Lcom/sonymobile/album/cinema/ui/cinemalist/CinemaGridFragment;

    sget v1, Lcom/sonymobile/album/cinema/R$menu;->action_mode_favorite:I

    invoke-static {v0, p1, p2, v1}, Lcom/sonymobile/album/cinema/ui/cinemalist/CinemaGridFragment;->-$$Nest$minflateMenu(Lcom/sonymobile/album/cinema/ui/cinemalist/CinemaGridFragment;Landroidx/appcompat/view/ActionMode;Landroid/view/Menu;I)V

    .line 569
    invoke-virtual {p1, p0}, Landroidx/appcompat/view/ActionMode;->setTag(Ljava/lang/Object;)V

    .line 570
    iget-object p0, p0, Lcom/sonymobile/album/cinema/ui/cinemalist/CinemaGridFragment$5;->this$0:Lcom/sonymobile/album/cinema/ui/cinemalist/CinemaGridFragment;

    invoke-static {p0}, Lcom/sonymobile/album/cinema/ui/cinemalist/CinemaGridFragment;->-$$Nest$mgetSelectedFavoriteCount(Lcom/sonymobile/album/cinema/ui/cinemalist/CinemaGridFragment;)I

    move-result p1

    invoke-static {p0, p1}, Lcom/sonymobile/album/cinema/ui/cinemalist/CinemaGridFragment;->-$$Nest$fputmSelectedFavorites(Lcom/sonymobile/album/cinema/ui/cinemalist/CinemaGridFragment;I)V

    const/4 p0, 0x1

    return p0
.end method

.method public onDestroyActionMode(Landroidx/appcompat/view/ActionMode;)V
    .locals 1

    .line 600
    iget-object p1, p0, Lcom/sonymobile/album/cinema/ui/cinemalist/CinemaGridFragment$5;->this$0:Lcom/sonymobile/album/cinema/ui/cinemalist/CinemaGridFragment;

    invoke-static {p1}, Lcom/sonymobile/album/cinema/ui/cinemalist/CinemaGridFragment;->-$$Nest$fgetmItemChoiceHelper(Lcom/sonymobile/album/cinema/ui/cinemalist/CinemaGridFragment;)Lcom/sonymobile/album/cinema/common/widget/ItemChoiceHelper;

    move-result-object p1

    const/4 v0, 0x0

    invoke-virtual {p1, v0}, Lcom/sonymobile/album/cinema/common/widget/ItemChoiceHelper;->setChoiceMode(I)V

    .line 601
    iget-object p0, p0, Lcom/sonymobile/album/cinema/ui/cinemalist/CinemaGridFragment$5;->this$0:Lcom/sonymobile/album/cinema/ui/cinemalist/CinemaGridFragment;

    const/4 p1, 0x0

    invoke-static {p0, p1}, Lcom/sonymobile/album/cinema/ui/cinemalist/CinemaGridFragment;->-$$Nest$fputmActionMode(Lcom/sonymobile/album/cinema/ui/cinemalist/CinemaGridFragment;Landroidx/appcompat/view/ActionMode;)V

    return-void
.end method

.method public onPrepareActionMode(Landroidx/appcompat/view/ActionMode;Landroid/view/Menu;)Z
    .locals 4

    .line 576
    iget-object v0, p0, Lcom/sonymobile/album/cinema/ui/cinemalist/CinemaGridFragment$5;->this$0:Lcom/sonymobile/album/cinema/ui/cinemalist/CinemaGridFragment;

    invoke-static {v0}, Lcom/sonymobile/album/cinema/ui/cinemalist/CinemaGridFragment;->-$$Nest$fgetmItemChoiceHelper(Lcom/sonymobile/album/cinema/ui/cinemalist/CinemaGridFragment;)Lcom/sonymobile/album/cinema/common/widget/ItemChoiceHelper;

    move-result-object v0

    invoke-virtual {v0}, Lcom/sonymobile/album/cinema/common/widget/ItemChoiceHelper;->getCheckedItemCount()I

    move-result v0

    .line 577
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

    .line 579
    :goto_0
    sget v3, Lcom/sonymobile/album/cinema/R$id;->action_add_favorite:I

    invoke-interface {p2, v3}, Landroid/view/Menu;->findItem(I)Landroid/view/MenuItem;

    move-result-object v3

    invoke-interface {v3, v2}, Landroid/view/MenuItem;->setEnabled(Z)Landroid/view/MenuItem;

    .line 580
    sget v3, Lcom/sonymobile/album/cinema/R$id;->action_remove_favorite:I

    invoke-interface {p2, v3}, Landroid/view/Menu;->findItem(I)Landroid/view/MenuItem;

    move-result-object v3

    invoke-interface {v3, v2}, Landroid/view/MenuItem;->setEnabled(Z)Landroid/view/MenuItem;

    if-eqz v0, :cond_1

    .line 581
    iget-object p0, p0, Lcom/sonymobile/album/cinema/ui/cinemalist/CinemaGridFragment$5;->this$0:Lcom/sonymobile/album/cinema/ui/cinemalist/CinemaGridFragment;

    invoke-static {p0}, Lcom/sonymobile/album/cinema/ui/cinemalist/CinemaGridFragment;->-$$Nest$fgetmSelectedFavorites(Lcom/sonymobile/album/cinema/ui/cinemalist/CinemaGridFragment;)I

    move-result p0

    if-ne v0, p0, :cond_1

    move p1, v1

    .line 582
    :cond_1
    sget p0, Lcom/sonymobile/album/cinema/R$id;->action_add_favorite:I

    invoke-interface {p2, p0}, Landroid/view/Menu;->findItem(I)Landroid/view/MenuItem;

    move-result-object p0

    xor-int/lit8 v0, p1, 0x1

    invoke-interface {p0, v0}, Landroid/view/MenuItem;->setVisible(Z)Landroid/view/MenuItem;

    .line 583
    sget p0, Lcom/sonymobile/album/cinema/R$id;->action_remove_favorite:I

    invoke-interface {p2, p0}, Landroid/view/Menu;->findItem(I)Landroid/view/MenuItem;

    move-result-object p0

    invoke-interface {p0, p1}, Landroid/view/MenuItem;->setVisible(Z)Landroid/view/MenuItem;

    return v1
.end method
