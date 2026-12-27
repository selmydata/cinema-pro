.class Lcom/sonymobile/album/cinema/ui/project/ProjectFragment$8$1;
.super Ljava/lang/Object;
.source "ProjectFragment.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/sonymobile/album/cinema/ui/project/ProjectFragment$8;->onPrepareActionMode(Landroidx/appcompat/view/ActionMode;Landroid/view/Menu;)Z
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$1:Lcom/sonymobile/album/cinema/ui/project/ProjectFragment$8;

.field final synthetic val$combineView:Landroid/view/View;

.field final synthetic val$titleTextView:Landroid/widget/TextView;

.field final synthetic val$toolbar:Landroidx/appcompat/widget/Toolbar;


# direct methods
.method constructor <init>(Lcom/sonymobile/album/cinema/ui/project/ProjectFragment$8;Landroid/view/View;Landroid/widget/TextView;Landroidx/appcompat/widget/Toolbar;)V
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()V"
        }
    .end annotation

    .line 1042
    iput-object p1, p0, Lcom/sonymobile/album/cinema/ui/project/ProjectFragment$8$1;->this$1:Lcom/sonymobile/album/cinema/ui/project/ProjectFragment$8;

    iput-object p2, p0, Lcom/sonymobile/album/cinema/ui/project/ProjectFragment$8$1;->val$combineView:Landroid/view/View;

    iput-object p3, p0, Lcom/sonymobile/album/cinema/ui/project/ProjectFragment$8$1;->val$titleTextView:Landroid/widget/TextView;

    iput-object p4, p0, Lcom/sonymobile/album/cinema/ui/project/ProjectFragment$8$1;->val$toolbar:Landroidx/appcompat/widget/Toolbar;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .locals 10

    const/4 v0, 0x2

    .line 1045
    new-array v0, v0, [I

    .line 1046
    iget-object v1, p0, Lcom/sonymobile/album/cinema/ui/project/ProjectFragment$8$1;->val$combineView:Landroid/view/View;

    invoke-virtual {v1, v0}, Landroid/view/View;->getLocationOnScreen([I)V

    const/4 v1, 0x0

    .line 1047
    aget v0, v0, v1

    .line 1048
    iget-object v1, p0, Lcom/sonymobile/album/cinema/ui/project/ProjectFragment$8$1;->this$1:Lcom/sonymobile/album/cinema/ui/project/ProjectFragment$8;

    iget-object v1, v1, Lcom/sonymobile/album/cinema/ui/project/ProjectFragment$8;->this$0:Lcom/sonymobile/album/cinema/ui/project/ProjectFragment;

    invoke-virtual {v1}, Lcom/sonymobile/album/cinema/ui/project/ProjectFragment;->getAppCompatActivity()Landroidx/appcompat/app/AppCompatActivity;

    move-result-object v1

    invoke-virtual {v1}, Landroidx/appcompat/app/AppCompatActivity;->getResources()Landroid/content/res/Resources;

    move-result-object v1

    invoke-virtual {v1}, Landroid/content/res/Resources;->getDisplayMetrics()Landroid/util/DisplayMetrics;

    move-result-object v1

    iget v1, v1, Landroid/util/DisplayMetrics;->widthPixels:I

    .line 1051
    iget-object v2, p0, Lcom/sonymobile/album/cinema/ui/project/ProjectFragment$8$1;->this$1:Lcom/sonymobile/album/cinema/ui/project/ProjectFragment$8;

    iget-object v2, v2, Lcom/sonymobile/album/cinema/ui/project/ProjectFragment$8;->this$0:Lcom/sonymobile/album/cinema/ui/project/ProjectFragment;

    invoke-virtual {v2}, Lcom/sonymobile/album/cinema/ui/project/ProjectFragment;->getAppCompatActivity()Landroidx/appcompat/app/AppCompatActivity;

    move-result-object v2

    sget v3, Lcom/sonymobile/album/cinema/R$id;->action_bar_constraint_layout:I

    invoke-virtual {v2, v3}, Landroidx/appcompat/app/AppCompatActivity;->findViewById(I)Landroid/view/View;

    move-result-object v2

    check-cast v2, Landroidx/constraintlayout/widget/ConstraintLayout;

    .line 1053
    new-instance v9, Landroidx/constraintlayout/widget/ConstraintSet;

    invoke-direct {v9}, Landroidx/constraintlayout/widget/ConstraintSet;-><init>()V

    .line 1054
    invoke-virtual {v9, v2}, Landroidx/constraintlayout/widget/ConstraintSet;->clone(Landroidx/constraintlayout/widget/ConstraintLayout;)V

    .line 1056
    iget-object v3, p0, Lcom/sonymobile/album/cinema/ui/project/ProjectFragment$8$1;->val$titleTextView:Landroid/widget/TextView;

    invoke-virtual {v3}, Landroid/widget/TextView;->getId()I

    move-result v4

    iget-object v3, p0, Lcom/sonymobile/album/cinema/ui/project/ProjectFragment$8$1;->val$toolbar:Landroidx/appcompat/widget/Toolbar;

    .line 1058
    invoke-virtual {v3}, Landroidx/appcompat/widget/Toolbar;->getNavigationIcon()Landroid/graphics/drawable/Drawable;

    move-result-object v3

    invoke-virtual {v3}, Landroid/graphics/drawable/Drawable;->getIntrinsicWidth()I

    move-result v3

    iget-object v5, p0, Lcom/sonymobile/album/cinema/ui/project/ProjectFragment$8$1;->val$toolbar:Landroidx/appcompat/widget/Toolbar;

    .line 1059
    invoke-virtual {v5}, Landroidx/appcompat/widget/Toolbar;->getContentInsetStart()I

    move-result v5

    add-int v8, v3, v5

    const/4 v5, 0x6

    const/4 v6, 0x0

    const/4 v7, 0x6

    move-object v3, v9

    .line 1056
    invoke-virtual/range {v3 .. v8}, Landroidx/constraintlayout/widget/ConstraintSet;->connect(IIIII)V

    .line 1061
    iget-object v3, p0, Lcom/sonymobile/album/cinema/ui/project/ProjectFragment$8$1;->this$1:Lcom/sonymobile/album/cinema/ui/project/ProjectFragment$8;

    iget-object v3, v3, Lcom/sonymobile/album/cinema/ui/project/ProjectFragment$8;->this$0:Lcom/sonymobile/album/cinema/ui/project/ProjectFragment;

    invoke-virtual {v3}, Lcom/sonymobile/album/cinema/ui/project/ProjectFragment;->getAppCompatActivity()Landroidx/appcompat/app/AppCompatActivity;

    move-result-object v3

    invoke-virtual {v3}, Landroidx/appcompat/app/AppCompatActivity;->getResources()Landroid/content/res/Resources;

    move-result-object v3

    .line 1062
    invoke-virtual {v3}, Landroid/content/res/Resources;->getConfiguration()Landroid/content/res/Configuration;

    move-result-object v3

    invoke-virtual {v3}, Landroid/content/res/Configuration;->getLayoutDirection()I

    move-result v3

    const/4 v4, 0x1

    if-ne v3, v4, :cond_0

    .line 1064
    iget-object v1, p0, Lcom/sonymobile/album/cinema/ui/project/ProjectFragment$8$1;->val$titleTextView:Landroid/widget/TextView;

    invoke-virtual {v1}, Landroid/widget/TextView;->getId()I

    move-result v4

    iget-object p0, p0, Lcom/sonymobile/album/cinema/ui/project/ProjectFragment$8$1;->val$combineView:Landroid/view/View;

    .line 1066
    invoke-virtual {p0}, Landroid/view/View;->getMeasuredWidth()I

    move-result p0

    add-int v8, v0, p0

    const/4 v5, 0x7

    const/4 v6, 0x0

    const/4 v7, 0x7

    move-object v3, v9

    .line 1064
    invoke-virtual/range {v3 .. v8}, Landroidx/constraintlayout/widget/ConstraintSet;->connect(IIIII)V

    goto :goto_0

    .line 1069
    :cond_0
    iget-object p0, p0, Lcom/sonymobile/album/cinema/ui/project/ProjectFragment$8$1;->val$titleTextView:Landroid/widget/TextView;

    invoke-virtual {p0}, Landroid/widget/TextView;->getId()I

    move-result v4

    const/4 v7, 0x7

    sub-int v8, v1, v0

    const/4 v5, 0x7

    const/4 v6, 0x0

    move-object v3, v9

    invoke-virtual/range {v3 .. v8}, Landroidx/constraintlayout/widget/ConstraintSet;->connect(IIIII)V

    .line 1074
    :goto_0
    invoke-virtual {v9, v2}, Landroidx/constraintlayout/widget/ConstraintSet;->applyTo(Landroidx/constraintlayout/widget/ConstraintLayout;)V

    return-void
.end method
