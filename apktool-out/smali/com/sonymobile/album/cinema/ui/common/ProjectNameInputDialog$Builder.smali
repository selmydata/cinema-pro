.class public Lcom/sonymobile/album/cinema/ui/common/ProjectNameInputDialog$Builder;
.super Lcom/sonymobile/album/cinema/common/dialog/BaseDialogFragment$BuilderBase;
.source "ProjectNameInputDialog.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/sonymobile/album/cinema/ui/common/ProjectNameInputDialog;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x9
    name = "Builder"
.end annotation

.annotation system Ldalvik/annotation/Signature;
    value = {
        "Lcom/sonymobile/album/cinema/common/dialog/BaseDialogFragment$BuilderBase<",
        "Lcom/sonymobile/album/cinema/ui/common/ProjectNameInputDialog$Builder;",
        "Lcom/sonymobile/album/cinema/ui/common/ProjectNameInputDialog;",
        ">;"
    }
.end annotation


# direct methods
.method public constructor <init>(Landroid/content/Context;)V
    .locals 1

    .line 361
    const-class v0, Lcom/sonymobile/album/cinema/ui/common/ProjectNameInputDialog;

    invoke-direct {p0, p1, v0}, Lcom/sonymobile/album/cinema/common/dialog/BaseDialogFragment$BuilderBase;-><init>(Landroid/content/Context;Ljava/lang/Class;)V

    return-void
.end method


# virtual methods
.method public setAffirmativeAction(I)Lcom/sonymobile/album/cinema/ui/common/ProjectNameInputDialog$Builder;
    .locals 2

    .line 380
    iget-object v0, p0, Lcom/sonymobile/album/cinema/ui/common/ProjectNameInputDialog$Builder;->mArgs:Landroid/os/Bundle;

    invoke-static {}, Lcom/sonymobile/album/cinema/ui/common/ProjectNameInputDialog;->-$$Nest$sfgetEXTRA_AFFIRMATIVE_ACTION()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1, p1}, Landroid/os/Bundle;->putInt(Ljava/lang/String;I)V

    return-object p0
.end method

.method public setDefaultProjectName(Ljava/lang/String;)Lcom/sonymobile/album/cinema/ui/common/ProjectNameInputDialog$Builder;
    .locals 2

    .line 375
    iget-object v0, p0, Lcom/sonymobile/album/cinema/ui/common/ProjectNameInputDialog$Builder;->mArgs:Landroid/os/Bundle;

    invoke-static {}, Lcom/sonymobile/album/cinema/ui/common/ProjectNameInputDialog;->-$$Nest$sfgetEXTRA_DEFAULT_PROJECT_NAME()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1, p1}, Landroid/os/Bundle;->putString(Ljava/lang/String;Ljava/lang/String;)V

    return-object p0
.end method

.method public setDismissiveAction(I)Lcom/sonymobile/album/cinema/ui/common/ProjectNameInputDialog$Builder;
    .locals 2

    .line 385
    iget-object v0, p0, Lcom/sonymobile/album/cinema/ui/common/ProjectNameInputDialog$Builder;->mArgs:Landroid/os/Bundle;

    invoke-static {}, Lcom/sonymobile/album/cinema/ui/common/ProjectNameInputDialog;->-$$Nest$sfgetEXTRA_DISMISSIVE_ACTION()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1, p1}, Landroid/os/Bundle;->putInt(Ljava/lang/String;I)V

    return-object p0
.end method

.method public setMessage(I)Lcom/sonymobile/album/cinema/ui/common/ProjectNameInputDialog$Builder;
    .locals 2

    .line 370
    iget-object v0, p0, Lcom/sonymobile/album/cinema/ui/common/ProjectNameInputDialog$Builder;->mArgs:Landroid/os/Bundle;

    invoke-static {}, Lcom/sonymobile/album/cinema/ui/common/ProjectNameInputDialog;->-$$Nest$sfgetEXTRA_MESSAGE_RES()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1, p1}, Landroid/os/Bundle;->putInt(Ljava/lang/String;I)V

    return-object p0
.end method

.method public setStorageType(Lcom/sonymobile/cinemapro/common/util/storage/StorageType;)Lcom/sonymobile/album/cinema/ui/common/ProjectNameInputDialog$Builder;
    .locals 2

    .line 390
    iget-object v0, p0, Lcom/sonymobile/album/cinema/ui/common/ProjectNameInputDialog$Builder;->mArgs:Landroid/os/Bundle;

    sget-object v1, Lcom/sonymobile/album/cinema/ui/common/ProjectNameInputDialog;->EXTRA_STORAGE_TYPE:Ljava/lang/String;

    invoke-virtual {v0, v1, p1}, Landroid/os/Bundle;->putSerializable(Ljava/lang/String;Ljava/io/Serializable;)V

    return-object p0
.end method

.method public setTitle(I)Lcom/sonymobile/album/cinema/ui/common/ProjectNameInputDialog$Builder;
    .locals 2

    .line 365
    iget-object v0, p0, Lcom/sonymobile/album/cinema/ui/common/ProjectNameInputDialog$Builder;->mArgs:Landroid/os/Bundle;

    invoke-static {}, Lcom/sonymobile/album/cinema/ui/common/ProjectNameInputDialog;->-$$Nest$sfgetEXTRA_TITLE_RES()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1, p1}, Landroid/os/Bundle;->putInt(Ljava/lang/String;I)V

    return-object p0
.end method
