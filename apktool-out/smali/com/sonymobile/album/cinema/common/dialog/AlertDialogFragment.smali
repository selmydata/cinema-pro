.class public Lcom/sonymobile/album/cinema/common/dialog/AlertDialogFragment;
.super Lcom/sonymobile/album/cinema/common/dialog/BaseDialogFragment;
.source "AlertDialogFragment.java"

# interfaces
.implements Landroid/content/DialogInterface$OnClickListener;


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/sonymobile/album/cinema/common/dialog/AlertDialogFragment$BuilderBase;,
        Lcom/sonymobile/album/cinema/common/dialog/AlertDialogFragment$Builder;
    }
.end annotation


# static fields
.field private static final EXTRA_AFFIRMATIVE_ACTION:Ljava/lang/String;

.field private static final EXTRA_ALTERNATIVE_ACTION:Ljava/lang/String;

.field private static final EXTRA_DISMISSIBLE:Ljava/lang/String;

.field private static final EXTRA_DISMISSIVE_ACTION:Ljava/lang/String;

.field private static final EXTRA_MESSAGE_CHR:Ljava/lang/String;

.field private static final EXTRA_MESSAGE_FORMAT_ARGS:Ljava/lang/String;

.field private static final EXTRA_MESSAGE_RES:Ljava/lang/String;

.field private static final EXTRA_MESSAGE_STR:Ljava/lang/String;

.field public static final EXTRA_OPTIONAL_ACTION:Ljava/lang/String;

.field private static final EXTRA_TITLE_RES:Ljava/lang/String;

.field private static final EXTRA_TITLE_STR:Ljava/lang/String;


# instance fields
.field protected mAffirmativeAction:I

.field protected mAlternativeAction:I

.field protected mDismissible:Z

.field protected mDismissiveAction:I

.field private mMessage:Ljava/lang/CharSequence;

.field private mOptionalAction:I

.field private mOptionalActionCheckbox:Landroid/widget/CheckBox;

.field protected mTitle:Ljava/lang/String;


# direct methods
.method static bridge synthetic -$$Nest$sfgetEXTRA_AFFIRMATIVE_ACTION()Ljava/lang/String;
    .locals 1

    sget-object v0, Lcom/sonymobile/album/cinema/common/dialog/AlertDialogFragment;->EXTRA_AFFIRMATIVE_ACTION:Ljava/lang/String;

    return-object v0
.end method

.method static bridge synthetic -$$Nest$sfgetEXTRA_ALTERNATIVE_ACTION()Ljava/lang/String;
    .locals 1

    sget-object v0, Lcom/sonymobile/album/cinema/common/dialog/AlertDialogFragment;->EXTRA_ALTERNATIVE_ACTION:Ljava/lang/String;

    return-object v0
.end method

.method static bridge synthetic -$$Nest$sfgetEXTRA_DISMISSIBLE()Ljava/lang/String;
    .locals 1

    sget-object v0, Lcom/sonymobile/album/cinema/common/dialog/AlertDialogFragment;->EXTRA_DISMISSIBLE:Ljava/lang/String;

    return-object v0
.end method

.method static bridge synthetic -$$Nest$sfgetEXTRA_DISMISSIVE_ACTION()Ljava/lang/String;
    .locals 1

    sget-object v0, Lcom/sonymobile/album/cinema/common/dialog/AlertDialogFragment;->EXTRA_DISMISSIVE_ACTION:Ljava/lang/String;

    return-object v0
.end method

.method static bridge synthetic -$$Nest$sfgetEXTRA_MESSAGE_CHR()Ljava/lang/String;
    .locals 1

    sget-object v0, Lcom/sonymobile/album/cinema/common/dialog/AlertDialogFragment;->EXTRA_MESSAGE_CHR:Ljava/lang/String;

    return-object v0
.end method

.method static bridge synthetic -$$Nest$sfgetEXTRA_MESSAGE_FORMAT_ARGS()Ljava/lang/String;
    .locals 1

    sget-object v0, Lcom/sonymobile/album/cinema/common/dialog/AlertDialogFragment;->EXTRA_MESSAGE_FORMAT_ARGS:Ljava/lang/String;

    return-object v0
.end method

.method static bridge synthetic -$$Nest$sfgetEXTRA_MESSAGE_RES()Ljava/lang/String;
    .locals 1

    sget-object v0, Lcom/sonymobile/album/cinema/common/dialog/AlertDialogFragment;->EXTRA_MESSAGE_RES:Ljava/lang/String;

    return-object v0
.end method

.method static bridge synthetic -$$Nest$sfgetEXTRA_MESSAGE_STR()Ljava/lang/String;
    .locals 1

    sget-object v0, Lcom/sonymobile/album/cinema/common/dialog/AlertDialogFragment;->EXTRA_MESSAGE_STR:Ljava/lang/String;

    return-object v0
.end method

.method static bridge synthetic -$$Nest$sfgetEXTRA_TITLE_RES()Ljava/lang/String;
    .locals 1

    sget-object v0, Lcom/sonymobile/album/cinema/common/dialog/AlertDialogFragment;->EXTRA_TITLE_RES:Ljava/lang/String;

    return-object v0
.end method

.method static bridge synthetic -$$Nest$sfgetEXTRA_TITLE_STR()Ljava/lang/String;
    .locals 1

    sget-object v0, Lcom/sonymobile/album/cinema/common/dialog/AlertDialogFragment;->EXTRA_TITLE_STR:Ljava/lang/String;

    return-object v0
.end method

.method static constructor <clinit>()V
    .locals 2

    .line 31
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    sget-object v1, Lcom/sonymobile/album/cinema/common/dialog/AlertDialogFragment;->EXTRA:Ljava/lang/String;

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, "OPTIONAL_ACTION"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    sput-object v0, Lcom/sonymobile/album/cinema/common/dialog/AlertDialogFragment;->EXTRA_OPTIONAL_ACTION:Ljava/lang/String;

    .line 33
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    sget-object v1, Lcom/sonymobile/album/cinema/common/dialog/AlertDialogFragment;->EXTRA:Ljava/lang/String;

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, "TITLE_STR"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    sput-object v0, Lcom/sonymobile/album/cinema/common/dialog/AlertDialogFragment;->EXTRA_TITLE_STR:Ljava/lang/String;

    .line 35
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    sget-object v1, Lcom/sonymobile/album/cinema/common/dialog/AlertDialogFragment;->EXTRA:Ljava/lang/String;

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, "TITLE_RES"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    sput-object v0, Lcom/sonymobile/album/cinema/common/dialog/AlertDialogFragment;->EXTRA_TITLE_RES:Ljava/lang/String;

    .line 37
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    sget-object v1, Lcom/sonymobile/album/cinema/common/dialog/AlertDialogFragment;->EXTRA:Ljava/lang/String;

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, "MESSAGE_STR"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    sput-object v0, Lcom/sonymobile/album/cinema/common/dialog/AlertDialogFragment;->EXTRA_MESSAGE_STR:Ljava/lang/String;

    .line 39
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    sget-object v1, Lcom/sonymobile/album/cinema/common/dialog/AlertDialogFragment;->EXTRA:Ljava/lang/String;

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, "MESSAGE_CHR"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    sput-object v0, Lcom/sonymobile/album/cinema/common/dialog/AlertDialogFragment;->EXTRA_MESSAGE_CHR:Ljava/lang/String;

    .line 41
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    sget-object v1, Lcom/sonymobile/album/cinema/common/dialog/AlertDialogFragment;->EXTRA:Ljava/lang/String;

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, "MESSAGE_RES"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    sput-object v0, Lcom/sonymobile/album/cinema/common/dialog/AlertDialogFragment;->EXTRA_MESSAGE_RES:Ljava/lang/String;

    .line 43
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    sget-object v1, Lcom/sonymobile/album/cinema/common/dialog/AlertDialogFragment;->EXTRA:Ljava/lang/String;

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, "MESSAGE_FORMAT_ARGS"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    sput-object v0, Lcom/sonymobile/album/cinema/common/dialog/AlertDialogFragment;->EXTRA_MESSAGE_FORMAT_ARGS:Ljava/lang/String;

    .line 45
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    sget-object v1, Lcom/sonymobile/album/cinema/common/dialog/AlertDialogFragment;->EXTRA:Ljava/lang/String;

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, "AFFIRMATIVE_ACTION"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    sput-object v0, Lcom/sonymobile/album/cinema/common/dialog/AlertDialogFragment;->EXTRA_AFFIRMATIVE_ACTION:Ljava/lang/String;

    .line 47
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    sget-object v1, Lcom/sonymobile/album/cinema/common/dialog/AlertDialogFragment;->EXTRA:Ljava/lang/String;

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, "ALTERNATIVE_ACTION"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    sput-object v0, Lcom/sonymobile/album/cinema/common/dialog/AlertDialogFragment;->EXTRA_ALTERNATIVE_ACTION:Ljava/lang/String;

    .line 49
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    sget-object v1, Lcom/sonymobile/album/cinema/common/dialog/AlertDialogFragment;->EXTRA:Ljava/lang/String;

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, "DISMISSIVE_ACTION"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    sput-object v0, Lcom/sonymobile/album/cinema/common/dialog/AlertDialogFragment;->EXTRA_DISMISSIVE_ACTION:Ljava/lang/String;

    .line 51
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    sget-object v1, Lcom/sonymobile/album/cinema/common/dialog/AlertDialogFragment;->EXTRA:Ljava/lang/String;

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, "DISMISSIBLE"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    sput-object v0, Lcom/sonymobile/album/cinema/common/dialog/AlertDialogFragment;->EXTRA_DISMISSIBLE:Ljava/lang/String;

    return-void
.end method

.method public constructor <init>()V
    .locals 0

    .line 28
    invoke-direct {p0}, Lcom/sonymobile/album/cinema/common/dialog/BaseDialogFragment;-><init>()V

    return-void
.end method

.method private static getMessage(Landroid/content/Context;Landroid/os/Bundle;Ljava/lang/String;)Ljava/lang/CharSequence;
    .locals 2

    if-nez p1, :cond_0

    return-object p2

    .line 186
    :cond_0
    sget-object v0, Lcom/sonymobile/album/cinema/common/dialog/AlertDialogFragment;->EXTRA_MESSAGE_STR:Ljava/lang/String;

    invoke-virtual {p1, v0}, Landroid/os/Bundle;->containsKey(Ljava/lang/String;)Z

    move-result v1

    if-eqz v1, :cond_1

    .line 187
    invoke-virtual {p1, v0}, Landroid/os/Bundle;->getString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p0

    return-object p0

    .line 190
    :cond_1
    sget-object v0, Lcom/sonymobile/album/cinema/common/dialog/AlertDialogFragment;->EXTRA_MESSAGE_CHR:Ljava/lang/String;

    invoke-virtual {p1, v0}, Landroid/os/Bundle;->containsKey(Ljava/lang/String;)Z

    move-result v1

    if-eqz v1, :cond_2

    .line 191
    invoke-virtual {p1, v0}, Landroid/os/Bundle;->getCharSequence(Ljava/lang/String;)Ljava/lang/CharSequence;

    move-result-object p0

    return-object p0

    .line 194
    :cond_2
    sget-object v0, Lcom/sonymobile/album/cinema/common/dialog/AlertDialogFragment;->EXTRA_MESSAGE_RES:Ljava/lang/String;

    invoke-virtual {p1, v0}, Landroid/os/Bundle;->containsKey(Ljava/lang/String;)Z

    move-result v1

    if-eqz v1, :cond_4

    .line 195
    invoke-virtual {p1, v0}, Landroid/os/Bundle;->getInt(Ljava/lang/String;)I

    move-result v0

    if-eqz v0, :cond_4

    .line 197
    sget-object p2, Lcom/sonymobile/album/cinema/common/dialog/AlertDialogFragment;->EXTRA_MESSAGE_FORMAT_ARGS:Ljava/lang/String;

    invoke-virtual {p1, p2}, Landroid/os/Bundle;->getStringArray(Ljava/lang/String;)[Ljava/lang/String;

    move-result-object p1

    if-nez p1, :cond_3

    .line 199
    invoke-virtual {p0, v0}, Landroid/content/Context;->getString(I)Ljava/lang/String;

    move-result-object p0

    return-object p0

    .line 201
    :cond_3
    check-cast p1, [Ljava/lang/Object;

    invoke-virtual {p0, v0, p1}, Landroid/content/Context;->getString(I[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object p0

    return-object p0

    :cond_4
    return-object p2
.end method

.method private getResult()Landroid/content/Intent;
    .locals 2

    .line 211
    new-instance v0, Landroid/content/Intent;

    invoke-direct {v0}, Landroid/content/Intent;-><init>()V

    .line 212
    iget v1, p0, Lcom/sonymobile/album/cinema/common/dialog/AlertDialogFragment;->mOptionalAction:I

    if-eqz v1, :cond_0

    .line 213
    sget-object v1, Lcom/sonymobile/album/cinema/common/dialog/AlertDialogFragment;->EXTRA_OPTIONAL_ACTION:Ljava/lang/String;

    iget-object p0, p0, Lcom/sonymobile/album/cinema/common/dialog/AlertDialogFragment;->mOptionalActionCheckbox:Landroid/widget/CheckBox;

    invoke-virtual {p0}, Landroid/widget/CheckBox;->isChecked()Z

    move-result p0

    invoke-virtual {v0, v1, p0}, Landroid/content/Intent;->putExtra(Ljava/lang/String;Z)Landroid/content/Intent;

    :cond_0
    return-object v0
.end method

.method private static getTitle(Landroid/content/Context;Landroid/os/Bundle;Ljava/lang/String;)Ljava/lang/String;
    .locals 2

    if-nez p1, :cond_0

    return-object p2

    .line 166
    :cond_0
    sget-object v0, Lcom/sonymobile/album/cinema/common/dialog/AlertDialogFragment;->EXTRA_TITLE_STR:Ljava/lang/String;

    invoke-virtual {p1, v0}, Landroid/os/Bundle;->containsKey(Ljava/lang/String;)Z

    move-result v1

    if-eqz v1, :cond_1

    .line 167
    invoke-virtual {p1, v0}, Landroid/os/Bundle;->getString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p0

    return-object p0

    .line 170
    :cond_1
    sget-object v0, Lcom/sonymobile/album/cinema/common/dialog/AlertDialogFragment;->EXTRA_TITLE_RES:Ljava/lang/String;

    invoke-virtual {p1, v0}, Landroid/os/Bundle;->containsKey(Ljava/lang/String;)Z

    move-result v1

    if-eqz v1, :cond_2

    .line 171
    invoke-virtual {p1, v0}, Landroid/os/Bundle;->getInt(Ljava/lang/String;)I

    move-result p1

    if-eqz p1, :cond_2

    .line 173
    invoke-virtual {p0, p1}, Landroid/content/Context;->getString(I)Ljava/lang/String;

    move-result-object p0

    return-object p0

    :cond_2
    return-object p2
.end method


# virtual methods
.method public onCancel(Landroid/content/DialogInterface;)V
    .locals 1

    .line 154
    invoke-super {p0, p1}, Lcom/sonymobile/album/cinema/common/dialog/BaseDialogFragment;->onCancel(Landroid/content/DialogInterface;)V

    const/4 p1, 0x0

    .line 156
    invoke-direct {p0}, Lcom/sonymobile/album/cinema/common/dialog/AlertDialogFragment;->getResult()Landroid/content/Intent;

    move-result-object v0

    invoke-virtual {p0, p1, v0}, Lcom/sonymobile/album/cinema/common/dialog/AlertDialogFragment;->setResult(ILandroid/content/Intent;)V

    .line 157
    invoke-virtual {p0}, Lcom/sonymobile/album/cinema/common/dialog/AlertDialogFragment;->finish()V

    return-void
.end method

.method public onClick(Landroid/content/DialogInterface;I)V
    .locals 1

    const/4 p1, 0x0

    const/4 v0, -0x2

    if-eq p2, v0, :cond_1

    const/4 v0, -0x1

    if-eq p2, v0, :cond_0

    .line 144
    invoke-direct {p0}, Lcom/sonymobile/album/cinema/common/dialog/AlertDialogFragment;->getResult()Landroid/content/Intent;

    move-result-object p2

    invoke-virtual {p0, p1, p2}, Lcom/sonymobile/album/cinema/common/dialog/AlertDialogFragment;->setResult(ILandroid/content/Intent;)V

    goto :goto_0

    .line 139
    :cond_0
    invoke-direct {p0}, Lcom/sonymobile/album/cinema/common/dialog/AlertDialogFragment;->getResult()Landroid/content/Intent;

    move-result-object p1

    invoke-virtual {p0, v0, p1}, Lcom/sonymobile/album/cinema/common/dialog/AlertDialogFragment;->setResult(ILandroid/content/Intent;)V

    goto :goto_0

    .line 130
    :cond_1
    iget p2, p0, Lcom/sonymobile/album/cinema/common/dialog/AlertDialogFragment;->mAlternativeAction:I

    if-eqz p2, :cond_2

    .line 131
    invoke-direct {p0}, Lcom/sonymobile/album/cinema/common/dialog/AlertDialogFragment;->getResult()Landroid/content/Intent;

    move-result-object p1

    invoke-virtual {p0, v0, p1}, Lcom/sonymobile/album/cinema/common/dialog/AlertDialogFragment;->setResult(ILandroid/content/Intent;)V

    goto :goto_0

    .line 133
    :cond_2
    invoke-direct {p0}, Lcom/sonymobile/album/cinema/common/dialog/AlertDialogFragment;->getResult()Landroid/content/Intent;

    move-result-object p2

    invoke-virtual {p0, p1, p2}, Lcom/sonymobile/album/cinema/common/dialog/AlertDialogFragment;->setResult(ILandroid/content/Intent;)V

    .line 149
    :goto_0
    invoke-virtual {p0}, Lcom/sonymobile/album/cinema/common/dialog/AlertDialogFragment;->finish()V

    return-void
.end method

.method public onCreate(Landroid/os/Bundle;)V
    .locals 2

    .line 71
    invoke-super {p0, p1}, Lcom/sonymobile/album/cinema/common/dialog/BaseDialogFragment;->onCreate(Landroid/os/Bundle;)V

    .line 73
    invoke-virtual {p0}, Lcom/sonymobile/album/cinema/common/dialog/AlertDialogFragment;->getActivity()Landroidx/fragment/app/FragmentActivity;

    move-result-object p1

    .line 74
    invoke-virtual {p0}, Lcom/sonymobile/album/cinema/common/dialog/AlertDialogFragment;->getArguments()Landroid/os/Bundle;

    move-result-object v0

    .line 76
    iget-object v1, p0, Lcom/sonymobile/album/cinema/common/dialog/AlertDialogFragment;->mTitle:Ljava/lang/String;

    invoke-static {p1, v0, v1}, Lcom/sonymobile/album/cinema/common/dialog/AlertDialogFragment;->getTitle(Landroid/content/Context;Landroid/os/Bundle;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    iput-object v1, p0, Lcom/sonymobile/album/cinema/common/dialog/AlertDialogFragment;->mTitle:Ljava/lang/String;

    .line 77
    const-string v1, ""

    invoke-static {p1, v0, v1}, Lcom/sonymobile/album/cinema/common/dialog/AlertDialogFragment;->getMessage(Landroid/content/Context;Landroid/os/Bundle;Ljava/lang/String;)Ljava/lang/CharSequence;

    move-result-object p1

    iput-object p1, p0, Lcom/sonymobile/album/cinema/common/dialog/AlertDialogFragment;->mMessage:Ljava/lang/CharSequence;

    .line 78
    sget-object p1, Lcom/sonymobile/album/cinema/common/dialog/AlertDialogFragment;->EXTRA_AFFIRMATIVE_ACTION:Ljava/lang/String;

    const v1, 0x104000a

    invoke-static {v0, p1, v1}, Lcom/sonymobile/album/cinema/common/os/Bundles;->getInt(Landroid/os/Bundle;Ljava/lang/String;I)I

    move-result p1

    iput p1, p0, Lcom/sonymobile/album/cinema/common/dialog/AlertDialogFragment;->mAffirmativeAction:I

    .line 79
    sget-object p1, Lcom/sonymobile/album/cinema/common/dialog/AlertDialogFragment;->EXTRA_ALTERNATIVE_ACTION:Ljava/lang/String;

    invoke-static {v0, p1}, Lcom/sonymobile/album/cinema/common/os/Bundles;->getInt(Landroid/os/Bundle;Ljava/lang/String;)I

    move-result p1

    iput p1, p0, Lcom/sonymobile/album/cinema/common/dialog/AlertDialogFragment;->mAlternativeAction:I

    .line 80
    sget-object p1, Lcom/sonymobile/album/cinema/common/dialog/AlertDialogFragment;->EXTRA_DISMISSIVE_ACTION:Ljava/lang/String;

    invoke-static {v0, p1}, Lcom/sonymobile/album/cinema/common/os/Bundles;->getInt(Landroid/os/Bundle;Ljava/lang/String;)I

    move-result p1

    iput p1, p0, Lcom/sonymobile/album/cinema/common/dialog/AlertDialogFragment;->mDismissiveAction:I

    .line 81
    sget-object p1, Lcom/sonymobile/album/cinema/common/dialog/AlertDialogFragment;->EXTRA_DISMISSIBLE:Ljava/lang/String;

    const/4 v1, 0x1

    invoke-static {v0, p1, v1}, Lcom/sonymobile/album/cinema/common/os/Bundles;->getBoolean(Landroid/os/Bundle;Ljava/lang/String;Z)Z

    move-result p1

    iput-boolean p1, p0, Lcom/sonymobile/album/cinema/common/dialog/AlertDialogFragment;->mDismissible:Z

    .line 82
    sget-object p1, Lcom/sonymobile/album/cinema/common/dialog/AlertDialogFragment;->EXTRA_OPTIONAL_ACTION:Ljava/lang/String;

    invoke-static {v0, p1}, Lcom/sonymobile/album/cinema/common/os/Bundles;->getInt(Landroid/os/Bundle;Ljava/lang/String;)I

    move-result p1

    iput p1, p0, Lcom/sonymobile/album/cinema/common/dialog/AlertDialogFragment;->mOptionalAction:I

    .line 84
    iget-object p1, p0, Lcom/sonymobile/album/cinema/common/dialog/AlertDialogFragment;->mTitle:Ljava/lang/String;

    invoke-static {p1}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result p1

    const/4 v0, 0x0

    invoke-virtual {p0, p1, v0}, Lcom/sonymobile/album/cinema/common/dialog/AlertDialogFragment;->setStyle(II)V

    .line 85
    iget-boolean p1, p0, Lcom/sonymobile/album/cinema/common/dialog/AlertDialogFragment;->mDismissible:Z

    invoke-virtual {p0, p1}, Lcom/sonymobile/album/cinema/common/dialog/AlertDialogFragment;->setCancelable(Z)V

    return-void
.end method

.method public onCreateDialog(Landroid/os/Bundle;)Landroid/app/Dialog;
    .locals 3

    .line 92
    new-instance p1, Landroid/app/AlertDialog$Builder;

    invoke-virtual {p0}, Lcom/sonymobile/album/cinema/common/dialog/AlertDialogFragment;->getActivity()Landroidx/fragment/app/FragmentActivity;

    move-result-object v0

    invoke-direct {p1, v0}, Landroid/app/AlertDialog$Builder;-><init>(Landroid/content/Context;)V

    .line 94
    iget-object v0, p0, Lcom/sonymobile/album/cinema/common/dialog/AlertDialogFragment;->mTitle:Ljava/lang/String;

    invoke-static {v0}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v0

    if-nez v0, :cond_0

    .line 95
    iget-object v0, p0, Lcom/sonymobile/album/cinema/common/dialog/AlertDialogFragment;->mTitle:Ljava/lang/String;

    invoke-virtual {p1, v0}, Landroid/app/AlertDialog$Builder;->setTitle(Ljava/lang/CharSequence;)Landroid/app/AlertDialog$Builder;

    .line 98
    :cond_0
    iget v0, p0, Lcom/sonymobile/album/cinema/common/dialog/AlertDialogFragment;->mAffirmativeAction:I

    if-eqz v0, :cond_1

    .line 99
    invoke-virtual {p1, v0, p0}, Landroid/app/AlertDialog$Builder;->setPositiveButton(ILandroid/content/DialogInterface$OnClickListener;)Landroid/app/AlertDialog$Builder;

    .line 102
    :cond_1
    iget v0, p0, Lcom/sonymobile/album/cinema/common/dialog/AlertDialogFragment;->mDismissiveAction:I

    if-eqz v0, :cond_2

    .line 103
    invoke-virtual {p1, v0, p0}, Landroid/app/AlertDialog$Builder;->setNegativeButton(ILandroid/content/DialogInterface$OnClickListener;)Landroid/app/AlertDialog$Builder;

    .line 106
    :cond_2
    iget v0, p0, Lcom/sonymobile/album/cinema/common/dialog/AlertDialogFragment;->mAlternativeAction:I

    if-eqz v0, :cond_3

    .line 107
    invoke-virtual {p1, v0, p0}, Landroid/app/AlertDialog$Builder;->setNegativeButton(ILandroid/content/DialogInterface$OnClickListener;)Landroid/app/AlertDialog$Builder;

    .line 110
    :cond_3
    iget v0, p0, Lcom/sonymobile/album/cinema/common/dialog/AlertDialogFragment;->mOptionalAction:I

    if-nez v0, :cond_4

    .line 111
    iget-object p0, p0, Lcom/sonymobile/album/cinema/common/dialog/AlertDialogFragment;->mMessage:Ljava/lang/CharSequence;

    invoke-virtual {p1, p0}, Landroid/app/AlertDialog$Builder;->setMessage(Ljava/lang/CharSequence;)Landroid/app/AlertDialog$Builder;

    goto :goto_0

    .line 113
    :cond_4
    invoke-virtual {p1}, Landroid/app/AlertDialog$Builder;->getContext()Landroid/content/Context;

    move-result-object v0

    invoke-static {v0}, Landroid/view/LayoutInflater;->from(Landroid/content/Context;)Landroid/view/LayoutInflater;

    move-result-object v0

    sget v1, Lcom/sonymobile/album/cinema/R$layout;->common_dialog_alert:I

    const/4 v2, 0x0

    .line 114
    invoke-virtual {v0, v1, v2}, Landroid/view/LayoutInflater;->inflate(ILandroid/view/ViewGroup;)Landroid/view/View;

    move-result-object v0

    const v1, 0x102000b

    .line 115
    invoke-virtual {v0, v1}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v1

    check-cast v1, Landroid/widget/TextView;

    iget-object v2, p0, Lcom/sonymobile/album/cinema/common/dialog/AlertDialogFragment;->mMessage:Ljava/lang/CharSequence;

    invoke-virtual {v1, v2}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    const v1, 0x1020001

    .line 116
    invoke-virtual {v0, v1}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v1

    check-cast v1, Landroid/widget/CheckBox;

    iput-object v1, p0, Lcom/sonymobile/album/cinema/common/dialog/AlertDialogFragment;->mOptionalActionCheckbox:Landroid/widget/CheckBox;

    .line 117
    iget p0, p0, Lcom/sonymobile/album/cinema/common/dialog/AlertDialogFragment;->mOptionalAction:I

    invoke-virtual {v1, p0}, Landroid/widget/CheckBox;->setText(I)V

    .line 118
    invoke-virtual {p1, v0}, Landroid/app/AlertDialog$Builder;->setView(Landroid/view/View;)Landroid/app/AlertDialog$Builder;

    .line 121
    :goto_0
    invoke-virtual {p1}, Landroid/app/AlertDialog$Builder;->create()Landroid/app/AlertDialog;

    move-result-object p0

    return-object p0
.end method
