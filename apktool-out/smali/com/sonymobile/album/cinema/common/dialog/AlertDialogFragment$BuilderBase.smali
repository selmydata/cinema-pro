.class public abstract Lcom/sonymobile/album/cinema/common/dialog/AlertDialogFragment$BuilderBase;
.super Lcom/sonymobile/album/cinema/common/dialog/BaseDialogFragment$BuilderBase;
.source "AlertDialogFragment.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/sonymobile/album/cinema/common/dialog/AlertDialogFragment;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x40c
    name = "BuilderBase"
.end annotation

.annotation system Ldalvik/annotation/Signature;
    value = {
        "<B:",
        "Lcom/sonymobile/album/cinema/common/dialog/AlertDialogFragment$BuilderBase;",
        "D:",
        "Lcom/sonymobile/album/cinema/common/dialog/AlertDialogFragment;",
        ">",
        "Lcom/sonymobile/album/cinema/common/dialog/BaseDialogFragment$BuilderBase<",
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

    .line 229
    invoke-direct {p0, p1, p2}, Lcom/sonymobile/album/cinema/common/dialog/BaseDialogFragment$BuilderBase;-><init>(Landroid/content/Context;Ljava/lang/Class;)V

    return-void
.end method


# virtual methods
.method public setAffirmativeAction(I)Lcom/sonymobile/album/cinema/common/dialog/AlertDialogFragment$BuilderBase;
    .locals 2
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(I)TB;"
        }
    .end annotation

    .line 269
    iget-object v0, p0, Lcom/sonymobile/album/cinema/common/dialog/AlertDialogFragment$BuilderBase;->mArgs:Landroid/os/Bundle;

    invoke-static {}, Lcom/sonymobile/album/cinema/common/dialog/AlertDialogFragment;->-$$Nest$sfgetEXTRA_AFFIRMATIVE_ACTION()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1, p1}, Landroid/os/Bundle;->putInt(Ljava/lang/String;I)V

    return-object p0
.end method

.method public setAlternativeAction(I)Lcom/sonymobile/album/cinema/common/dialog/AlertDialogFragment$BuilderBase;
    .locals 2
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(I)TB;"
        }
    .end annotation

    .line 280
    iget-object v0, p0, Lcom/sonymobile/album/cinema/common/dialog/AlertDialogFragment$BuilderBase;->mArgs:Landroid/os/Bundle;

    invoke-static {}, Lcom/sonymobile/album/cinema/common/dialog/AlertDialogFragment;->-$$Nest$sfgetEXTRA_ALTERNATIVE_ACTION()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1, p1}, Landroid/os/Bundle;->putInt(Ljava/lang/String;I)V

    .line 281
    iget-object p1, p0, Lcom/sonymobile/album/cinema/common/dialog/AlertDialogFragment$BuilderBase;->mArgs:Landroid/os/Bundle;

    invoke-static {}, Lcom/sonymobile/album/cinema/common/dialog/AlertDialogFragment;->-$$Nest$sfgetEXTRA_DISMISSIVE_ACTION()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p1, v0}, Landroid/os/Bundle;->remove(Ljava/lang/String;)V

    return-object p0
.end method

.method public setDismissible(Z)Lcom/sonymobile/album/cinema/common/dialog/AlertDialogFragment$BuilderBase;
    .locals 2
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(Z)TB;"
        }
    .end annotation

    .line 286
    iget-object v0, p0, Lcom/sonymobile/album/cinema/common/dialog/AlertDialogFragment$BuilderBase;->mArgs:Landroid/os/Bundle;

    invoke-static {}, Lcom/sonymobile/album/cinema/common/dialog/AlertDialogFragment;->-$$Nest$sfgetEXTRA_DISMISSIBLE()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1, p1}, Landroid/os/Bundle;->putBoolean(Ljava/lang/String;Z)V

    return-object p0
.end method

.method public setDismissiveAction(I)Lcom/sonymobile/album/cinema/common/dialog/AlertDialogFragment$BuilderBase;
    .locals 2
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(I)TB;"
        }
    .end annotation

    .line 274
    iget-object v0, p0, Lcom/sonymobile/album/cinema/common/dialog/AlertDialogFragment$BuilderBase;->mArgs:Landroid/os/Bundle;

    invoke-static {}, Lcom/sonymobile/album/cinema/common/dialog/AlertDialogFragment;->-$$Nest$sfgetEXTRA_DISMISSIVE_ACTION()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1, p1}, Landroid/os/Bundle;->putInt(Ljava/lang/String;I)V

    .line 275
    iget-object p1, p0, Lcom/sonymobile/album/cinema/common/dialog/AlertDialogFragment$BuilderBase;->mArgs:Landroid/os/Bundle;

    invoke-static {}, Lcom/sonymobile/album/cinema/common/dialog/AlertDialogFragment;->-$$Nest$sfgetEXTRA_ALTERNATIVE_ACTION()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p1, v0}, Landroid/os/Bundle;->remove(Ljava/lang/String;)V

    return-object p0
.end method

.method public varargs setMessage(I[Ljava/lang/String;)Lcom/sonymobile/album/cinema/common/dialog/AlertDialogFragment$BuilderBase;
    .locals 2
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(I[",
            "Ljava/lang/String;",
            ")TB;"
        }
    .end annotation

    .line 245
    iget-object v0, p0, Lcom/sonymobile/album/cinema/common/dialog/AlertDialogFragment$BuilderBase;->mArgs:Landroid/os/Bundle;

    invoke-static {}, Lcom/sonymobile/album/cinema/common/dialog/AlertDialogFragment;->-$$Nest$sfgetEXTRA_MESSAGE_RES()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1, p1}, Landroid/os/Bundle;->putInt(Ljava/lang/String;I)V

    .line 246
    iget-object p1, p0, Lcom/sonymobile/album/cinema/common/dialog/AlertDialogFragment$BuilderBase;->mArgs:Landroid/os/Bundle;

    invoke-static {}, Lcom/sonymobile/album/cinema/common/dialog/AlertDialogFragment;->-$$Nest$sfgetEXTRA_MESSAGE_FORMAT_ARGS()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p1, v0, p2}, Landroid/os/Bundle;->putStringArray(Ljava/lang/String;[Ljava/lang/String;)V

    .line 247
    iget-object p1, p0, Lcom/sonymobile/album/cinema/common/dialog/AlertDialogFragment$BuilderBase;->mArgs:Landroid/os/Bundle;

    invoke-static {}, Lcom/sonymobile/album/cinema/common/dialog/AlertDialogFragment;->-$$Nest$sfgetEXTRA_MESSAGE_STR()Ljava/lang/String;

    move-result-object p2

    invoke-virtual {p1, p2}, Landroid/os/Bundle;->remove(Ljava/lang/String;)V

    .line 248
    iget-object p1, p0, Lcom/sonymobile/album/cinema/common/dialog/AlertDialogFragment$BuilderBase;->mArgs:Landroid/os/Bundle;

    invoke-static {}, Lcom/sonymobile/album/cinema/common/dialog/AlertDialogFragment;->-$$Nest$sfgetEXTRA_MESSAGE_CHR()Ljava/lang/String;

    move-result-object p2

    invoke-virtual {p1, p2}, Landroid/os/Bundle;->remove(Ljava/lang/String;)V

    return-object p0
.end method

.method public setMessage(Ljava/lang/CharSequence;)Lcom/sonymobile/album/cinema/common/dialog/AlertDialogFragment$BuilderBase;
    .locals 2
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/lang/CharSequence;",
            ")TB;"
        }
    .end annotation

    .line 261
    iget-object v0, p0, Lcom/sonymobile/album/cinema/common/dialog/AlertDialogFragment$BuilderBase;->mArgs:Landroid/os/Bundle;

    invoke-static {}, Lcom/sonymobile/album/cinema/common/dialog/AlertDialogFragment;->-$$Nest$sfgetEXTRA_MESSAGE_CHR()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1, p1}, Landroid/os/Bundle;->putCharSequence(Ljava/lang/String;Ljava/lang/CharSequence;)V

    .line 262
    iget-object p1, p0, Lcom/sonymobile/album/cinema/common/dialog/AlertDialogFragment$BuilderBase;->mArgs:Landroid/os/Bundle;

    invoke-static {}, Lcom/sonymobile/album/cinema/common/dialog/AlertDialogFragment;->-$$Nest$sfgetEXTRA_MESSAGE_STR()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p1, v0}, Landroid/os/Bundle;->remove(Ljava/lang/String;)V

    .line 263
    iget-object p1, p0, Lcom/sonymobile/album/cinema/common/dialog/AlertDialogFragment$BuilderBase;->mArgs:Landroid/os/Bundle;

    invoke-static {}, Lcom/sonymobile/album/cinema/common/dialog/AlertDialogFragment;->-$$Nest$sfgetEXTRA_MESSAGE_RES()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p1, v0}, Landroid/os/Bundle;->remove(Ljava/lang/String;)V

    .line 264
    iget-object p1, p0, Lcom/sonymobile/album/cinema/common/dialog/AlertDialogFragment$BuilderBase;->mArgs:Landroid/os/Bundle;

    invoke-static {}, Lcom/sonymobile/album/cinema/common/dialog/AlertDialogFragment;->-$$Nest$sfgetEXTRA_MESSAGE_FORMAT_ARGS()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p1, v0}, Landroid/os/Bundle;->remove(Ljava/lang/String;)V

    return-object p0
.end method

.method public setMessage(Ljava/lang/String;)Lcom/sonymobile/album/cinema/common/dialog/AlertDialogFragment$BuilderBase;
    .locals 2
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/lang/String;",
            ")TB;"
        }
    .end annotation

    .line 253
    iget-object v0, p0, Lcom/sonymobile/album/cinema/common/dialog/AlertDialogFragment$BuilderBase;->mArgs:Landroid/os/Bundle;

    invoke-static {}, Lcom/sonymobile/album/cinema/common/dialog/AlertDialogFragment;->-$$Nest$sfgetEXTRA_MESSAGE_STR()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1, p1}, Landroid/os/Bundle;->putString(Ljava/lang/String;Ljava/lang/String;)V

    .line 254
    iget-object p1, p0, Lcom/sonymobile/album/cinema/common/dialog/AlertDialogFragment$BuilderBase;->mArgs:Landroid/os/Bundle;

    invoke-static {}, Lcom/sonymobile/album/cinema/common/dialog/AlertDialogFragment;->-$$Nest$sfgetEXTRA_MESSAGE_CHR()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p1, v0}, Landroid/os/Bundle;->remove(Ljava/lang/String;)V

    .line 255
    iget-object p1, p0, Lcom/sonymobile/album/cinema/common/dialog/AlertDialogFragment$BuilderBase;->mArgs:Landroid/os/Bundle;

    invoke-static {}, Lcom/sonymobile/album/cinema/common/dialog/AlertDialogFragment;->-$$Nest$sfgetEXTRA_MESSAGE_RES()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p1, v0}, Landroid/os/Bundle;->remove(Ljava/lang/String;)V

    .line 256
    iget-object p1, p0, Lcom/sonymobile/album/cinema/common/dialog/AlertDialogFragment$BuilderBase;->mArgs:Landroid/os/Bundle;

    invoke-static {}, Lcom/sonymobile/album/cinema/common/dialog/AlertDialogFragment;->-$$Nest$sfgetEXTRA_MESSAGE_FORMAT_ARGS()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p1, v0}, Landroid/os/Bundle;->remove(Ljava/lang/String;)V

    return-object p0
.end method

.method public setOptionalAction(I)Lcom/sonymobile/album/cinema/common/dialog/AlertDialogFragment$BuilderBase;
    .locals 2
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(I)TB;"
        }
    .end annotation

    .line 291
    iget-object v0, p0, Lcom/sonymobile/album/cinema/common/dialog/AlertDialogFragment$BuilderBase;->mArgs:Landroid/os/Bundle;

    sget-object v1, Lcom/sonymobile/album/cinema/common/dialog/AlertDialogFragment;->EXTRA_OPTIONAL_ACTION:Ljava/lang/String;

    invoke-virtual {v0, v1, p1}, Landroid/os/Bundle;->putInt(Ljava/lang/String;I)V

    return-object p0
.end method

.method public setTitle(I)Lcom/sonymobile/album/cinema/common/dialog/AlertDialogFragment$BuilderBase;
    .locals 2
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(I)TB;"
        }
    .end annotation

    .line 233
    iget-object v0, p0, Lcom/sonymobile/album/cinema/common/dialog/AlertDialogFragment$BuilderBase;->mArgs:Landroid/os/Bundle;

    invoke-static {}, Lcom/sonymobile/album/cinema/common/dialog/AlertDialogFragment;->-$$Nest$sfgetEXTRA_TITLE_RES()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1, p1}, Landroid/os/Bundle;->putInt(Ljava/lang/String;I)V

    .line 234
    iget-object p1, p0, Lcom/sonymobile/album/cinema/common/dialog/AlertDialogFragment$BuilderBase;->mArgs:Landroid/os/Bundle;

    invoke-static {}, Lcom/sonymobile/album/cinema/common/dialog/AlertDialogFragment;->-$$Nest$sfgetEXTRA_TITLE_STR()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p1, v0}, Landroid/os/Bundle;->remove(Ljava/lang/String;)V

    return-object p0
.end method

.method public setTitle(Ljava/lang/String;)Lcom/sonymobile/album/cinema/common/dialog/AlertDialogFragment$BuilderBase;
    .locals 2
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/lang/String;",
            ")TB;"
        }
    .end annotation

    .line 239
    iget-object v0, p0, Lcom/sonymobile/album/cinema/common/dialog/AlertDialogFragment$BuilderBase;->mArgs:Landroid/os/Bundle;

    invoke-static {}, Lcom/sonymobile/album/cinema/common/dialog/AlertDialogFragment;->-$$Nest$sfgetEXTRA_TITLE_STR()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1, p1}, Landroid/os/Bundle;->putString(Ljava/lang/String;Ljava/lang/String;)V

    .line 240
    iget-object p1, p0, Lcom/sonymobile/album/cinema/common/dialog/AlertDialogFragment$BuilderBase;->mArgs:Landroid/os/Bundle;

    invoke-static {}, Lcom/sonymobile/album/cinema/common/dialog/AlertDialogFragment;->-$$Nest$sfgetEXTRA_TITLE_RES()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p1, v0}, Landroid/os/Bundle;->remove(Ljava/lang/String;)V

    return-object p0
.end method
