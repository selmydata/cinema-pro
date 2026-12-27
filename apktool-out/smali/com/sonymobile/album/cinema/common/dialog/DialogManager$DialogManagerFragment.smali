.class public final Lcom/sonymobile/album/cinema/common/dialog/DialogManager$DialogManagerFragment;
.super Landroidx/fragment/app/Fragment;
.source "DialogManager.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/sonymobile/album/cinema/common/dialog/DialogManager;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x19
    name = "DialogManagerFragment"
.end annotation


# instance fields
.field private mListener:Lcom/sonymobile/album/cinema/common/dialog/OnDialogResultListener;

.field private final mTaskHolder:Lcom/sonymobile/album/cinema/common/util/TaskHolder;


# direct methods
.method static bridge synthetic -$$Nest$mdismissAllDialogs(Lcom/sonymobile/album/cinema/common/dialog/DialogManager$DialogManagerFragment;)V
    .locals 0

    invoke-direct {p0}, Lcom/sonymobile/album/cinema/common/dialog/DialogManager$DialogManagerFragment;->dismissAllDialogs()V

    return-void
.end method

.method static bridge synthetic -$$Nest$mdismissAllDialogsImpl(Lcom/sonymobile/album/cinema/common/dialog/DialogManager$DialogManagerFragment;Z)V
    .locals 0

    invoke-direct {p0, p1}, Lcom/sonymobile/album/cinema/common/dialog/DialogManager$DialogManagerFragment;->dismissAllDialogsImpl(Z)V

    return-void
.end method

.method static bridge synthetic -$$Nest$mdismissDialog(Lcom/sonymobile/album/cinema/common/dialog/DialogManager$DialogManagerFragment;Ljava/lang/String;)V
    .locals 0

    invoke-direct {p0, p1}, Lcom/sonymobile/album/cinema/common/dialog/DialogManager$DialogManagerFragment;->dismissDialog(Ljava/lang/String;)V

    return-void
.end method

.method static bridge synthetic -$$Nest$mdismissDialogImpl(Lcom/sonymobile/album/cinema/common/dialog/DialogManager$DialogManagerFragment;Ljava/lang/String;)V
    .locals 0

    invoke-direct {p0, p1}, Lcom/sonymobile/album/cinema/common/dialog/DialogManager$DialogManagerFragment;->dismissDialogImpl(Ljava/lang/String;)V

    return-void
.end method

.method static bridge synthetic -$$Nest$mdismissTransientDialog(Lcom/sonymobile/album/cinema/common/dialog/DialogManager$DialogManagerFragment;)V
    .locals 0

    invoke-direct {p0}, Lcom/sonymobile/album/cinema/common/dialog/DialogManager$DialogManagerFragment;->dismissTransientDialog()V

    return-void
.end method

.method static bridge synthetic -$$Nest$mfindDialog(Lcom/sonymobile/album/cinema/common/dialog/DialogManager$DialogManagerFragment;Ljava/lang/String;)Landroidx/fragment/app/DialogFragment;
    .locals 0

    invoke-direct {p0, p1}, Lcom/sonymobile/album/cinema/common/dialog/DialogManager$DialogManagerFragment;->findDialog(Ljava/lang/String;)Landroidx/fragment/app/DialogFragment;

    move-result-object p0

    return-object p0
.end method

.method static bridge synthetic -$$Nest$misShowing(Lcom/sonymobile/album/cinema/common/dialog/DialogManager$DialogManagerFragment;Ljava/lang/String;)Z
    .locals 0

    invoke-direct {p0, p1}, Lcom/sonymobile/album/cinema/common/dialog/DialogManager$DialogManagerFragment;->isShowing(Ljava/lang/String;)Z

    move-result p0

    return p0
.end method

.method static bridge synthetic -$$Nest$msetListener(Lcom/sonymobile/album/cinema/common/dialog/DialogManager$DialogManagerFragment;Lcom/sonymobile/album/cinema/common/dialog/OnDialogResultListener;)V
    .locals 0

    invoke-direct {p0, p1}, Lcom/sonymobile/album/cinema/common/dialog/DialogManager$DialogManagerFragment;->setListener(Lcom/sonymobile/album/cinema/common/dialog/OnDialogResultListener;)V

    return-void
.end method

.method static bridge synthetic -$$Nest$mshowDialog(Lcom/sonymobile/album/cinema/common/dialog/DialogManager$DialogManagerFragment;Landroidx/fragment/app/DialogFragment;Ljava/lang/String;ZZ)V
    .locals 0

    invoke-direct {p0, p1, p2, p3, p4}, Lcom/sonymobile/album/cinema/common/dialog/DialogManager$DialogManagerFragment;->showDialog(Landroidx/fragment/app/DialogFragment;Ljava/lang/String;ZZ)V

    return-void
.end method

.method static bridge synthetic -$$Nest$mshowDialogImpl(Lcom/sonymobile/album/cinema/common/dialog/DialogManager$DialogManagerFragment;Landroidx/fragment/app/DialogFragment;Ljava/lang/String;ZZ)V
    .locals 0

    invoke-direct {p0, p1, p2, p3, p4}, Lcom/sonymobile/album/cinema/common/dialog/DialogManager$DialogManagerFragment;->showDialogImpl(Landroidx/fragment/app/DialogFragment;Ljava/lang/String;ZZ)V

    return-void
.end method

.method public constructor <init>()V
    .locals 1

    .line 91
    invoke-direct {p0}, Landroidx/fragment/app/Fragment;-><init>()V

    .line 93
    new-instance v0, Lcom/sonymobile/album/cinema/common/util/TaskHolder;

    invoke-direct {v0}, Lcom/sonymobile/album/cinema/common/util/TaskHolder;-><init>()V

    iput-object v0, p0, Lcom/sonymobile/album/cinema/common/dialog/DialogManager$DialogManagerFragment;->mTaskHolder:Lcom/sonymobile/album/cinema/common/util/TaskHolder;

    return-void
.end method

.method private dismissAllDialogs()V
    .locals 1

    .line 180
    new-instance v0, Lcom/sonymobile/album/cinema/common/dialog/DialogManager$DialogManagerFragment$3;

    invoke-direct {v0, p0}, Lcom/sonymobile/album/cinema/common/dialog/DialogManager$DialogManagerFragment$3;-><init>(Lcom/sonymobile/album/cinema/common/dialog/DialogManager$DialogManagerFragment;)V

    invoke-direct {p0, v0}, Lcom/sonymobile/album/cinema/common/dialog/DialogManager$DialogManagerFragment;->runOnTime(Ljava/lang/Runnable;)V

    return-void
.end method

.method private dismissAllDialogsImpl(Z)V
    .locals 3

    .line 201
    :try_start_0
    invoke-direct {p0}, Lcom/sonymobile/album/cinema/common/dialog/DialogManager$DialogManagerFragment;->getDialogFragments()Ljava/util/List;

    move-result-object v0

    invoke-interface {v0}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v0

    :cond_0
    :goto_0
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-eqz v1, :cond_1

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Landroidx/fragment/app/DialogFragment;

    .line 202
    invoke-direct {p0, v1}, Lcom/sonymobile/album/cinema/common/dialog/DialogManager$DialogManagerFragment;->isTransient(Landroidx/fragment/app/DialogFragment;)Z

    move-result v2

    if-ne v2, p1, :cond_0

    .line 203
    invoke-virtual {v1}, Landroidx/fragment/app/DialogFragment;->dismiss()V
    :try_end_0
    .catch Ljava/lang/IllegalStateException; {:try_start_0 .. :try_end_0} :catch_0

    goto :goto_0

    :catch_0
    :cond_1
    return-void
.end method

.method private dismissDialog(Ljava/lang/String;)V
    .locals 1

    .line 106
    new-instance v0, Lcom/sonymobile/album/cinema/common/dialog/DialogManager$DialogManagerFragment$1;

    invoke-direct {v0, p0, p1}, Lcom/sonymobile/album/cinema/common/dialog/DialogManager$DialogManagerFragment$1;-><init>(Lcom/sonymobile/album/cinema/common/dialog/DialogManager$DialogManagerFragment;Ljava/lang/String;)V

    invoke-direct {p0, v0}, Lcom/sonymobile/album/cinema/common/dialog/DialogManager$DialogManagerFragment;->runOnTime(Ljava/lang/Runnable;)V

    return-void
.end method

.method private dismissDialogImpl(Ljava/lang/String;)V
    .locals 0

    .line 117
    :try_start_0
    invoke-direct {p0, p1}, Lcom/sonymobile/album/cinema/common/dialog/DialogManager$DialogManagerFragment;->findDialog(Ljava/lang/String;)Landroidx/fragment/app/DialogFragment;

    move-result-object p0

    if-eqz p0, :cond_0

    .line 120
    invoke-virtual {p0}, Landroidx/fragment/app/DialogFragment;->dismiss()V
    :try_end_0
    .catch Ljava/lang/IllegalStateException; {:try_start_0 .. :try_end_0} :catch_0

    :catch_0
    :cond_0
    return-void
.end method

.method private dismissTransientDialog()V
    .locals 1

    .line 190
    new-instance v0, Lcom/sonymobile/album/cinema/common/dialog/DialogManager$DialogManagerFragment$4;

    invoke-direct {v0, p0}, Lcom/sonymobile/album/cinema/common/dialog/DialogManager$DialogManagerFragment$4;-><init>(Lcom/sonymobile/album/cinema/common/dialog/DialogManager$DialogManagerFragment;)V

    invoke-direct {p0, v0}, Lcom/sonymobile/album/cinema/common/dialog/DialogManager$DialogManagerFragment;->runOnTime(Ljava/lang/Runnable;)V

    return-void
.end method

.method private findDialog(Ljava/lang/String;)Landroidx/fragment/app/DialogFragment;
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "<T:",
            "Landroidx/fragment/app/DialogFragment;",
            ">(",
            "Ljava/lang/String;",
            ")TT;"
        }
    .end annotation

    .line 215
    invoke-virtual {p0}, Lcom/sonymobile/album/cinema/common/dialog/DialogManager$DialogManagerFragment;->getChildFragmentManager()Landroidx/fragment/app/FragmentManager;

    move-result-object p0

    invoke-virtual {p0, p1}, Landroidx/fragment/app/FragmentManager;->findFragmentByTag(Ljava/lang/String;)Landroidx/fragment/app/Fragment;

    move-result-object p0

    .line 217
    instance-of p1, p0, Landroidx/fragment/app/DialogFragment;

    if-eqz p1, :cond_0

    check-cast p0, Landroidx/fragment/app/DialogFragment;

    .line 218
    invoke-virtual {p0}, Landroidx/fragment/app/DialogFragment;->getShowsDialog()Z

    move-result p1

    if-eqz p1, :cond_0

    return-object p0

    :cond_0
    const/4 p0, 0x0

    return-object p0
.end method

.method private getDialogFragments()Ljava/util/List;
    .locals 3
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Ljava/util/List<",
            "Landroidx/fragment/app/DialogFragment;",
            ">;"
        }
    .end annotation

    .line 252
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    .line 254
    invoke-virtual {p0}, Lcom/sonymobile/album/cinema/common/dialog/DialogManager$DialogManagerFragment;->getChildFragmentManager()Landroidx/fragment/app/FragmentManager;

    move-result-object p0

    invoke-virtual {p0}, Landroidx/fragment/app/FragmentManager;->getFragments()Ljava/util/List;

    move-result-object p0

    if-nez p0, :cond_0

    return-object v0

    .line 260
    :cond_0
    invoke-interface {p0}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object p0

    :cond_1
    :goto_0
    invoke-interface {p0}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-eqz v1, :cond_3

    invoke-interface {p0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Landroidx/fragment/app/Fragment;

    .line 262
    instance-of v2, v1, Landroidx/fragment/app/DialogFragment;

    if-nez v2, :cond_2

    goto :goto_0

    .line 266
    :cond_2
    check-cast v1, Landroidx/fragment/app/DialogFragment;

    .line 268
    invoke-virtual {v1}, Landroidx/fragment/app/DialogFragment;->getShowsDialog()Z

    move-result v2

    if-eqz v2, :cond_1

    .line 269
    invoke-interface {v0, v1}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    goto :goto_0

    :cond_3
    return-object v0
.end method

.method private isShowing(Ljava/lang/String;)Z
    .locals 0

    .line 227
    invoke-direct {p0, p1}, Lcom/sonymobile/album/cinema/common/dialog/DialogManager$DialogManagerFragment;->findDialog(Ljava/lang/String;)Landroidx/fragment/app/DialogFragment;

    move-result-object p0

    if-eqz p0, :cond_0

    .line 229
    invoke-virtual {p0}, Landroidx/fragment/app/DialogFragment;->getDialog()Landroid/app/Dialog;

    move-result-object p1

    if-eqz p1, :cond_0

    invoke-virtual {p0}, Landroidx/fragment/app/DialogFragment;->getDialog()Landroid/app/Dialog;

    move-result-object p0

    invoke-virtual {p0}, Landroid/app/Dialog;->isShowing()Z

    move-result p0

    if-eqz p0, :cond_0

    const/4 p0, 0x1

    goto :goto_0

    :cond_0
    const/4 p0, 0x0

    :goto_0
    return p0
.end method

.method private isTransient(Landroidx/fragment/app/DialogFragment;)Z
    .locals 0

    .line 233
    instance-of p0, p1, Lcom/sonymobile/album/cinema/common/dialog/BaseDialogFragment;

    if-eqz p0, :cond_0

    check-cast p1, Lcom/sonymobile/album/cinema/common/dialog/BaseDialogFragment;

    .line 234
    invoke-virtual {p1}, Lcom/sonymobile/album/cinema/common/dialog/BaseDialogFragment;->isTransient()Z

    move-result p0

    if-eqz p0, :cond_0

    const/4 p0, 0x1

    goto :goto_0

    :cond_0
    const/4 p0, 0x0

    :goto_0
    return p0
.end method

.method private runOnTime(Ljava/lang/Runnable;)V
    .locals 1

    .line 277
    invoke-virtual {p0}, Lcom/sonymobile/album/cinema/common/dialog/DialogManager$DialogManagerFragment;->isResumed()Z

    move-result v0

    if-eqz v0, :cond_0

    .line 278
    invoke-interface {p1}, Ljava/lang/Runnable;->run()V

    goto :goto_0

    .line 280
    :cond_0
    iget-object p0, p0, Lcom/sonymobile/album/cinema/common/dialog/DialogManager$DialogManagerFragment;->mTaskHolder:Lcom/sonymobile/album/cinema/common/util/TaskHolder;

    invoke-virtual {p0, p1}, Lcom/sonymobile/album/cinema/common/util/TaskHolder;->add(Ljava/lang/Runnable;)V

    :goto_0
    return-void
.end method

.method private setListener(Lcom/sonymobile/album/cinema/common/dialog/OnDialogResultListener;)V
    .locals 2

    .line 239
    iput-object p1, p0, Lcom/sonymobile/album/cinema/common/dialog/DialogManager$DialogManagerFragment;->mListener:Lcom/sonymobile/album/cinema/common/dialog/OnDialogResultListener;

    .line 241
    invoke-direct {p0}, Lcom/sonymobile/album/cinema/common/dialog/DialogManager$DialogManagerFragment;->getDialogFragments()Ljava/util/List;

    move-result-object p0

    invoke-interface {p0}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object p0

    :cond_0
    :goto_0
    invoke-interface {p0}, Ljava/util/Iterator;->hasNext()Z

    move-result v0

    if-eqz v0, :cond_1

    invoke-interface {p0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Landroidx/fragment/app/DialogFragment;

    .line 242
    instance-of v1, v0, Lcom/sonymobile/album/cinema/common/dialog/BaseDialogFragment;

    if-eqz v1, :cond_0

    .line 243
    check-cast v0, Lcom/sonymobile/album/cinema/common/dialog/BaseDialogFragment;

    invoke-virtual {v0}, Lcom/sonymobile/album/cinema/common/dialog/BaseDialogFragment;->isForResult()Z

    move-result v1

    if-eqz v1, :cond_0

    .line 244
    invoke-virtual {v0, p1}, Lcom/sonymobile/album/cinema/common/dialog/BaseDialogFragment;->setListener(Lcom/sonymobile/album/cinema/common/dialog/OnDialogResultListener;)V

    goto :goto_0

    :cond_1
    return-void
.end method

.method private showDialog(Landroidx/fragment/app/DialogFragment;Ljava/lang/String;ZZ)V
    .locals 7

    .line 130
    new-instance v6, Lcom/sonymobile/album/cinema/common/dialog/DialogManager$DialogManagerFragment$2;

    move-object v0, v6

    move-object v1, p0

    move-object v2, p1

    move-object v3, p2

    move v4, p3

    move v5, p4

    invoke-direct/range {v0 .. v5}, Lcom/sonymobile/album/cinema/common/dialog/DialogManager$DialogManagerFragment$2;-><init>(Lcom/sonymobile/album/cinema/common/dialog/DialogManager$DialogManagerFragment;Landroidx/fragment/app/DialogFragment;Ljava/lang/String;ZZ)V

    invoke-direct {p0, v6}, Lcom/sonymobile/album/cinema/common/dialog/DialogManager$DialogManagerFragment;->runOnTime(Ljava/lang/Runnable;)V

    return-void
.end method

.method private showDialogImpl(Landroidx/fragment/app/DialogFragment;Ljava/lang/String;ZZ)V
    .locals 4

    if-eqz p3, :cond_0

    .line 142
    invoke-direct {p0}, Lcom/sonymobile/album/cinema/common/dialog/DialogManager$DialogManagerFragment;->dismissTransientDialog()V

    goto :goto_0

    .line 144
    :cond_0
    invoke-direct {p0, p2}, Lcom/sonymobile/album/cinema/common/dialog/DialogManager$DialogManagerFragment;->dismissDialogImpl(Ljava/lang/String;)V

    .line 148
    :goto_0
    :try_start_0
    invoke-virtual {p0}, Lcom/sonymobile/album/cinema/common/dialog/DialogManager$DialogManagerFragment;->getChildFragmentManager()Landroidx/fragment/app/FragmentManager;

    move-result-object v0

    invoke-virtual {v0}, Landroidx/fragment/app/FragmentManager;->executePendingTransactions()Z

    .line 150
    invoke-virtual {p0}, Lcom/sonymobile/album/cinema/common/dialog/DialogManager$DialogManagerFragment;->getChildFragmentManager()Landroidx/fragment/app/FragmentManager;

    move-result-object v0

    invoke-virtual {v0}, Landroidx/fragment/app/FragmentManager;->beginTransaction()Landroidx/fragment/app/FragmentTransaction;

    move-result-object v0

    .line 155
    invoke-direct {p0}, Lcom/sonymobile/album/cinema/common/dialog/DialogManager$DialogManagerFragment;->getDialogFragments()Ljava/util/List;

    move-result-object v1

    invoke-interface {v1}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v1

    :cond_1
    :goto_1
    invoke-interface {v1}, Ljava/util/Iterator;->hasNext()Z

    move-result v2

    if-eqz v2, :cond_2

    invoke-interface {v1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Landroidx/fragment/app/DialogFragment;

    .line 156
    invoke-direct {p0, v2}, Lcom/sonymobile/album/cinema/common/dialog/DialogManager$DialogManagerFragment;->isTransient(Landroidx/fragment/app/DialogFragment;)Z

    move-result v3

    if-nez v3, :cond_1

    .line 157
    invoke-virtual {v0, v2}, Landroidx/fragment/app/FragmentTransaction;->remove(Landroidx/fragment/app/Fragment;)Landroidx/fragment/app/FragmentTransaction;

    goto :goto_1

    :cond_2
    const/4 v1, 0x0

    .line 161
    invoke-virtual {v0, v1}, Landroidx/fragment/app/FragmentTransaction;->addToBackStack(Ljava/lang/String;)Landroidx/fragment/app/FragmentTransaction;

    if-eqz p3, :cond_3

    .line 163
    instance-of p3, p1, Lcom/sonymobile/album/cinema/common/dialog/BaseDialogFragment;

    if-eqz p3, :cond_3

    .line 164
    move-object p3, p1

    check-cast p3, Lcom/sonymobile/album/cinema/common/dialog/BaseDialogFragment;

    invoke-virtual {p3}, Lcom/sonymobile/album/cinema/common/dialog/BaseDialogFragment;->markTransient()V

    :cond_3
    if-eqz p4, :cond_4

    .line 167
    instance-of p3, p1, Lcom/sonymobile/album/cinema/common/dialog/BaseDialogFragment;

    if-eqz p3, :cond_4

    .line 168
    move-object p3, p1

    check-cast p3, Lcom/sonymobile/album/cinema/common/dialog/BaseDialogFragment;

    invoke-virtual {p3}, Lcom/sonymobile/album/cinema/common/dialog/BaseDialogFragment;->markForResult()V

    .line 169
    move-object p3, p1

    check-cast p3, Lcom/sonymobile/album/cinema/common/dialog/BaseDialogFragment;

    iget-object p0, p0, Lcom/sonymobile/album/cinema/common/dialog/DialogManager$DialogManagerFragment;->mListener:Lcom/sonymobile/album/cinema/common/dialog/OnDialogResultListener;

    invoke-virtual {p3, p0}, Lcom/sonymobile/album/cinema/common/dialog/BaseDialogFragment;->setListener(Lcom/sonymobile/album/cinema/common/dialog/OnDialogResultListener;)V

    .line 172
    :cond_4
    invoke-virtual {p1, v0, p2}, Landroidx/fragment/app/DialogFragment;->show(Landroidx/fragment/app/FragmentTransaction;Ljava/lang/String;)I
    :try_end_0
    .catch Ljava/lang/IllegalStateException; {:try_start_0 .. :try_end_0} :catch_0

    :catch_0
    return-void
.end method


# virtual methods
.method public onResume()V
    .locals 0

    .line 99
    invoke-super {p0}, Landroidx/fragment/app/Fragment;->onResume()V

    .line 101
    iget-object p0, p0, Lcom/sonymobile/album/cinema/common/dialog/DialogManager$DialogManagerFragment;->mTaskHolder:Lcom/sonymobile/album/cinema/common/util/TaskHolder;

    invoke-virtual {p0}, Lcom/sonymobile/album/cinema/common/util/TaskHolder;->executeAll()V

    return-void
.end method
