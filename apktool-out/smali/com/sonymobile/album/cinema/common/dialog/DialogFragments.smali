.class public Lcom/sonymobile/album/cinema/common/dialog/DialogFragments;
.super Ljava/lang/Object;
.source "DialogFragments.java"


# direct methods
.method private constructor <init>()V
    .locals 0

    .line 16
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method public static alert(Landroid/content/Context;)Lcom/sonymobile/album/cinema/common/dialog/AlertDialogFragment$Builder;
    .locals 1

    .line 20
    new-instance v0, Lcom/sonymobile/album/cinema/common/dialog/AlertDialogFragment$Builder;

    invoke-direct {v0, p0}, Lcom/sonymobile/album/cinema/common/dialog/AlertDialogFragment$Builder;-><init>(Landroid/content/Context;)V

    return-object v0
.end method

.method public static singleChoice(Landroid/content/Context;)Lcom/sonymobile/album/cinema/common/dialog/SingleChoiceDialogFragment$Builder;
    .locals 1

    .line 24
    new-instance v0, Lcom/sonymobile/album/cinema/common/dialog/SingleChoiceDialogFragment$Builder;

    invoke-direct {v0, p0}, Lcom/sonymobile/album/cinema/common/dialog/SingleChoiceDialogFragment$Builder;-><init>(Landroid/content/Context;)V

    return-object v0
.end method
