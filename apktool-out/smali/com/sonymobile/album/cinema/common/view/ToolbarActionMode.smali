.class public Lcom/sonymobile/album/cinema/common/view/ToolbarActionMode;
.super Landroidx/appcompat/view/ActionMode;
.source "ToolbarActionMode.java"

# interfaces
.implements Landroidx/appcompat/widget/Toolbar$OnMenuItemClickListener;
.implements Landroid/view/View$OnClickListener;


# instance fields
.field private final mCallback:Landroidx/appcompat/view/ActionMode$Callback;

.field private mFinished:Z

.field private final mToolbar:Landroidx/appcompat/widget/Toolbar;


# direct methods
.method public constructor <init>(Landroidx/appcompat/widget/Toolbar;Landroidx/appcompat/view/ActionMode$Callback;)V
    .locals 0

    .line 29
    invoke-direct {p0}, Landroidx/appcompat/view/ActionMode;-><init>()V

    .line 30
    iput-object p1, p0, Lcom/sonymobile/album/cinema/common/view/ToolbarActionMode;->mToolbar:Landroidx/appcompat/widget/Toolbar;

    .line 31
    invoke-virtual {p1, p0}, Landroidx/appcompat/widget/Toolbar;->setOnMenuItemClickListener(Landroidx/appcompat/widget/Toolbar$OnMenuItemClickListener;)V

    .line 32
    invoke-virtual {p1, p0}, Landroidx/appcompat/widget/Toolbar;->setNavigationOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 33
    iput-object p2, p0, Lcom/sonymobile/album/cinema/common/view/ToolbarActionMode;->mCallback:Landroidx/appcompat/view/ActionMode$Callback;

    .line 34
    invoke-virtual {p0}, Lcom/sonymobile/album/cinema/common/view/ToolbarActionMode;->getMenu()Landroid/view/Menu;

    move-result-object p1

    invoke-interface {p2, p0, p1}, Landroidx/appcompat/view/ActionMode$Callback;->onCreateActionMode(Landroidx/appcompat/view/ActionMode;Landroid/view/Menu;)Z

    .line 35
    invoke-virtual {p0}, Lcom/sonymobile/album/cinema/common/view/ToolbarActionMode;->getMenu()Landroid/view/Menu;

    move-result-object p1

    invoke-interface {p2, p0, p1}, Landroidx/appcompat/view/ActionMode$Callback;->onPrepareActionMode(Landroidx/appcompat/view/ActionMode;Landroid/view/Menu;)Z

    return-void
.end method


# virtual methods
.method public finish()V
    .locals 1

    .line 55
    iget-boolean v0, p0, Lcom/sonymobile/album/cinema/common/view/ToolbarActionMode;->mFinished:Z

    if-eqz v0, :cond_0

    return-void

    :cond_0
    const/4 v0, 0x1

    .line 58
    iput-boolean v0, p0, Lcom/sonymobile/album/cinema/common/view/ToolbarActionMode;->mFinished:Z

    const/4 v0, 0x0

    .line 59
    invoke-virtual {p0, v0}, Lcom/sonymobile/album/cinema/common/view/ToolbarActionMode;->setTitle(Ljava/lang/CharSequence;)V

    .line 60
    invoke-virtual {p0, v0}, Lcom/sonymobile/album/cinema/common/view/ToolbarActionMode;->setSubtitle(Ljava/lang/CharSequence;)V

    .line 61
    invoke-virtual {p0}, Lcom/sonymobile/album/cinema/common/view/ToolbarActionMode;->getMenu()Landroid/view/Menu;

    move-result-object v0

    invoke-interface {v0}, Landroid/view/Menu;->close()V

    .line 62
    invoke-virtual {p0}, Lcom/sonymobile/album/cinema/common/view/ToolbarActionMode;->getMenu()Landroid/view/Menu;

    move-result-object v0

    invoke-interface {v0}, Landroid/view/Menu;->clear()V

    .line 63
    iget-object v0, p0, Lcom/sonymobile/album/cinema/common/view/ToolbarActionMode;->mCallback:Landroidx/appcompat/view/ActionMode$Callback;

    invoke-interface {v0, p0}, Landroidx/appcompat/view/ActionMode$Callback;->onDestroyActionMode(Landroidx/appcompat/view/ActionMode;)V

    return-void
.end method

.method public getCustomView()Landroid/view/View;
    .locals 0

    const/4 p0, 0x0

    return-object p0
.end method

.method public getMenu()Landroid/view/Menu;
    .locals 0

    .line 68
    iget-object p0, p0, Lcom/sonymobile/album/cinema/common/view/ToolbarActionMode;->mToolbar:Landroidx/appcompat/widget/Toolbar;

    invoke-virtual {p0}, Landroidx/appcompat/widget/Toolbar;->getMenu()Landroid/view/Menu;

    move-result-object p0

    return-object p0
.end method

.method public getMenuInflater()Landroid/view/MenuInflater;
    .locals 0

    const/4 p0, 0x0

    return-object p0
.end method

.method public getSubtitle()Ljava/lang/CharSequence;
    .locals 0

    .line 83
    iget-object p0, p0, Lcom/sonymobile/album/cinema/common/view/ToolbarActionMode;->mToolbar:Landroidx/appcompat/widget/Toolbar;

    invoke-virtual {p0}, Landroidx/appcompat/widget/Toolbar;->getSubtitle()Ljava/lang/CharSequence;

    move-result-object p0

    return-object p0
.end method

.method public getTitle()Ljava/lang/CharSequence;
    .locals 0

    .line 73
    iget-object p0, p0, Lcom/sonymobile/album/cinema/common/view/ToolbarActionMode;->mToolbar:Landroidx/appcompat/widget/Toolbar;

    invoke-virtual {p0}, Landroidx/appcompat/widget/Toolbar;->getTitle()Ljava/lang/CharSequence;

    move-result-object p0

    return-object p0
.end method

.method public inflateMenu(I)V
    .locals 0

    .line 117
    iget-object p0, p0, Lcom/sonymobile/album/cinema/common/view/ToolbarActionMode;->mToolbar:Landroidx/appcompat/widget/Toolbar;

    invoke-virtual {p0, p1}, Landroidx/appcompat/widget/Toolbar;->inflateMenu(I)V

    return-void
.end method

.method public invalidate()V
    .locals 2

    .line 50
    iget-object v0, p0, Lcom/sonymobile/album/cinema/common/view/ToolbarActionMode;->mCallback:Landroidx/appcompat/view/ActionMode$Callback;

    invoke-virtual {p0}, Lcom/sonymobile/album/cinema/common/view/ToolbarActionMode;->getMenu()Landroid/view/Menu;

    move-result-object v1

    invoke-interface {v0, p0, v1}, Landroidx/appcompat/view/ActionMode$Callback;->onPrepareActionMode(Landroidx/appcompat/view/ActionMode;Landroid/view/Menu;)Z

    return-void
.end method

.method public onClick(Landroid/view/View;)V
    .locals 0

    .line 113
    invoke-virtual {p0}, Lcom/sonymobile/album/cinema/common/view/ToolbarActionMode;->finish()V

    return-void
.end method

.method public onMenuItemClick(Landroid/view/MenuItem;)Z
    .locals 1

    .line 108
    iget-object v0, p0, Lcom/sonymobile/album/cinema/common/view/ToolbarActionMode;->mCallback:Landroidx/appcompat/view/ActionMode$Callback;

    invoke-interface {v0, p0, p1}, Landroidx/appcompat/view/ActionMode$Callback;->onActionItemClicked(Landroidx/appcompat/view/ActionMode;Landroid/view/MenuItem;)Z

    move-result p0

    return p0
.end method

.method public setCustomView(Landroid/view/View;)V
    .locals 0

    return-void
.end method

.method public setSubtitle(I)V
    .locals 0

    .line 88
    iget-object p0, p0, Lcom/sonymobile/album/cinema/common/view/ToolbarActionMode;->mToolbar:Landroidx/appcompat/widget/Toolbar;

    invoke-virtual {p0, p1}, Landroidx/appcompat/widget/Toolbar;->setSubtitle(I)V

    return-void
.end method

.method public setSubtitle(Ljava/lang/CharSequence;)V
    .locals 0

    .line 45
    iget-object p0, p0, Lcom/sonymobile/album/cinema/common/view/ToolbarActionMode;->mToolbar:Landroidx/appcompat/widget/Toolbar;

    invoke-virtual {p0, p1}, Landroidx/appcompat/widget/Toolbar;->setSubtitle(Ljava/lang/CharSequence;)V

    return-void
.end method

.method public setTitle(I)V
    .locals 0

    .line 78
    iget-object p0, p0, Lcom/sonymobile/album/cinema/common/view/ToolbarActionMode;->mToolbar:Landroidx/appcompat/widget/Toolbar;

    invoke-virtual {p0, p1}, Landroidx/appcompat/widget/Toolbar;->setTitle(I)V

    return-void
.end method

.method public setTitle(Ljava/lang/CharSequence;)V
    .locals 0

    .line 40
    iget-object p0, p0, Lcom/sonymobile/album/cinema/common/view/ToolbarActionMode;->mToolbar:Landroidx/appcompat/widget/Toolbar;

    invoke-virtual {p0, p1}, Landroidx/appcompat/widget/Toolbar;->setTitle(Ljava/lang/CharSequence;)V

    return-void
.end method
