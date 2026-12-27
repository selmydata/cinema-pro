.class public abstract Lcom/sonymobile/album/cinema/common/dialog/BaseDialogFragment;
.super Landroidx/fragment/app/DialogFragment;
.source "BaseDialogFragment.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/sonymobile/album/cinema/common/dialog/BaseDialogFragment$BuilderBase;
    }
.end annotation


# static fields
.field protected static final EXTRA:Ljava/lang/String;

.field private static final EXTRA_IS_FOR_RESULT:Ljava/lang/String;

.field private static final EXTRA_IS_TRANSIENT:Ljava/lang/String;

.field private static final KEY_DATA:Ljava/lang/String; = "data"

.field private static final KEY_RESULT_CODE:Ljava/lang/String; = "result_code"

.field private static final sNullListener:Lcom/sonymobile/album/cinema/common/dialog/OnDialogResultListener;


# instance fields
.field private mData:Landroid/content/Intent;

.field private mListener:Lcom/sonymobile/album/cinema/common/dialog/OnDialogResultListener;

.field private mResultCode:I


# direct methods
.method static constructor <clinit>()V
    .locals 3

    .line 21
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-class v1, Lcom/sonymobile/album/cinema/common/dialog/BaseDialogFragment;

    .line 22
    invoke-virtual {v1}, Ljava/lang/Class;->getPackage()Ljava/lang/Package;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/Package;->getName()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, ".extra."

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    sput-object v0, Lcom/sonymobile/album/cinema/common/dialog/BaseDialogFragment;->EXTRA:Ljava/lang/String;

    .line 24
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    const-string v2, "IS_FOR_RESULT"

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    sput-object v1, Lcom/sonymobile/album/cinema/common/dialog/BaseDialogFragment;->EXTRA_IS_FOR_RESULT:Ljava/lang/String;

    .line 26
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, "IS_TRANSIENT"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    sput-object v0, Lcom/sonymobile/album/cinema/common/dialog/BaseDialogFragment;->EXTRA_IS_TRANSIENT:Ljava/lang/String;

    .line 36
    new-instance v0, Lcom/sonymobile/album/cinema/common/dialog/BaseDialogFragment$1;

    invoke-direct {v0}, Lcom/sonymobile/album/cinema/common/dialog/BaseDialogFragment$1;-><init>()V

    sput-object v0, Lcom/sonymobile/album/cinema/common/dialog/BaseDialogFragment;->sNullListener:Lcom/sonymobile/album/cinema/common/dialog/OnDialogResultListener;

    return-void
.end method

.method public constructor <init>()V
    .locals 1

    .line 19
    invoke-direct {p0}, Landroidx/fragment/app/DialogFragment;-><init>()V

    .line 44
    sget-object v0, Lcom/sonymobile/album/cinema/common/dialog/BaseDialogFragment;->sNullListener:Lcom/sonymobile/album/cinema/common/dialog/OnDialogResultListener;

    iput-object v0, p0, Lcom/sonymobile/album/cinema/common/dialog/BaseDialogFragment;->mListener:Lcom/sonymobile/album/cinema/common/dialog/OnDialogResultListener;

    return-void
.end method


# virtual methods
.method protected finish()V
    .locals 3

    .line 82
    invoke-virtual {p0}, Lcom/sonymobile/album/cinema/common/dialog/BaseDialogFragment;->dismiss()V

    .line 84
    iget-object v0, p0, Lcom/sonymobile/album/cinema/common/dialog/BaseDialogFragment;->mListener:Lcom/sonymobile/album/cinema/common/dialog/OnDialogResultListener;

    invoke-virtual {p0}, Lcom/sonymobile/album/cinema/common/dialog/BaseDialogFragment;->getTag()Ljava/lang/String;

    move-result-object v1

    iget v2, p0, Lcom/sonymobile/album/cinema/common/dialog/BaseDialogFragment;->mResultCode:I

    iget-object p0, p0, Lcom/sonymobile/album/cinema/common/dialog/BaseDialogFragment;->mData:Landroid/content/Intent;

    invoke-interface {v0, v1, v2, p0}, Lcom/sonymobile/album/cinema/common/dialog/OnDialogResultListener;->onDialogResult(Ljava/lang/String;ILandroid/content/Intent;)V

    return-void
.end method

.method isForResult()Z
    .locals 1

    .line 94
    invoke-virtual {p0}, Lcom/sonymobile/album/cinema/common/dialog/BaseDialogFragment;->getArguments()Landroid/os/Bundle;

    move-result-object p0

    sget-object v0, Lcom/sonymobile/album/cinema/common/dialog/BaseDialogFragment;->EXTRA_IS_FOR_RESULT:Ljava/lang/String;

    invoke-static {p0, v0}, Lcom/sonymobile/album/cinema/common/os/Bundles;->getBoolean(Landroid/os/Bundle;Ljava/lang/String;)Z

    move-result p0

    return p0
.end method

.method isTransient()Z
    .locals 1

    .line 104
    invoke-virtual {p0}, Lcom/sonymobile/album/cinema/common/dialog/BaseDialogFragment;->getArguments()Landroid/os/Bundle;

    move-result-object p0

    sget-object v0, Lcom/sonymobile/album/cinema/common/dialog/BaseDialogFragment;->EXTRA_IS_TRANSIENT:Ljava/lang/String;

    invoke-static {p0, v0}, Lcom/sonymobile/album/cinema/common/os/Bundles;->getBoolean(Landroid/os/Bundle;Ljava/lang/String;)Z

    move-result p0

    return p0
.end method

.method markForResult()V
    .locals 3

    .line 88
    new-instance v0, Landroid/os/Bundle;

    invoke-direct {v0}, Landroid/os/Bundle;-><init>()V

    .line 89
    sget-object v1, Lcom/sonymobile/album/cinema/common/dialog/BaseDialogFragment;->EXTRA_IS_FOR_RESULT:Ljava/lang/String;

    const/4 v2, 0x1

    invoke-virtual {v0, v1, v2}, Landroid/os/Bundle;->putBoolean(Ljava/lang/String;Z)V

    .line 90
    invoke-virtual {p0, v0}, Lcom/sonymobile/album/cinema/common/dialog/BaseDialogFragment;->setArguments(Landroid/os/Bundle;)V

    return-void
.end method

.method markTransient()V
    .locals 3

    .line 98
    new-instance v0, Landroid/os/Bundle;

    invoke-direct {v0}, Landroid/os/Bundle;-><init>()V

    .line 99
    sget-object v1, Lcom/sonymobile/album/cinema/common/dialog/BaseDialogFragment;->EXTRA_IS_TRANSIENT:Ljava/lang/String;

    const/4 v2, 0x1

    invoke-virtual {v0, v1, v2}, Landroid/os/Bundle;->putBoolean(Ljava/lang/String;Z)V

    .line 100
    invoke-virtual {p0, v0}, Lcom/sonymobile/album/cinema/common/dialog/BaseDialogFragment;->setArguments(Landroid/os/Bundle;)V

    return-void
.end method

.method public onCreate(Landroid/os/Bundle;)V
    .locals 3

    .line 61
    invoke-super {p0, p1}, Landroidx/fragment/app/DialogFragment;->onCreate(Landroid/os/Bundle;)V

    .line 63
    const-string v0, "result_code"

    const/4 v1, 0x0

    invoke-static {p1, v0, v1}, Lcom/sonymobile/album/cinema/common/os/Bundles;->getInt(Landroid/os/Bundle;Ljava/lang/String;I)I

    move-result v0

    iput v0, p0, Lcom/sonymobile/album/cinema/common/dialog/BaseDialogFragment;->mResultCode:I

    .line 65
    const-class v0, Landroid/content/Intent;

    new-instance v1, Landroid/content/Intent;

    invoke-direct {v1}, Landroid/content/Intent;-><init>()V

    const-string v2, "data"

    invoke-static {p1, v2, v0, v1}, Lcom/sonymobile/album/cinema/common/os/Bundles;->getParcelable(Landroid/os/Bundle;Ljava/lang/String;Ljava/lang/Class;Landroid/os/Parcelable;)Landroid/os/Parcelable;

    move-result-object p1

    check-cast p1, Landroid/content/Intent;

    iput-object p1, p0, Lcom/sonymobile/album/cinema/common/dialog/BaseDialogFragment;->mData:Landroid/content/Intent;

    return-void
.end method

.method public onSaveInstanceState(Landroid/os/Bundle;)V
    .locals 2

    .line 70
    invoke-super {p0, p1}, Landroidx/fragment/app/DialogFragment;->onSaveInstanceState(Landroid/os/Bundle;)V

    .line 72
    const-string v0, "result_code"

    iget v1, p0, Lcom/sonymobile/album/cinema/common/dialog/BaseDialogFragment;->mResultCode:I

    invoke-virtual {p1, v0, v1}, Landroid/os/Bundle;->putInt(Ljava/lang/String;I)V

    .line 73
    const-string v0, "data"

    iget-object p0, p0, Lcom/sonymobile/album/cinema/common/dialog/BaseDialogFragment;->mData:Landroid/content/Intent;

    invoke-virtual {p1, v0, p0}, Landroid/os/Bundle;->putParcelable(Ljava/lang/String;Landroid/os/Parcelable;)V

    return-void
.end method

.method public setArguments(Landroid/os/Bundle;)V
    .locals 1

    .line 52
    invoke-virtual {p0}, Lcom/sonymobile/album/cinema/common/dialog/BaseDialogFragment;->getArguments()Landroid/os/Bundle;

    move-result-object v0

    if-nez v0, :cond_0

    .line 53
    invoke-super {p0, p1}, Landroidx/fragment/app/DialogFragment;->setArguments(Landroid/os/Bundle;)V

    goto :goto_0

    .line 55
    :cond_0
    invoke-virtual {p0}, Lcom/sonymobile/album/cinema/common/dialog/BaseDialogFragment;->getArguments()Landroid/os/Bundle;

    move-result-object p0

    invoke-virtual {p0, p1}, Landroid/os/Bundle;->putAll(Landroid/os/Bundle;)V

    :goto_0
    return-void
.end method

.method setListener(Lcom/sonymobile/album/cinema/common/dialog/OnDialogResultListener;)V
    .locals 0

    if-eqz p1, :cond_0

    goto :goto_0

    .line 109
    :cond_0
    sget-object p1, Lcom/sonymobile/album/cinema/common/dialog/BaseDialogFragment;->sNullListener:Lcom/sonymobile/album/cinema/common/dialog/OnDialogResultListener;

    :goto_0
    iput-object p1, p0, Lcom/sonymobile/album/cinema/common/dialog/BaseDialogFragment;->mListener:Lcom/sonymobile/album/cinema/common/dialog/OnDialogResultListener;

    return-void
.end method

.method protected setResult(ILandroid/content/Intent;)V
    .locals 0

    .line 77
    iput p1, p0, Lcom/sonymobile/album/cinema/common/dialog/BaseDialogFragment;->mResultCode:I

    if-eqz p2, :cond_0

    goto :goto_0

    .line 78
    :cond_0
    new-instance p2, Landroid/content/Intent;

    invoke-direct {p2}, Landroid/content/Intent;-><init>()V

    :goto_0
    iput-object p2, p0, Lcom/sonymobile/album/cinema/common/dialog/BaseDialogFragment;->mData:Landroid/content/Intent;

    return-void
.end method
