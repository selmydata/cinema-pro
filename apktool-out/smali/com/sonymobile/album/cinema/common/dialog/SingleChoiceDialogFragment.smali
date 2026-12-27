.class public Lcom/sonymobile/album/cinema/common/dialog/SingleChoiceDialogFragment;
.super Lcom/sonymobile/album/cinema/common/dialog/AlertDialogFragment;
.source "SingleChoiceDialogFragment.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/sonymobile/album/cinema/common/dialog/SingleChoiceDialogFragment$SingleChoiceListAdapter;,
        Lcom/sonymobile/album/cinema/common/dialog/SingleChoiceDialogFragment$BuilderBase;,
        Lcom/sonymobile/album/cinema/common/dialog/SingleChoiceDialogFragment$Builder;
    }
.end annotation


# static fields
.field public static final EXTRA_CHECKED_ITEM:Ljava/lang/String; = "EXTRA_CHECKED_ITEM"

.field private static final EXTRA_CONFIRMATION_ENABLED:Ljava/lang/String;

.field private static final EXTRA_ICONS:Ljava/lang/String;

.field private static final EXTRA_INDICATOR_VISIBILITY:Ljava/lang/String;

.field private static final EXTRA_LABELS_RES:Ljava/lang/String;

.field private static final EXTRA_LABELS_STR:Ljava/lang/String;


# instance fields
.field private mCheckedItem:I

.field private mConfirmationEnabled:Z

.field private mIcons:[I

.field private mIndicatorVisibility:Z

.field private mLabels:[Ljava/lang/String;


# direct methods
.method static bridge synthetic -$$Nest$sfgetEXTRA_CONFIRMATION_ENABLED()Ljava/lang/String;
    .locals 1

    sget-object v0, Lcom/sonymobile/album/cinema/common/dialog/SingleChoiceDialogFragment;->EXTRA_CONFIRMATION_ENABLED:Ljava/lang/String;

    return-object v0
.end method

.method static bridge synthetic -$$Nest$sfgetEXTRA_ICONS()Ljava/lang/String;
    .locals 1

    sget-object v0, Lcom/sonymobile/album/cinema/common/dialog/SingleChoiceDialogFragment;->EXTRA_ICONS:Ljava/lang/String;

    return-object v0
.end method

.method static bridge synthetic -$$Nest$sfgetEXTRA_INDICATOR_VISIBILITY()Ljava/lang/String;
    .locals 1

    sget-object v0, Lcom/sonymobile/album/cinema/common/dialog/SingleChoiceDialogFragment;->EXTRA_INDICATOR_VISIBILITY:Ljava/lang/String;

    return-object v0
.end method

.method static bridge synthetic -$$Nest$sfgetEXTRA_LABELS_RES()Ljava/lang/String;
    .locals 1

    sget-object v0, Lcom/sonymobile/album/cinema/common/dialog/SingleChoiceDialogFragment;->EXTRA_LABELS_RES:Ljava/lang/String;

    return-object v0
.end method

.method static bridge synthetic -$$Nest$sfgetEXTRA_LABELS_STR()Ljava/lang/String;
    .locals 1

    sget-object v0, Lcom/sonymobile/album/cinema/common/dialog/SingleChoiceDialogFragment;->EXTRA_LABELS_STR:Ljava/lang/String;

    return-object v0
.end method

.method static constructor <clinit>()V
    .locals 2

    .line 39
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    sget-object v1, Lcom/sonymobile/album/cinema/common/dialog/SingleChoiceDialogFragment;->EXTRA:Ljava/lang/String;

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, "LABELS_STR"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    sput-object v0, Lcom/sonymobile/album/cinema/common/dialog/SingleChoiceDialogFragment;->EXTRA_LABELS_STR:Ljava/lang/String;

    .line 41
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    sget-object v1, Lcom/sonymobile/album/cinema/common/dialog/SingleChoiceDialogFragment;->EXTRA:Ljava/lang/String;

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, "LABELS_RES"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    sput-object v0, Lcom/sonymobile/album/cinema/common/dialog/SingleChoiceDialogFragment;->EXTRA_LABELS_RES:Ljava/lang/String;

    .line 43
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    sget-object v1, Lcom/sonymobile/album/cinema/common/dialog/SingleChoiceDialogFragment;->EXTRA:Ljava/lang/String;

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, "ICONS"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    sput-object v0, Lcom/sonymobile/album/cinema/common/dialog/SingleChoiceDialogFragment;->EXTRA_ICONS:Ljava/lang/String;

    .line 45
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    sget-object v1, Lcom/sonymobile/album/cinema/common/dialog/SingleChoiceDialogFragment;->EXTRA:Ljava/lang/String;

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, "CONFIRMATION_ENABLED"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    sput-object v0, Lcom/sonymobile/album/cinema/common/dialog/SingleChoiceDialogFragment;->EXTRA_CONFIRMATION_ENABLED:Ljava/lang/String;

    .line 47
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    sget-object v1, Lcom/sonymobile/album/cinema/common/dialog/SingleChoiceDialogFragment;->EXTRA:Ljava/lang/String;

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, "INDICATOR_VISIBILITY"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    sput-object v0, Lcom/sonymobile/album/cinema/common/dialog/SingleChoiceDialogFragment;->EXTRA_INDICATOR_VISIBILITY:Ljava/lang/String;

    return-void
.end method

.method public constructor <init>()V
    .locals 0

    .line 35
    invoke-direct {p0}, Lcom/sonymobile/album/cinema/common/dialog/AlertDialogFragment;-><init>()V

    return-void
.end method

.method private static getLabels(Landroid/content/Context;Landroid/os/Bundle;[Ljava/lang/String;)[Ljava/lang/String;
    .locals 2

    if-nez p1, :cond_0

    return-object p2

    .line 181
    :cond_0
    sget-object v0, Lcom/sonymobile/album/cinema/common/dialog/SingleChoiceDialogFragment;->EXTRA_LABELS_STR:Ljava/lang/String;

    invoke-virtual {p1, v0}, Landroid/os/Bundle;->getStringArray(Ljava/lang/String;)[Ljava/lang/String;

    move-result-object v0

    if-eqz v0, :cond_1

    return-object v0

    .line 186
    :cond_1
    sget-object v0, Lcom/sonymobile/album/cinema/common/dialog/SingleChoiceDialogFragment;->EXTRA_LABELS_RES:Ljava/lang/String;

    invoke-virtual {p1, v0}, Landroid/os/Bundle;->getIntArray(Ljava/lang/String;)[I

    move-result-object p1

    if-eqz p1, :cond_2

    .line 188
    array-length p2, p1

    new-array p2, p2, [Ljava/lang/String;

    const/4 v0, 0x0

    .line 189
    :goto_0
    array-length v1, p1

    if-ge v0, v1, :cond_2

    .line 190
    aget v1, p1, v0

    invoke-virtual {p0, v1}, Landroid/content/Context;->getString(I)Ljava/lang/String;

    move-result-object v1

    aput-object v1, p2, v0

    add-int/lit8 v0, v0, 0x1

    goto :goto_0

    :cond_2
    return-object p2
.end method


# virtual methods
.method public onCancel(Landroid/content/DialogInterface;)V
    .locals 1

    .line 171
    new-instance p1, Landroid/content/Intent;

    invoke-direct {p1}, Landroid/content/Intent;-><init>()V

    const/4 v0, 0x0

    invoke-virtual {p0, v0, p1}, Lcom/sonymobile/album/cinema/common/dialog/SingleChoiceDialogFragment;->setResult(ILandroid/content/Intent;)V

    .line 172
    invoke-virtual {p0}, Lcom/sonymobile/album/cinema/common/dialog/SingleChoiceDialogFragment;->finish()V

    return-void
.end method

.method public onClick(Landroid/content/DialogInterface;I)V
    .locals 2

    const/4 p1, -0x2

    .line 130
    const-string v0, "EXTRA_CHECKED_ITEM"

    if-eq p2, p1, :cond_1

    const/4 p1, -0x1

    if-eq p2, p1, :cond_0

    .line 154
    iput p2, p0, Lcom/sonymobile/album/cinema/common/dialog/SingleChoiceDialogFragment;->mCheckedItem:I

    .line 156
    new-instance p2, Landroid/content/Intent;

    invoke-direct {p2}, Landroid/content/Intent;-><init>()V

    .line 157
    iget v1, p0, Lcom/sonymobile/album/cinema/common/dialog/SingleChoiceDialogFragment;->mCheckedItem:I

    invoke-virtual {p2, v0, v1}, Landroid/content/Intent;->putExtra(Ljava/lang/String;I)Landroid/content/Intent;

    .line 159
    iget-boolean v0, p0, Lcom/sonymobile/album/cinema/common/dialog/SingleChoiceDialogFragment;->mConfirmationEnabled:Z

    if-nez v0, :cond_3

    .line 160
    invoke-virtual {p0, p1, p2}, Lcom/sonymobile/album/cinema/common/dialog/SingleChoiceDialogFragment;->setResult(ILandroid/content/Intent;)V

    .line 161
    invoke-virtual {p0}, Lcom/sonymobile/album/cinema/common/dialog/SingleChoiceDialogFragment;->finish()V

    goto :goto_1

    .line 145
    :cond_0
    new-instance p2, Landroid/content/Intent;

    invoke-direct {p2}, Landroid/content/Intent;-><init>()V

    .line 146
    iget v1, p0, Lcom/sonymobile/album/cinema/common/dialog/SingleChoiceDialogFragment;->mCheckedItem:I

    invoke-virtual {p2, v0, v1}, Landroid/content/Intent;->putExtra(Ljava/lang/String;I)Landroid/content/Intent;

    .line 147
    invoke-virtual {p0, p1, p2}, Lcom/sonymobile/album/cinema/common/dialog/SingleChoiceDialogFragment;->setResult(ILandroid/content/Intent;)V

    .line 148
    invoke-virtual {p0}, Lcom/sonymobile/album/cinema/common/dialog/SingleChoiceDialogFragment;->finish()V

    goto :goto_1

    .line 133
    :cond_1
    iget p2, p0, Lcom/sonymobile/album/cinema/common/dialog/SingleChoiceDialogFragment;->mAlternativeAction:I

    if-eqz p2, :cond_2

    .line 134
    new-instance p2, Landroid/content/Intent;

    invoke-direct {p2}, Landroid/content/Intent;-><init>()V

    .line 135
    iget v1, p0, Lcom/sonymobile/album/cinema/common/dialog/SingleChoiceDialogFragment;->mCheckedItem:I

    invoke-virtual {p2, v0, v1}, Landroid/content/Intent;->putExtra(Ljava/lang/String;I)Landroid/content/Intent;

    .line 136
    invoke-virtual {p0, p1, p2}, Lcom/sonymobile/album/cinema/common/dialog/SingleChoiceDialogFragment;->setResult(ILandroid/content/Intent;)V

    goto :goto_0

    .line 138
    :cond_2
    new-instance p1, Landroid/content/Intent;

    invoke-direct {p1}, Landroid/content/Intent;-><init>()V

    const/4 p2, 0x0

    invoke-virtual {p0, p2, p1}, Lcom/sonymobile/album/cinema/common/dialog/SingleChoiceDialogFragment;->setResult(ILandroid/content/Intent;)V

    .line 140
    :goto_0
    invoke-virtual {p0}, Lcom/sonymobile/album/cinema/common/dialog/SingleChoiceDialogFragment;->finish()V

    :cond_3
    :goto_1
    return-void
.end method

.method public onCreate(Landroid/os/Bundle;)V
    .locals 5

    .line 61
    invoke-super {p0, p1}, Lcom/sonymobile/album/cinema/common/dialog/AlertDialogFragment;->onCreate(Landroid/os/Bundle;)V

    .line 63
    invoke-virtual {p0}, Lcom/sonymobile/album/cinema/common/dialog/SingleChoiceDialogFragment;->getActivity()Landroidx/fragment/app/FragmentActivity;

    move-result-object v0

    .line 64
    invoke-virtual {p0}, Lcom/sonymobile/album/cinema/common/dialog/SingleChoiceDialogFragment;->getArguments()Landroid/os/Bundle;

    move-result-object v1

    const/4 v2, 0x0

    .line 66
    new-array v3, v2, [Ljava/lang/String;

    invoke-static {v0, v1, v3}, Lcom/sonymobile/album/cinema/common/dialog/SingleChoiceDialogFragment;->getLabels(Landroid/content/Context;Landroid/os/Bundle;[Ljava/lang/String;)[Ljava/lang/String;

    move-result-object v0

    iput-object v0, p0, Lcom/sonymobile/album/cinema/common/dialog/SingleChoiceDialogFragment;->mLabels:[Ljava/lang/String;

    .line 67
    sget-object v0, Lcom/sonymobile/album/cinema/common/dialog/SingleChoiceDialogFragment;->EXTRA_ICONS:Ljava/lang/String;

    invoke-static {v1, v0}, Lcom/sonymobile/album/cinema/common/os/Bundles;->getIntArray(Landroid/os/Bundle;Ljava/lang/String;)[I

    move-result-object v0

    iput-object v0, p0, Lcom/sonymobile/album/cinema/common/dialog/SingleChoiceDialogFragment;->mIcons:[I

    const/4 v0, -0x1

    .line 68
    const-string v3, "EXTRA_CHECKED_ITEM"

    invoke-static {v1, v3, v0}, Lcom/sonymobile/album/cinema/common/os/Bundles;->getInt(Landroid/os/Bundle;Ljava/lang/String;I)I

    move-result v0

    iput v0, p0, Lcom/sonymobile/album/cinema/common/dialog/SingleChoiceDialogFragment;->mCheckedItem:I

    .line 69
    sget-object v0, Lcom/sonymobile/album/cinema/common/dialog/SingleChoiceDialogFragment;->EXTRA_CONFIRMATION_ENABLED:Ljava/lang/String;

    invoke-static {v1, v0, v2}, Lcom/sonymobile/album/cinema/common/os/Bundles;->getBoolean(Landroid/os/Bundle;Ljava/lang/String;Z)Z

    move-result v0

    iput-boolean v0, p0, Lcom/sonymobile/album/cinema/common/dialog/SingleChoiceDialogFragment;->mConfirmationEnabled:Z

    .line 70
    sget-object v0, Lcom/sonymobile/album/cinema/common/dialog/SingleChoiceDialogFragment;->EXTRA_INDICATOR_VISIBILITY:Ljava/lang/String;

    const/4 v4, 0x1

    invoke-static {v1, v0, v4}, Lcom/sonymobile/album/cinema/common/os/Bundles;->getBoolean(Landroid/os/Bundle;Ljava/lang/String;Z)Z

    move-result v0

    iput-boolean v0, p0, Lcom/sonymobile/album/cinema/common/dialog/SingleChoiceDialogFragment;->mIndicatorVisibility:Z

    .line 72
    iget-boolean v1, p0, Lcom/sonymobile/album/cinema/common/dialog/SingleChoiceDialogFragment;->mConfirmationEnabled:Z

    if-eqz v1, :cond_0

    if-eqz v0, :cond_1

    :cond_0
    if-eqz v0, :cond_2

    :cond_1
    move v2, v4

    :cond_2
    iput-boolean v2, p0, Lcom/sonymobile/album/cinema/common/dialog/SingleChoiceDialogFragment;->mIndicatorVisibility:Z

    .line 75
    iget v0, p0, Lcom/sonymobile/album/cinema/common/dialog/SingleChoiceDialogFragment;->mCheckedItem:I

    invoke-static {p1, v3, v0}, Lcom/sonymobile/album/cinema/common/os/Bundles;->getInt(Landroid/os/Bundle;Ljava/lang/String;I)I

    move-result p1

    iput p1, p0, Lcom/sonymobile/album/cinema/common/dialog/SingleChoiceDialogFragment;->mCheckedItem:I

    return-void
.end method

.method public onCreateDialog(Landroid/os/Bundle;)Landroid/app/Dialog;
    .locals 4

    .line 82
    new-instance p1, Landroid/app/AlertDialog$Builder;

    invoke-virtual {p0}, Lcom/sonymobile/album/cinema/common/dialog/SingleChoiceDialogFragment;->getActivity()Landroidx/fragment/app/FragmentActivity;

    move-result-object v0

    invoke-direct {p1, v0}, Landroid/app/AlertDialog$Builder;-><init>(Landroid/content/Context;)V

    .line 84
    iget-object v0, p0, Lcom/sonymobile/album/cinema/common/dialog/SingleChoiceDialogFragment;->mTitle:Ljava/lang/String;

    invoke-static {v0}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v0

    if-nez v0, :cond_0

    .line 85
    iget-object v0, p0, Lcom/sonymobile/album/cinema/common/dialog/SingleChoiceDialogFragment;->mTitle:Ljava/lang/String;

    invoke-virtual {p1, v0}, Landroid/app/AlertDialog$Builder;->setTitle(Ljava/lang/CharSequence;)Landroid/app/AlertDialog$Builder;

    .line 88
    :cond_0
    iget-object v0, p0, Lcom/sonymobile/album/cinema/common/dialog/SingleChoiceDialogFragment;->mIcons:[I

    array-length v0, v0

    if-lez v0, :cond_2

    .line 90
    invoke-virtual {p1}, Landroid/app/AlertDialog$Builder;->getContext()Landroid/content/Context;

    move-result-object v0

    iget-object v1, p0, Lcom/sonymobile/album/cinema/common/dialog/SingleChoiceDialogFragment;->mLabels:[Ljava/lang/String;

    iget-object v2, p0, Lcom/sonymobile/album/cinema/common/dialog/SingleChoiceDialogFragment;->mIcons:[I

    iget-boolean v3, p0, Lcom/sonymobile/album/cinema/common/dialog/SingleChoiceDialogFragment;->mIndicatorVisibility:Z

    invoke-static {v0, v1, v2, v3}, Lcom/sonymobile/album/cinema/common/dialog/SingleChoiceDialogFragment$SingleChoiceListAdapter;->create(Landroid/content/Context;[Ljava/lang/String;[IZ)Lcom/sonymobile/album/cinema/common/dialog/SingleChoiceDialogFragment$SingleChoiceListAdapter;

    move-result-object v0

    .line 92
    iget-boolean v1, p0, Lcom/sonymobile/album/cinema/common/dialog/SingleChoiceDialogFragment;->mIndicatorVisibility:Z

    if-eqz v1, :cond_1

    .line 93
    iget v1, p0, Lcom/sonymobile/album/cinema/common/dialog/SingleChoiceDialogFragment;->mCheckedItem:I

    invoke-virtual {p1, v0, v1, p0}, Landroid/app/AlertDialog$Builder;->setSingleChoiceItems(Landroid/widget/ListAdapter;ILandroid/content/DialogInterface$OnClickListener;)Landroid/app/AlertDialog$Builder;

    goto :goto_0

    .line 95
    :cond_1
    invoke-virtual {p1, v0, p0}, Landroid/app/AlertDialog$Builder;->setAdapter(Landroid/widget/ListAdapter;Landroid/content/DialogInterface$OnClickListener;)Landroid/app/AlertDialog$Builder;

    goto :goto_0

    .line 98
    :cond_2
    iget-boolean v0, p0, Lcom/sonymobile/album/cinema/common/dialog/SingleChoiceDialogFragment;->mIndicatorVisibility:Z

    if-eqz v0, :cond_3

    .line 99
    iget-object v0, p0, Lcom/sonymobile/album/cinema/common/dialog/SingleChoiceDialogFragment;->mLabels:[Ljava/lang/String;

    iget v1, p0, Lcom/sonymobile/album/cinema/common/dialog/SingleChoiceDialogFragment;->mCheckedItem:I

    invoke-virtual {p1, v0, v1, p0}, Landroid/app/AlertDialog$Builder;->setSingleChoiceItems([Ljava/lang/CharSequence;ILandroid/content/DialogInterface$OnClickListener;)Landroid/app/AlertDialog$Builder;

    goto :goto_0

    .line 101
    :cond_3
    iget-object v0, p0, Lcom/sonymobile/album/cinema/common/dialog/SingleChoiceDialogFragment;->mLabels:[Ljava/lang/String;

    invoke-virtual {p1, v0, p0}, Landroid/app/AlertDialog$Builder;->setItems([Ljava/lang/CharSequence;Landroid/content/DialogInterface$OnClickListener;)Landroid/app/AlertDialog$Builder;

    .line 105
    :goto_0
    iget-boolean v0, p0, Lcom/sonymobile/album/cinema/common/dialog/SingleChoiceDialogFragment;->mConfirmationEnabled:Z

    if-eqz v0, :cond_4

    .line 106
    iget v0, p0, Lcom/sonymobile/album/cinema/common/dialog/SingleChoiceDialogFragment;->mAffirmativeAction:I

    invoke-virtual {p1, v0, p0}, Landroid/app/AlertDialog$Builder;->setPositiveButton(ILandroid/content/DialogInterface$OnClickListener;)Landroid/app/AlertDialog$Builder;

    .line 109
    :cond_4
    iget-boolean v0, p0, Lcom/sonymobile/album/cinema/common/dialog/SingleChoiceDialogFragment;->mConfirmationEnabled:Z

    if-eqz v0, :cond_5

    iget-boolean v0, p0, Lcom/sonymobile/album/cinema/common/dialog/SingleChoiceDialogFragment;->mDismissible:Z

    if-eqz v0, :cond_5

    iget v0, p0, Lcom/sonymobile/album/cinema/common/dialog/SingleChoiceDialogFragment;->mDismissiveAction:I

    if-eqz v0, :cond_5

    .line 110
    iget v0, p0, Lcom/sonymobile/album/cinema/common/dialog/SingleChoiceDialogFragment;->mDismissiveAction:I

    invoke-virtual {p1, v0, p0}, Landroid/app/AlertDialog$Builder;->setNegativeButton(ILandroid/content/DialogInterface$OnClickListener;)Landroid/app/AlertDialog$Builder;

    .line 113
    :cond_5
    iget-boolean v0, p0, Lcom/sonymobile/album/cinema/common/dialog/SingleChoiceDialogFragment;->mConfirmationEnabled:Z

    if-eqz v0, :cond_6

    iget v0, p0, Lcom/sonymobile/album/cinema/common/dialog/SingleChoiceDialogFragment;->mAlternativeAction:I

    if-eqz v0, :cond_6

    .line 114
    iget v0, p0, Lcom/sonymobile/album/cinema/common/dialog/SingleChoiceDialogFragment;->mAlternativeAction:I

    invoke-virtual {p1, v0, p0}, Landroid/app/AlertDialog$Builder;->setNegativeButton(ILandroid/content/DialogInterface$OnClickListener;)Landroid/app/AlertDialog$Builder;

    .line 117
    :cond_6
    invoke-virtual {p1}, Landroid/app/AlertDialog$Builder;->create()Landroid/app/AlertDialog;

    move-result-object p0

    return-object p0
.end method

.method public onSaveInstanceState(Landroid/os/Bundle;)V
    .locals 1

    .line 122
    invoke-super {p0, p1}, Lcom/sonymobile/album/cinema/common/dialog/AlertDialogFragment;->onSaveInstanceState(Landroid/os/Bundle;)V

    .line 124
    const-string v0, "EXTRA_CHECKED_ITEM"

    iget p0, p0, Lcom/sonymobile/album/cinema/common/dialog/SingleChoiceDialogFragment;->mCheckedItem:I

    invoke-virtual {p1, v0, p0}, Landroid/os/Bundle;->putInt(Ljava/lang/String;I)V

    return-void
.end method
