.class public abstract Lcom/sonymobile/album/cinema/common/dialog/SingleChoiceDialogFragment$BuilderBase;
.super Lcom/sonymobile/album/cinema/common/dialog/AlertDialogFragment$BuilderBase;
.source "SingleChoiceDialogFragment.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/sonymobile/album/cinema/common/dialog/SingleChoiceDialogFragment;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x40c
    name = "BuilderBase"
.end annotation

.annotation system Ldalvik/annotation/Signature;
    value = {
        "<B:",
        "Lcom/sonymobile/album/cinema/common/dialog/SingleChoiceDialogFragment$BuilderBase;",
        "D:",
        "Lcom/sonymobile/album/cinema/common/dialog/SingleChoiceDialogFragment;",
        ">",
        "Lcom/sonymobile/album/cinema/common/dialog/AlertDialogFragment$BuilderBase<",
        "TB;TD;>;"
    }
.end annotation


# direct methods
.method protected constructor <init>(Landroid/content/Context;Ljava/lang/Class;)V
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Landroid/content/Context;",
            "Ljava/lang/Class<",
            "+TD;>;)V"
        }
    .end annotation

    .line 295
    invoke-direct {p0, p1, p2}, Lcom/sonymobile/album/cinema/common/dialog/AlertDialogFragment$BuilderBase;-><init>(Landroid/content/Context;Ljava/lang/Class;)V

    return-void
.end method


# virtual methods
.method public setCheckedItem(I)Lcom/sonymobile/album/cinema/common/dialog/SingleChoiceDialogFragment$BuilderBase;
    .locals 2
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(I)TB;"
        }
    .end annotation

    .line 316
    iget-object v0, p0, Lcom/sonymobile/album/cinema/common/dialog/SingleChoiceDialogFragment$BuilderBase;->mArgs:Landroid/os/Bundle;

    const-string v1, "EXTRA_CHECKED_ITEM"

    invoke-virtual {v0, v1, p1}, Landroid/os/Bundle;->putInt(Ljava/lang/String;I)V

    return-object p0
.end method

.method public setConfirmationEnabled(Z)Lcom/sonymobile/album/cinema/common/dialog/SingleChoiceDialogFragment$BuilderBase;
    .locals 2
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(Z)TB;"
        }
    .end annotation

    .line 321
    iget-object v0, p0, Lcom/sonymobile/album/cinema/common/dialog/SingleChoiceDialogFragment$BuilderBase;->mArgs:Landroid/os/Bundle;

    invoke-static {}, Lcom/sonymobile/album/cinema/common/dialog/SingleChoiceDialogFragment;->-$$Nest$sfgetEXTRA_CONFIRMATION_ENABLED()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1, p1}, Landroid/os/Bundle;->putBoolean(Ljava/lang/String;Z)V

    return-object p0
.end method

.method public setIcons([I)Lcom/sonymobile/album/cinema/common/dialog/SingleChoiceDialogFragment$BuilderBase;
    .locals 2
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "([I)TB;"
        }
    .end annotation

    .line 311
    iget-object v0, p0, Lcom/sonymobile/album/cinema/common/dialog/SingleChoiceDialogFragment$BuilderBase;->mArgs:Landroid/os/Bundle;

    invoke-static {}, Lcom/sonymobile/album/cinema/common/dialog/SingleChoiceDialogFragment;->-$$Nest$sfgetEXTRA_ICONS()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1, p1}, Landroid/os/Bundle;->putIntArray(Ljava/lang/String;[I)V

    return-object p0
.end method

.method public setIndicatorVisibility(Z)Lcom/sonymobile/album/cinema/common/dialog/SingleChoiceDialogFragment$BuilderBase;
    .locals 2
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(Z)TB;"
        }
    .end annotation

    .line 326
    iget-object v0, p0, Lcom/sonymobile/album/cinema/common/dialog/SingleChoiceDialogFragment$BuilderBase;->mArgs:Landroid/os/Bundle;

    invoke-static {}, Lcom/sonymobile/album/cinema/common/dialog/SingleChoiceDialogFragment;->-$$Nest$sfgetEXTRA_INDICATOR_VISIBILITY()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1, p1}, Landroid/os/Bundle;->putBoolean(Ljava/lang/String;Z)V

    return-object p0
.end method

.method public setLabels([I)Lcom/sonymobile/album/cinema/common/dialog/SingleChoiceDialogFragment$BuilderBase;
    .locals 2
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "([I)TB;"
        }
    .end annotation

    .line 305
    iget-object v0, p0, Lcom/sonymobile/album/cinema/common/dialog/SingleChoiceDialogFragment$BuilderBase;->mArgs:Landroid/os/Bundle;

    invoke-static {}, Lcom/sonymobile/album/cinema/common/dialog/SingleChoiceDialogFragment;->-$$Nest$sfgetEXTRA_LABELS_STR()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Landroid/os/Bundle;->remove(Ljava/lang/String;)V

    .line 306
    iget-object v0, p0, Lcom/sonymobile/album/cinema/common/dialog/SingleChoiceDialogFragment$BuilderBase;->mArgs:Landroid/os/Bundle;

    invoke-static {}, Lcom/sonymobile/album/cinema/common/dialog/SingleChoiceDialogFragment;->-$$Nest$sfgetEXTRA_LABELS_RES()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1, p1}, Landroid/os/Bundle;->putIntArray(Ljava/lang/String;[I)V

    return-object p0
.end method

.method public setLabels([Ljava/lang/String;)Lcom/sonymobile/album/cinema/common/dialog/SingleChoiceDialogFragment$BuilderBase;
    .locals 2
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "([",
            "Ljava/lang/String;",
            ")TB;"
        }
    .end annotation

    .line 299
    iget-object v0, p0, Lcom/sonymobile/album/cinema/common/dialog/SingleChoiceDialogFragment$BuilderBase;->mArgs:Landroid/os/Bundle;

    invoke-static {}, Lcom/sonymobile/album/cinema/common/dialog/SingleChoiceDialogFragment;->-$$Nest$sfgetEXTRA_LABELS_RES()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Landroid/os/Bundle;->remove(Ljava/lang/String;)V

    .line 300
    iget-object v0, p0, Lcom/sonymobile/album/cinema/common/dialog/SingleChoiceDialogFragment$BuilderBase;->mArgs:Landroid/os/Bundle;

    invoke-static {}, Lcom/sonymobile/album/cinema/common/dialog/SingleChoiceDialogFragment;->-$$Nest$sfgetEXTRA_LABELS_STR()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1, p1}, Landroid/os/Bundle;->putStringArray(Ljava/lang/String;[Ljava/lang/String;)V

    return-object p0
.end method
