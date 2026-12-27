.class Lcom/sonymobile/album/cinema/ui/project/ProjectFragment$12;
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

    .line 1238
    iput-object p1, p0, Lcom/sonymobile/album/cinema/ui/project/ProjectFragment$12;->this$0:Lcom/sonymobile/album/cinema/ui/project/ProjectFragment;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onActionItemClicked(Landroidx/appcompat/view/ActionMode;Landroid/view/MenuItem;)Z
    .locals 0

    .line 1258
    iget-object p0, p0, Lcom/sonymobile/album/cinema/ui/project/ProjectFragment$12;->this$0:Lcom/sonymobile/album/cinema/ui/project/ProjectFragment;

    invoke-static {p0}, Lcom/sonymobile/album/cinema/ui/project/ProjectFragment;->-$$Nest$mshowDeleteDialog(Lcom/sonymobile/album/cinema/ui/project/ProjectFragment;)V

    const/4 p0, 0x1

    return p0
.end method

.method public onCreateActionMode(Landroidx/appcompat/view/ActionMode;Landroid/view/Menu;)Z
    .locals 2

    .line 1242
    iget-object v0, p0, Lcom/sonymobile/album/cinema/ui/project/ProjectFragment$12;->this$0:Lcom/sonymobile/album/cinema/ui/project/ProjectFragment;

    invoke-static {v0}, Lcom/sonymobile/album/cinema/ui/project/ProjectFragment;->-$$Nest$fgetmItemChoiceHelper(Lcom/sonymobile/album/cinema/ui/project/ProjectFragment;)Lcom/sonymobile/album/cinema/common/widget/ItemChoiceHelper;

    move-result-object v0

    const/4 v1, 0x2

    invoke-virtual {v0, v1}, Lcom/sonymobile/album/cinema/common/widget/ItemChoiceHelper;->setChoiceMode(I)V

    .line 1243
    iget-object v0, p0, Lcom/sonymobile/album/cinema/ui/project/ProjectFragment$12;->this$0:Lcom/sonymobile/album/cinema/ui/project/ProjectFragment;

    sget v1, Lcom/sonymobile/album/cinema/R$menu;->action_mode_delete:I

    invoke-static {v0, p1, p2, v1}, Lcom/sonymobile/album/cinema/ui/project/ProjectFragment;->-$$Nest$minflateMenu(Lcom/sonymobile/album/cinema/ui/project/ProjectFragment;Landroidx/appcompat/view/ActionMode;Landroid/view/Menu;I)V

    .line 1244
    invoke-virtual {p1, p0}, Landroidx/appcompat/view/ActionMode;->setTag(Ljava/lang/Object;)V

    const/4 p0, 0x1

    return p0
.end method

.method public onDestroyActionMode(Landroidx/appcompat/view/ActionMode;)V
    .locals 1

    .line 1264
    iget-object p1, p0, Lcom/sonymobile/album/cinema/ui/project/ProjectFragment$12;->this$0:Lcom/sonymobile/album/cinema/ui/project/ProjectFragment;

    invoke-static {p1}, Lcom/sonymobile/album/cinema/ui/project/ProjectFragment;->-$$Nest$fgetmItemChoiceHelper(Lcom/sonymobile/album/cinema/ui/project/ProjectFragment;)Lcom/sonymobile/album/cinema/common/widget/ItemChoiceHelper;

    move-result-object p1

    const/4 v0, 0x0

    invoke-virtual {p1, v0}, Lcom/sonymobile/album/cinema/common/widget/ItemChoiceHelper;->setChoiceMode(I)V

    .line 1265
    iget-object p0, p0, Lcom/sonymobile/album/cinema/ui/project/ProjectFragment$12;->this$0:Lcom/sonymobile/album/cinema/ui/project/ProjectFragment;

    const/4 p1, 0x0

    invoke-static {p0, p1}, Lcom/sonymobile/album/cinema/ui/project/ProjectFragment;->-$$Nest$fputmActionMode(Lcom/sonymobile/album/cinema/ui/project/ProjectFragment;Landroidx/appcompat/view/ActionMode;)V

    return-void
.end method

.method public onPrepareActionMode(Landroidx/appcompat/view/ActionMode;Landroid/view/Menu;)Z
    .locals 1

    .line 1250
    iget-object p0, p0, Lcom/sonymobile/album/cinema/ui/project/ProjectFragment$12;->this$0:Lcom/sonymobile/album/cinema/ui/project/ProjectFragment;

    invoke-static {p0}, Lcom/sonymobile/album/cinema/ui/project/ProjectFragment;->-$$Nest$fgetmItemChoiceHelper(Lcom/sonymobile/album/cinema/ui/project/ProjectFragment;)Lcom/sonymobile/album/cinema/common/widget/ItemChoiceHelper;

    move-result-object p0

    invoke-virtual {p0}, Lcom/sonymobile/album/cinema/common/widget/ItemChoiceHelper;->getCheckedItemCount()I

    move-result p0

    .line 1251
    invoke-static {p0}, Ljava/lang/String;->valueOf(I)Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p1, v0}, Landroidx/appcompat/view/ActionMode;->setTitle(Ljava/lang/CharSequence;)V

    .line 1252
    sget p1, Lcom/sonymobile/album/cinema/R$id;->action_delete:I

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
