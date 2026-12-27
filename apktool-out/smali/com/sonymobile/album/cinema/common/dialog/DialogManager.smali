.class public Lcom/sonymobile/album/cinema/common/dialog/DialogManager;
.super Ljava/lang/Object;
.source "DialogManager.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/sonymobile/album/cinema/common/dialog/DialogManager$DialogManagerFragment;
    }
.end annotation


# instance fields
.field private final mManager:Lcom/sonymobile/album/cinema/common/dialog/DialogManager$DialogManagerFragment;


# direct methods
.method private constructor <init>(Lcom/sonymobile/album/cinema/common/dialog/DialogManager$DialogManagerFragment;)V
    .locals 0

    .line 27
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 28
    iput-object p1, p0, Lcom/sonymobile/album/cinema/common/dialog/DialogManager;->mManager:Lcom/sonymobile/album/cinema/common/dialog/DialogManager$DialogManagerFragment;

    return-void
.end method

.method public static from(Landroidx/fragment/app/FragmentManager;)Lcom/sonymobile/album/cinema/common/dialog/DialogManager;
    .locals 3

    .line 34
    const-class v0, Lcom/sonymobile/album/cinema/common/dialog/DialogManager$DialogManagerFragment;

    .line 35
    invoke-virtual {v0}, Ljava/lang/Class;->getName()Ljava/lang/String;

    move-result-object v0

    .line 34
    invoke-virtual {p0, v0}, Landroidx/fragment/app/FragmentManager;->findFragmentByTag(Ljava/lang/String;)Landroidx/fragment/app/Fragment;

    move-result-object v0

    check-cast v0, Lcom/sonymobile/album/cinema/common/dialog/DialogManager$DialogManagerFragment;

    if-nez v0, :cond_0

    .line 37
    new-instance v0, Lcom/sonymobile/album/cinema/common/dialog/DialogManager$DialogManagerFragment;

    invoke-direct {v0}, Lcom/sonymobile/album/cinema/common/dialog/DialogManager$DialogManagerFragment;-><init>()V

    .line 38
    invoke-virtual {p0}, Landroidx/fragment/app/FragmentManager;->beginTransaction()Landroidx/fragment/app/FragmentTransaction;

    move-result-object v1

    const-class v2, Lcom/sonymobile/album/cinema/common/dialog/DialogManager$DialogManagerFragment;

    .line 39
    invoke-virtual {v2}, Ljava/lang/Class;->getName()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v1, v0, v2}, Landroidx/fragment/app/FragmentTransaction;->add(Landroidx/fragment/app/Fragment;Ljava/lang/String;)Landroidx/fragment/app/FragmentTransaction;

    move-result-object v1

    .line 40
    invoke-virtual {v1}, Landroidx/fragment/app/FragmentTransaction;->commit()I

    .line 41
    invoke-virtual {p0}, Landroidx/fragment/app/FragmentManager;->executePendingTransactions()Z

    .line 44
    :cond_0
    new-instance p0, Lcom/sonymobile/album/cinema/common/dialog/DialogManager;

    invoke-direct {p0, v0}, Lcom/sonymobile/album/cinema/common/dialog/DialogManager;-><init>(Lcom/sonymobile/album/cinema/common/dialog/DialogManager$DialogManagerFragment;)V

    return-object p0
.end method


# virtual methods
.method public dismissAllDialogs()V
    .locals 0

    .line 52
    iget-object p0, p0, Lcom/sonymobile/album/cinema/common/dialog/DialogManager;->mManager:Lcom/sonymobile/album/cinema/common/dialog/DialogManager$DialogManagerFragment;

    invoke-static {p0}, Lcom/sonymobile/album/cinema/common/dialog/DialogManager$DialogManagerFragment;->-$$Nest$mdismissAllDialogs(Lcom/sonymobile/album/cinema/common/dialog/DialogManager$DialogManagerFragment;)V

    return-void
.end method

.method public dismissDialog(Ljava/lang/String;)V
    .locals 0

    .line 48
    iget-object p0, p0, Lcom/sonymobile/album/cinema/common/dialog/DialogManager;->mManager:Lcom/sonymobile/album/cinema/common/dialog/DialogManager$DialogManagerFragment;

    invoke-static {p0, p1}, Lcom/sonymobile/album/cinema/common/dialog/DialogManager$DialogManagerFragment;->-$$Nest$mdismissDialog(Lcom/sonymobile/album/cinema/common/dialog/DialogManager$DialogManagerFragment;Ljava/lang/String;)V

    return-void
.end method

.method public dismissTransientDialog()V
    .locals 0

    .line 56
    iget-object p0, p0, Lcom/sonymobile/album/cinema/common/dialog/DialogManager;->mManager:Lcom/sonymobile/album/cinema/common/dialog/DialogManager$DialogManagerFragment;

    invoke-static {p0}, Lcom/sonymobile/album/cinema/common/dialog/DialogManager$DialogManagerFragment;->-$$Nest$mdismissTransientDialog(Lcom/sonymobile/album/cinema/common/dialog/DialogManager$DialogManagerFragment;)V

    return-void
.end method

.method public findDialog(Ljava/lang/String;)Landroidx/fragment/app/DialogFragment;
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

    .line 79
    iget-object p0, p0, Lcom/sonymobile/album/cinema/common/dialog/DialogManager;->mManager:Lcom/sonymobile/album/cinema/common/dialog/DialogManager$DialogManagerFragment;

    invoke-static {p0, p1}, Lcom/sonymobile/album/cinema/common/dialog/DialogManager$DialogManagerFragment;->-$$Nest$mfindDialog(Lcom/sonymobile/album/cinema/common/dialog/DialogManager$DialogManagerFragment;Ljava/lang/String;)Landroidx/fragment/app/DialogFragment;

    move-result-object p0

    return-object p0
.end method

.method public isShowing(Ljava/lang/String;)Z
    .locals 0

    .line 87
    iget-object p0, p0, Lcom/sonymobile/album/cinema/common/dialog/DialogManager;->mManager:Lcom/sonymobile/album/cinema/common/dialog/DialogManager$DialogManagerFragment;

    invoke-static {p0, p1}, Lcom/sonymobile/album/cinema/common/dialog/DialogManager$DialogManagerFragment;->-$$Nest$misShowing(Lcom/sonymobile/album/cinema/common/dialog/DialogManager$DialogManagerFragment;Ljava/lang/String;)Z

    move-result p0

    return p0
.end method

.method public setOnDialogResultListener(Lcom/sonymobile/album/cinema/common/dialog/OnDialogResultListener;)V
    .locals 0

    .line 83
    iget-object p0, p0, Lcom/sonymobile/album/cinema/common/dialog/DialogManager;->mManager:Lcom/sonymobile/album/cinema/common/dialog/DialogManager$DialogManagerFragment;

    invoke-static {p0, p1}, Lcom/sonymobile/album/cinema/common/dialog/DialogManager$DialogManagerFragment;->-$$Nest$msetListener(Lcom/sonymobile/album/cinema/common/dialog/DialogManager$DialogManagerFragment;Lcom/sonymobile/album/cinema/common/dialog/OnDialogResultListener;)V

    return-void
.end method

.method public showDialog(Landroidx/fragment/app/DialogFragment;Ljava/lang/String;)V
    .locals 1

    .line 64
    iget-object p0, p0, Lcom/sonymobile/album/cinema/common/dialog/DialogManager;->mManager:Lcom/sonymobile/album/cinema/common/dialog/DialogManager$DialogManagerFragment;

    const/4 v0, 0x0

    invoke-static {p0, p1, p2, v0, v0}, Lcom/sonymobile/album/cinema/common/dialog/DialogManager$DialogManagerFragment;->-$$Nest$mshowDialog(Lcom/sonymobile/album/cinema/common/dialog/DialogManager$DialogManagerFragment;Landroidx/fragment/app/DialogFragment;Ljava/lang/String;ZZ)V

    return-void
.end method

.method public showDialogForResult(Landroidx/fragment/app/DialogFragment;Ljava/lang/String;)V
    .locals 2

    .line 60
    iget-object p0, p0, Lcom/sonymobile/album/cinema/common/dialog/DialogManager;->mManager:Lcom/sonymobile/album/cinema/common/dialog/DialogManager$DialogManagerFragment;

    const/4 v0, 0x0

    const/4 v1, 0x1

    invoke-static {p0, p1, p2, v0, v1}, Lcom/sonymobile/album/cinema/common/dialog/DialogManager$DialogManagerFragment;->-$$Nest$mshowDialog(Lcom/sonymobile/album/cinema/common/dialog/DialogManager$DialogManagerFragment;Landroidx/fragment/app/DialogFragment;Ljava/lang/String;ZZ)V

    return-void
.end method

.method public showTransientDialog(Landroidx/fragment/app/DialogFragment;Ljava/lang/String;)V
    .locals 2

    .line 73
    iget-object p0, p0, Lcom/sonymobile/album/cinema/common/dialog/DialogManager;->mManager:Lcom/sonymobile/album/cinema/common/dialog/DialogManager$DialogManagerFragment;

    const/4 v0, 0x1

    const/4 v1, 0x0

    invoke-static {p0, p1, p2, v0, v1}, Lcom/sonymobile/album/cinema/common/dialog/DialogManager$DialogManagerFragment;->-$$Nest$mshowDialog(Lcom/sonymobile/album/cinema/common/dialog/DialogManager$DialogManagerFragment;Landroidx/fragment/app/DialogFragment;Ljava/lang/String;ZZ)V

    return-void
.end method

.method public showTransientDialogForResult(Landroidx/fragment/app/DialogFragment;Ljava/lang/String;)V
    .locals 1

    .line 69
    iget-object p0, p0, Lcom/sonymobile/album/cinema/common/dialog/DialogManager;->mManager:Lcom/sonymobile/album/cinema/common/dialog/DialogManager$DialogManagerFragment;

    const/4 v0, 0x1

    invoke-static {p0, p1, p2, v0, v0}, Lcom/sonymobile/album/cinema/common/dialog/DialogManager$DialogManagerFragment;->-$$Nest$mshowDialog(Lcom/sonymobile/album/cinema/common/dialog/DialogManager$DialogManagerFragment;Landroidx/fragment/app/DialogFragment;Ljava/lang/String;ZZ)V

    return-void
.end method
