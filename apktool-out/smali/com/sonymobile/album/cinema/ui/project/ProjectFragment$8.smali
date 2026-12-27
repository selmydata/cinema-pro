.class Lcom/sonymobile/album/cinema/ui/project/ProjectFragment$8;
.super Ljava/lang/Object;
.source "ProjectFragment.java"

# interfaces
.implements Landroidx/appcompat/view/ActionMode$Callback;


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/sonymobile/album/cinema/ui/project/ProjectFragment;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lcom/sonymobile/album/cinema/ui/project/ProjectFragment;


# direct methods
.method constructor <init>(Lcom/sonymobile/album/cinema/ui/project/ProjectFragment;)V
    .locals 0

    .line 1010
    iput-object p1, p0, Lcom/sonymobile/album/cinema/ui/project/ProjectFragment$8;->this$0:Lcom/sonymobile/album/cinema/ui/project/ProjectFragment;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onActionItemClicked(Landroidx/appcompat/view/ActionMode;Landroid/view/MenuItem;)Z
    .locals 3

    .line 1087
    sget v0, Lcom/sonymobile/album/cinema/R$id;->action_combine:I

    invoke-interface {p2}, Landroid/view/MenuItem;->getItemId()I

    move-result v1

    const/4 v2, 0x1

    if-ne v0, v1, :cond_0

    .line 1088
    iget-object p0, p0, Lcom/sonymobile/album/cinema/ui/project/ProjectFragment$8;->this$0:Lcom/sonymobile/album/cinema/ui/project/ProjectFragment;

    invoke-static {p0}, Lcom/sonymobile/album/cinema/ui/project/ProjectFragment;->-$$Nest$mcheckAndStartCombine(Lcom/sonymobile/album/cinema/ui/project/ProjectFragment;)V

    return v2

    .line 1090
    :cond_0
    sget v0, Lcom/sonymobile/album/cinema/R$id;->action_add_favorite:I

    invoke-interface {p2}, Landroid/view/MenuItem;->getItemId()I

    move-result v1

    if-ne v0, v1, :cond_1

    .line 1091
    iget-object p0, p0, Lcom/sonymobile/album/cinema/ui/project/ProjectFragment$8;->this$0:Lcom/sonymobile/album/cinema/ui/project/ProjectFragment;

    invoke-static {p0}, Lcom/sonymobile/album/cinema/ui/project/ProjectFragment;->-$$Nest$mstartAddFavoriteAction(Lcom/sonymobile/album/cinema/ui/project/ProjectFragment;)V

    .line 1092
    invoke-virtual {p1}, Landroidx/appcompat/view/ActionMode;->finish()V

    return v2

    .line 1094
    :cond_1
    sget v0, Lcom/sonymobile/album/cinema/R$id;->action_remove_favorite:I

    invoke-interface {p2}, Landroid/view/MenuItem;->getItemId()I

    move-result v1

    if-ne v0, v1, :cond_2

    .line 1095
    iget-object p0, p0, Lcom/sonymobile/album/cinema/ui/project/ProjectFragment$8;->this$0:Lcom/sonymobile/album/cinema/ui/project/ProjectFragment;

    invoke-static {p0}, Lcom/sonymobile/album/cinema/ui/project/ProjectFragment;->-$$Nest$mstartRemoveFavoriteAction(Lcom/sonymobile/album/cinema/ui/project/ProjectFragment;)V

    .line 1096
    invoke-virtual {p1}, Landroidx/appcompat/view/ActionMode;->finish()V

    return v2

    .line 1098
    :cond_2
    sget v0, Lcom/sonymobile/album/cinema/R$id;->action_share:I

    invoke-interface {p2}, Landroid/view/MenuItem;->getItemId()I

    move-result v1

    if-ne v0, v1, :cond_3

    .line 1099
    iget-object p0, p0, Lcom/sonymobile/album/cinema/ui/project/ProjectFragment$8;->this$0:Lcom/sonymobile/album/cinema/ui/project/ProjectFragment;

    invoke-static {p0}, Lcom/sonymobile/album/cinema/ui/project/ProjectFragment;->-$$Nest$mstartShareAction(Lcom/sonymobile/album/cinema/ui/project/ProjectFragment;)V

    .line 1100
    invoke-virtual {p1}, Landroidx/appcompat/view/ActionMode;->finish()V

    return v2

    .line 1102
    :cond_3
    sget p1, Lcom/sonymobile/album/cinema/R$id;->action_delete:I

    invoke-interface {p2}, Landroid/view/MenuItem;->getItemId()I

    move-result v0

    if-ne p1, v0, :cond_4

    .line 1103
    iget-object p0, p0, Lcom/sonymobile/album/cinema/ui/project/ProjectFragment$8;->this$0:Lcom/sonymobile/album/cinema/ui/project/ProjectFragment;

    invoke-static {p0}, Lcom/sonymobile/album/cinema/ui/project/ProjectFragment;->-$$Nest$mshowDeleteDialog(Lcom/sonymobile/album/cinema/ui/project/ProjectFragment;)V

    return v2

    .line 1105
    :cond_4
    sget p1, Lcom/sonymobile/album/cinema/R$id;->action_select_all:I

    invoke-interface {p2}, Landroid/view/MenuItem;->getItemId()I

    move-result v0

    if-ne p1, v0, :cond_5

    .line 1106
    iget-object p1, p0, Lcom/sonymobile/album/cinema/ui/project/ProjectFragment$8;->this$0:Lcom/sonymobile/album/cinema/ui/project/ProjectFragment;

    invoke-static {p1}, Lcom/sonymobile/album/cinema/ui/project/ProjectFragment;->-$$Nest$fgetmItemChoiceHelper(Lcom/sonymobile/album/cinema/ui/project/ProjectFragment;)Lcom/sonymobile/album/cinema/common/widget/ItemChoiceHelper;

    move-result-object p1

    iget-object p2, p0, Lcom/sonymobile/album/cinema/ui/project/ProjectFragment$8;->this$0:Lcom/sonymobile/album/cinema/ui/project/ProjectFragment;

    invoke-virtual {p2}, Lcom/sonymobile/album/cinema/ui/project/ProjectFragment;->getAdapter()Landroidx/recyclerview/widget/RecyclerView$Adapter;

    move-result-object p2

    check-cast p2, Lcom/sonymobile/album/cinema/ui/project/ClipItemAdapter;

    invoke-virtual {p2}, Lcom/sonymobile/album/cinema/ui/project/ClipItemAdapter;->size()I

    move-result p2

    iget-object v0, p0, Lcom/sonymobile/album/cinema/ui/project/ProjectFragment$8;->this$0:Lcom/sonymobile/album/cinema/ui/project/ProjectFragment;

    invoke-static {v0}, Lcom/sonymobile/album/cinema/ui/project/ProjectFragment;->-$$Nest$fgetmIsOrderReversed(Lcom/sonymobile/album/cinema/ui/project/ProjectFragment;)Z

    move-result v0

    xor-int/2addr v0, v2

    invoke-virtual {p1, p2, v0}, Lcom/sonymobile/album/cinema/common/widget/ItemChoiceHelper;->allChoices(IZ)V

    .line 1107
    iget-object p1, p0, Lcom/sonymobile/album/cinema/ui/project/ProjectFragment$8;->this$0:Lcom/sonymobile/album/cinema/ui/project/ProjectFragment;

    invoke-static {p1}, Lcom/sonymobile/album/cinema/ui/project/ProjectFragment;->-$$Nest$mgetSelectedFavoriteCount(Lcom/sonymobile/album/cinema/ui/project/ProjectFragment;)I

    move-result p2

    invoke-static {p1, p2}, Lcom/sonymobile/album/cinema/ui/project/ProjectFragment;->-$$Nest$fputmSelectedFavorites(Lcom/sonymobile/album/cinema/ui/project/ProjectFragment;I)V

    .line 1108
    iget-object p0, p0, Lcom/sonymobile/album/cinema/ui/project/ProjectFragment$8;->this$0:Lcom/sonymobile/album/cinema/ui/project/ProjectFragment;

    invoke-static {p0}, Lcom/sonymobile/album/cinema/ui/project/ProjectFragment;->-$$Nest$fgetmActionMode(Lcom/sonymobile/album/cinema/ui/project/ProjectFragment;)Landroidx/appcompat/view/ActionMode;

    move-result-object p0

    invoke-virtual {p0}, Landroidx/appcompat/view/ActionMode;->invalidate()V

    return v2

    .line 1110
    :cond_5
    sget p1, Lcom/sonymobile/album/cinema/R$id;->action_delete_project:I

    invoke-interface {p2}, Landroid/view/MenuItem;->getItemId()I

    move-result p2

    if-ne p1, p2, :cond_6

    .line 1111
    iget-object p0, p0, Lcom/sonymobile/album/cinema/ui/project/ProjectFragment$8;->this$0:Lcom/sonymobile/album/cinema/ui/project/ProjectFragment;

    invoke-static {p0}, Lcom/sonymobile/album/cinema/ui/project/ProjectFragment;->-$$Nest$mshowDeleteProjectDialog(Lcom/sonymobile/album/cinema/ui/project/ProjectFragment;)V

    return v2

    :cond_6
    const/4 p0, 0x0

    return p0
.end method

.method public onCreateActionMode(Landroidx/appcompat/view/ActionMode;Landroid/view/Menu;)Z
    .locals 2

    .line 1014
    iget-object v0, p0, Lcom/sonymobile/album/cinema/ui/project/ProjectFragment$8;->this$0:Lcom/sonymobile/album/cinema/ui/project/ProjectFragment;

    invoke-static {v0}, Lcom/sonymobile/album/cinema/ui/project/ProjectFragment;->-$$Nest$fgetmItemChoiceHelper(Lcom/sonymobile/album/cinema/ui/project/ProjectFragment;)Lcom/sonymobile/album/cinema/common/widget/ItemChoiceHelper;

    move-result-object v0

    const/4 v1, 0x2

    invoke-virtual {v0, v1}, Lcom/sonymobile/album/cinema/common/widget/ItemChoiceHelper;->setChoiceMode(I)V

    .line 1015
    iget-object v0, p0, Lcom/sonymobile/album/cinema/ui/project/ProjectFragment$8;->this$0:Lcom/sonymobile/album/cinema/ui/project/ProjectFragment;

    sget v1, Lcom/sonymobile/album/cinema/R$menu;->action_mode_clip_list_multi_select:I

    invoke-static {v0, p1, p2, v1}, Lcom/sonymobile/album/cinema/ui/project/ProjectFragment;->-$$Nest$minflateMenu(Lcom/sonymobile/album/cinema/ui/project/ProjectFragment;Landroidx/appcompat/view/ActionMode;Landroid/view/Menu;I)V

    .line 1016
    invoke-virtual {p1, p0}, Landroidx/appcompat/view/ActionMode;->setTag(Ljava/lang/Object;)V

    .line 1017
    iget-object p0, p0, Lcom/sonymobile/album/cinema/ui/project/ProjectFragment$8;->this$0:Lcom/sonymobile/album/cinema/ui/project/ProjectFragment;

    invoke-static {p0}, Lcom/sonymobile/album/cinema/ui/project/ProjectFragment;->-$$Nest$mgetSelectedFavoriteCount(Lcom/sonymobile/album/cinema/ui/project/ProjectFragment;)I

    move-result p1

    invoke-static {p0, p1}, Lcom/sonymobile/album/cinema/ui/project/ProjectFragment;->-$$Nest$fputmSelectedFavorites(Lcom/sonymobile/album/cinema/ui/project/ProjectFragment;I)V

    const/4 p0, 0x1

    return p0
.end method

.method public onDestroyActionMode(Landroidx/appcompat/view/ActionMode;)V
    .locals 1

    .line 1120
    iget-object p1, p0, Lcom/sonymobile/album/cinema/ui/project/ProjectFragment$8;->this$0:Lcom/sonymobile/album/cinema/ui/project/ProjectFragment;

    invoke-static {p1}, Lcom/sonymobile/album/cinema/ui/project/ProjectFragment;->-$$Nest$fgetmItemChoiceHelper(Lcom/sonymobile/album/cinema/ui/project/ProjectFragment;)Lcom/sonymobile/album/cinema/common/widget/ItemChoiceHelper;

    move-result-object p1

    const/4 v0, 0x0

    invoke-virtual {p1, v0}, Lcom/sonymobile/album/cinema/common/widget/ItemChoiceHelper;->setChoiceMode(I)V

    .line 1121
    iget-object p1, p0, Lcom/sonymobile/album/cinema/ui/project/ProjectFragment$8;->this$0:Lcom/sonymobile/album/cinema/ui/project/ProjectFragment;

    invoke-static {p1}, Lcom/sonymobile/album/cinema/ui/project/ProjectFragment;->access$300(Lcom/sonymobile/album/cinema/ui/project/ProjectFragment;)V

    .line 1122
    iget-object p1, p0, Lcom/sonymobile/album/cinema/ui/project/ProjectFragment$8;->this$0:Lcom/sonymobile/album/cinema/ui/project/ProjectFragment;

    invoke-virtual {p1}, Lcom/sonymobile/album/cinema/ui/project/ProjectFragment;->getAppCompatActivity()Landroidx/appcompat/app/AppCompatActivity;

    move-result-object p1

    sget v0, Lcom/sonymobile/album/cinema/R$id;->toolbar_title:I

    invoke-virtual {p1, v0}, Landroidx/appcompat/app/AppCompatActivity;->findViewById(I)Landroid/view/View;

    move-result-object p1

    const/16 v0, 0x8

    invoke-virtual {p1, v0}, Landroid/view/View;->setVisibility(I)V

    .line 1123
    iget-object p0, p0, Lcom/sonymobile/album/cinema/ui/project/ProjectFragment$8;->this$0:Lcom/sonymobile/album/cinema/ui/project/ProjectFragment;

    const/4 p1, 0x0

    invoke-static {p0, p1}, Lcom/sonymobile/album/cinema/ui/project/ProjectFragment;->-$$Nest$fputmActionMode(Lcom/sonymobile/album/cinema/ui/project/ProjectFragment;Landroidx/appcompat/view/ActionMode;)V

    return-void
.end method

.method public onPrepareActionMode(Landroidx/appcompat/view/ActionMode;Landroid/view/Menu;)Z
    .locals 10

    .line 1023
    iget-object v0, p0, Lcom/sonymobile/album/cinema/ui/project/ProjectFragment$8;->this$0:Lcom/sonymobile/album/cinema/ui/project/ProjectFragment;

    invoke-static {v0}, Lcom/sonymobile/album/cinema/ui/project/ProjectFragment;->-$$Nest$fgetmItemChoiceHelper(Lcom/sonymobile/album/cinema/ui/project/ProjectFragment;)Lcom/sonymobile/album/cinema/common/widget/ItemChoiceHelper;

    move-result-object v0

    invoke-virtual {v0}, Lcom/sonymobile/album/cinema/common/widget/ItemChoiceHelper;->getCheckedItemCount()I

    move-result v0

    .line 1024
    iget-object v1, p0, Lcom/sonymobile/album/cinema/ui/project/ProjectFragment$8;->this$0:Lcom/sonymobile/album/cinema/ui/project/ProjectFragment;

    invoke-virtual {v1}, Lcom/sonymobile/album/cinema/ui/project/ProjectFragment;->getAppCompatActivity()Landroidx/appcompat/app/AppCompatActivity;

    move-result-object v1

    sget v2, Lcom/sonymobile/album/cinema/R$id;->action_bar:I

    invoke-virtual {v1, v2}, Landroidx/appcompat/app/AppCompatActivity;->findViewById(I)Landroid/view/View;

    move-result-object v1

    check-cast v1, Landroidx/appcompat/widget/Toolbar;

    .line 1025
    iget-object v2, p0, Lcom/sonymobile/album/cinema/ui/project/ProjectFragment$8;->this$0:Lcom/sonymobile/album/cinema/ui/project/ProjectFragment;

    invoke-virtual {v2}, Lcom/sonymobile/album/cinema/ui/project/ProjectFragment;->getAppCompatActivity()Landroidx/appcompat/app/AppCompatActivity;

    move-result-object v2

    sget v3, Lcom/sonymobile/album/cinema/R$id;->toolbar_title:I

    invoke-virtual {v2, v3}, Landroidx/appcompat/app/AppCompatActivity;->findViewById(I)Landroid/view/View;

    move-result-object v2

    check-cast v2, Landroid/widget/TextView;

    const/4 v3, 0x0

    const/4 v4, 0x1

    if-lez v0, :cond_0

    move v5, v4

    goto :goto_0

    :cond_0
    move v5, v3

    .line 1027
    :goto_0
    sget v6, Lcom/sonymobile/album/cinema/R$id;->action_combine:I

    invoke-interface {p2, v6}, Landroid/view/Menu;->findItem(I)Landroid/view/MenuItem;

    move-result-object v6

    .line 1028
    invoke-interface {v6, v5}, Landroid/view/MenuItem;->setVisible(Z)Landroid/view/MenuItem;

    if-eqz v0, :cond_1

    .line 1029
    iget-object v7, p0, Lcom/sonymobile/album/cinema/ui/project/ProjectFragment$8;->this$0:Lcom/sonymobile/album/cinema/ui/project/ProjectFragment;

    invoke-static {v7}, Lcom/sonymobile/album/cinema/ui/project/ProjectFragment;->-$$Nest$fgetmSelectedFavorites(Lcom/sonymobile/album/cinema/ui/project/ProjectFragment;)I

    move-result v7

    if-ne v0, v7, :cond_1

    move v7, v4

    goto :goto_1

    :cond_1
    move v7, v3

    .line 1030
    :goto_1
    sget v8, Lcom/sonymobile/album/cinema/R$id;->action_add_favorite:I

    invoke-interface {p2, v8}, Landroid/view/Menu;->findItem(I)Landroid/view/MenuItem;

    move-result-object v8

    if-nez v7, :cond_2

    if-eqz v5, :cond_2

    move v9, v4

    goto :goto_2

    :cond_2
    move v9, v3

    :goto_2
    invoke-interface {v8, v9}, Landroid/view/MenuItem;->setVisible(Z)Landroid/view/MenuItem;

    .line 1031
    sget v8, Lcom/sonymobile/album/cinema/R$id;->action_remove_favorite:I

    invoke-interface {p2, v8}, Landroid/view/Menu;->findItem(I)Landroid/view/MenuItem;

    move-result-object v8

    if-eqz v7, :cond_3

    if-eqz v5, :cond_3

    move v7, v4

    goto :goto_3

    :cond_3
    move v7, v3

    :goto_3
    invoke-interface {v8, v7}, Landroid/view/MenuItem;->setVisible(Z)Landroid/view/MenuItem;

    .line 1032
    sget v7, Lcom/sonymobile/album/cinema/R$id;->action_share:I

    invoke-interface {p2, v7}, Landroid/view/Menu;->findItem(I)Landroid/view/MenuItem;

    move-result-object v7

    invoke-interface {v7, v5}, Landroid/view/MenuItem;->setVisible(Z)Landroid/view/MenuItem;

    .line 1033
    sget v7, Lcom/sonymobile/album/cinema/R$id;->action_delete:I

    invoke-interface {p2, v7}, Landroid/view/Menu;->findItem(I)Landroid/view/MenuItem;

    move-result-object p2

    invoke-interface {p2, v5}, Landroid/view/MenuItem;->setVisible(Z)Landroid/view/MenuItem;

    .line 1035
    invoke-interface {v6}, Landroid/view/MenuItem;->getItemId()I

    move-result p2

    invoke-virtual {v1, p2}, Landroidx/appcompat/widget/Toolbar;->findViewById(I)Landroid/view/View;

    move-result-object p2

    if-eqz p2, :cond_4

    .line 1036
    invoke-virtual {p2}, Landroid/view/View;->getVisibility()I

    move-result v5

    if-nez v5, :cond_4

    iget-object v5, p0, Lcom/sonymobile/album/cinema/ui/project/ProjectFragment$8;->this$0:Lcom/sonymobile/album/cinema/ui/project/ProjectFragment;

    .line 1037
    invoke-virtual {v5}, Lcom/sonymobile/album/cinema/ui/project/ProjectFragment;->getAppCompatActivity()Landroidx/appcompat/app/AppCompatActivity;

    move-result-object v5

    invoke-virtual {v5}, Landroidx/appcompat/app/AppCompatActivity;->getResources()Landroid/content/res/Resources;

    move-result-object v5

    invoke-virtual {v5}, Landroid/content/res/Resources;->getConfiguration()Landroid/content/res/Configuration;

    move-result-object v5

    iget v5, v5, Landroid/content/res/Configuration;->orientation:I

    if-ne v5, v4, :cond_4

    .line 1039
    const-string v5, ""

    invoke-virtual {p1, v5}, Landroidx/appcompat/view/ActionMode;->setTitle(Ljava/lang/CharSequence;)V

    .line 1040
    invoke-virtual {v2, v3}, Landroid/widget/TextView;->setVisibility(I)V

    .line 1041
    invoke-static {v0}, Ljava/lang/String;->valueOf(I)Ljava/lang/String;

    move-result-object p1

    invoke-virtual {v2, p1}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 1042
    new-instance p1, Lcom/sonymobile/album/cinema/ui/project/ProjectFragment$8$1;

    invoke-direct {p1, p0, p2, v2, v1}, Lcom/sonymobile/album/cinema/ui/project/ProjectFragment$8$1;-><init>(Lcom/sonymobile/album/cinema/ui/project/ProjectFragment$8;Landroid/view/View;Landroid/widget/TextView;Landroidx/appcompat/widget/Toolbar;)V

    invoke-virtual {p2, p1}, Landroid/view/View;->post(Ljava/lang/Runnable;)Z

    goto :goto_4

    :cond_4
    const/16 p0, 0x8

    .line 1079
    invoke-virtual {v2, p0}, Landroid/widget/TextView;->setVisibility(I)V

    .line 1080
    invoke-static {v0}, Ljava/lang/String;->valueOf(I)Ljava/lang/String;

    move-result-object p0

    invoke-virtual {p1, p0}, Landroidx/appcompat/view/ActionMode;->setTitle(Ljava/lang/CharSequence;)V

    :goto_4
    return v4
.end method
