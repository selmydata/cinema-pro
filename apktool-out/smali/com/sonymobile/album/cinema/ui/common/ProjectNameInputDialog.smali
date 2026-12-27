.class public Lcom/sonymobile/album/cinema/ui/common/ProjectNameInputDialog;
.super Lcom/sonymobile/album/cinema/common/dialog/BaseDialogFragment;
.source "ProjectNameInputDialog.java"

# interfaces
.implements Landroid/content/DialogInterface$OnClickListener;


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/sonymobile/album/cinema/ui/common/ProjectNameInputDialog$Builder;
    }
.end annotation


# static fields
.field private static final EXTRA_AFFIRMATIVE_ACTION:Ljava/lang/String;

.field private static final EXTRA_DEFAULT_PROJECT_NAME:Ljava/lang/String;

.field private static final EXTRA_DISMISSIVE_ACTION:Ljava/lang/String;

.field private static final EXTRA_MESSAGE_RES:Ljava/lang/String;

.field public static final EXTRA_RESULT:Ljava/lang/String;

.field public static final EXTRA_STORAGE_TYPE:Ljava/lang/String;

.field private static final EXTRA_TITLE_RES:Ljava/lang/String;

.field private static final INVALID_FIRST_CHAR:C = '.'

.field private static final KEY_IS_CLEARED_BY_USER:Ljava/lang/String; = "IS_CLEARED_BY_USER"


# instance fields
.field private final INVALID_CHAR_LIST:[C

.field protected mAffirmativeAction:I

.field private mDefaultProjectName:Ljava/lang/String;

.field protected mDismissiveAction:I

.field private mEditText:Landroid/widget/EditText;

.field private mIsClearedByUser:Z

.field private mMessage:Ljava/lang/CharSequence;

.field private mResult:Ljava/lang/String;

.field private mStorageType:Lcom/sonymobile/cinemapro/common/util/storage/StorageType;

.field protected mTitle:Ljava/lang/String;


# direct methods
.method static bridge synthetic -$$Nest$fgetmDefaultProjectName(Lcom/sonymobile/album/cinema/ui/common/ProjectNameInputDialog;)Ljava/lang/String;
    .locals 0

    iget-object p0, p0, Lcom/sonymobile/album/cinema/ui/common/ProjectNameInputDialog;->mDefaultProjectName:Ljava/lang/String;

    return-object p0
.end method

.method static bridge synthetic -$$Nest$fgetmEditText(Lcom/sonymobile/album/cinema/ui/common/ProjectNameInputDialog;)Landroid/widget/EditText;
    .locals 0

    iget-object p0, p0, Lcom/sonymobile/album/cinema/ui/common/ProjectNameInputDialog;->mEditText:Landroid/widget/EditText;

    return-object p0
.end method

.method static bridge synthetic -$$Nest$fputmIsClearedByUser(Lcom/sonymobile/album/cinema/ui/common/ProjectNameInputDialog;Z)V
    .locals 0

    iput-boolean p1, p0, Lcom/sonymobile/album/cinema/ui/common/ProjectNameInputDialog;->mIsClearedByUser:Z

    return-void
.end method

.method static bridge synthetic -$$Nest$fputmResult(Lcom/sonymobile/album/cinema/ui/common/ProjectNameInputDialog;Ljava/lang/String;)V
    .locals 0

    iput-object p1, p0, Lcom/sonymobile/album/cinema/ui/common/ProjectNameInputDialog;->mResult:Ljava/lang/String;

    return-void
.end method

.method static bridge synthetic -$$Nest$misInvalidInput(Lcom/sonymobile/album/cinema/ui/common/ProjectNameInputDialog;Ljava/lang/String;)Ljava/lang/String;
    .locals 0

    invoke-direct {p0, p1}, Lcom/sonymobile/album/cinema/ui/common/ProjectNameInputDialog;->isInvalidInput(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method

.method static bridge synthetic -$$Nest$mnotifyError(Lcom/sonymobile/album/cinema/ui/common/ProjectNameInputDialog;Ljava/lang/String;)V
    .locals 0

    invoke-direct {p0, p1}, Lcom/sonymobile/album/cinema/ui/common/ProjectNameInputDialog;->notifyError(Ljava/lang/String;)V

    return-void
.end method

.method static bridge synthetic -$$Nest$mupdateEnableButton(Lcom/sonymobile/album/cinema/ui/common/ProjectNameInputDialog;ZLandroid/widget/Button;)V
    .locals 0

    invoke-direct {p0, p1, p2}, Lcom/sonymobile/album/cinema/ui/common/ProjectNameInputDialog;->updateEnableButton(ZLandroid/widget/Button;)V

    return-void
.end method

.method static bridge synthetic -$$Nest$sfgetEXTRA_AFFIRMATIVE_ACTION()Ljava/lang/String;
    .locals 1

    sget-object v0, Lcom/sonymobile/album/cinema/ui/common/ProjectNameInputDialog;->EXTRA_AFFIRMATIVE_ACTION:Ljava/lang/String;

    return-object v0
.end method

.method static bridge synthetic -$$Nest$sfgetEXTRA_DEFAULT_PROJECT_NAME()Ljava/lang/String;
    .locals 1

    sget-object v0, Lcom/sonymobile/album/cinema/ui/common/ProjectNameInputDialog;->EXTRA_DEFAULT_PROJECT_NAME:Ljava/lang/String;

    return-object v0
.end method

.method static bridge synthetic -$$Nest$sfgetEXTRA_DISMISSIVE_ACTION()Ljava/lang/String;
    .locals 1

    sget-object v0, Lcom/sonymobile/album/cinema/ui/common/ProjectNameInputDialog;->EXTRA_DISMISSIVE_ACTION:Ljava/lang/String;

    return-object v0
.end method

.method static bridge synthetic -$$Nest$sfgetEXTRA_MESSAGE_RES()Ljava/lang/String;
    .locals 1

    sget-object v0, Lcom/sonymobile/album/cinema/ui/common/ProjectNameInputDialog;->EXTRA_MESSAGE_RES:Ljava/lang/String;

    return-object v0
.end method

.method static bridge synthetic -$$Nest$sfgetEXTRA_TITLE_RES()Ljava/lang/String;
    .locals 1

    sget-object v0, Lcom/sonymobile/album/cinema/ui/common/ProjectNameInputDialog;->EXTRA_TITLE_RES:Ljava/lang/String;

    return-object v0
.end method

.method static constructor <clinit>()V
    .locals 2

    .line 44
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    sget-object v1, Lcom/sonymobile/album/cinema/ui/common/ProjectNameInputDialog;->EXTRA:Ljava/lang/String;

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, "RESULT"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    sput-object v0, Lcom/sonymobile/album/cinema/ui/common/ProjectNameInputDialog;->EXTRA_RESULT:Ljava/lang/String;

    .line 46
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    sget-object v1, Lcom/sonymobile/album/cinema/ui/common/ProjectNameInputDialog;->EXTRA:Ljava/lang/String;

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, "TITLE_RES"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    sput-object v0, Lcom/sonymobile/album/cinema/ui/common/ProjectNameInputDialog;->EXTRA_TITLE_RES:Ljava/lang/String;

    .line 48
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    sget-object v1, Lcom/sonymobile/album/cinema/ui/common/ProjectNameInputDialog;->EXTRA:Ljava/lang/String;

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, "DEFAULT_PROJECT_NAME"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    sput-object v0, Lcom/sonymobile/album/cinema/ui/common/ProjectNameInputDialog;->EXTRA_DEFAULT_PROJECT_NAME:Ljava/lang/String;

    .line 50
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    sget-object v1, Lcom/sonymobile/album/cinema/ui/common/ProjectNameInputDialog;->EXTRA:Ljava/lang/String;

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, "MESSAGE_RES"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    sput-object v0, Lcom/sonymobile/album/cinema/ui/common/ProjectNameInputDialog;->EXTRA_MESSAGE_RES:Ljava/lang/String;

    .line 52
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    sget-object v1, Lcom/sonymobile/album/cinema/ui/common/ProjectNameInputDialog;->EXTRA:Ljava/lang/String;

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, "AFFIRMATIVE_ACTION"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    sput-object v0, Lcom/sonymobile/album/cinema/ui/common/ProjectNameInputDialog;->EXTRA_AFFIRMATIVE_ACTION:Ljava/lang/String;

    .line 54
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    sget-object v1, Lcom/sonymobile/album/cinema/ui/common/ProjectNameInputDialog;->EXTRA:Ljava/lang/String;

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, "DISMISSIVE_ACTION"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    sput-object v0, Lcom/sonymobile/album/cinema/ui/common/ProjectNameInputDialog;->EXTRA_DISMISSIVE_ACTION:Ljava/lang/String;

    .line 56
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    sget-object v1, Lcom/sonymobile/album/cinema/ui/common/ProjectNameInputDialog;->EXTRA:Ljava/lang/String;

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, ".STORAGE_TYPE"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    sput-object v0, Lcom/sonymobile/album/cinema/ui/common/ProjectNameInputDialog;->EXTRA_STORAGE_TYPE:Ljava/lang/String;

    return-void
.end method

.method public constructor <init>()V
    .locals 1

    .line 41
    invoke-direct {p0}, Lcom/sonymobile/album/cinema/common/dialog/BaseDialogFragment;-><init>()V

    const/16 v0, 0xd

    .line 60
    new-array v0, v0, [C

    fill-array-data v0, :array_0

    iput-object v0, p0, Lcom/sonymobile/album/cinema/ui/common/ProjectNameInputDialog;->INVALID_CHAR_LIST:[C

    .line 75
    const-string v0, ""

    iput-object v0, p0, Lcom/sonymobile/album/cinema/ui/common/ProjectNameInputDialog;->mResult:Ljava/lang/String;

    .line 77
    iput-object v0, p0, Lcom/sonymobile/album/cinema/ui/common/ProjectNameInputDialog;->mDefaultProjectName:Ljava/lang/String;

    const/4 v0, 0x0

    .line 81
    iput-boolean v0, p0, Lcom/sonymobile/album/cinema/ui/common/ProjectNameInputDialog;->mIsClearedByUser:Z

    return-void

    :array_0
    .array-data 2
        0x5cs
        0x2fs
        0x3as
        0x2cs
        0x3bs
        0x2as
        0x3fs
        0x22s
        0x3cs
        0x3es
        0x7cs
        0xas
        0xds
    .end array-data
.end method

.method public static create(Landroid/content/Context;)Lcom/sonymobile/album/cinema/ui/common/ProjectNameInputDialog$Builder;
    .locals 1

    .line 84
    new-instance v0, Lcom/sonymobile/album/cinema/ui/common/ProjectNameInputDialog$Builder;

    invoke-direct {v0, p0}, Lcom/sonymobile/album/cinema/ui/common/ProjectNameInputDialog$Builder;-><init>(Landroid/content/Context;)V

    return-object v0
.end method

.method private static getMessage(Landroid/content/Context;Landroid/os/Bundle;Ljava/lang/String;)Ljava/lang/CharSequence;
    .locals 2

    if-nez p1, :cond_0

    return-object p2

    .line 293
    :cond_0
    sget-object v0, Lcom/sonymobile/album/cinema/ui/common/ProjectNameInputDialog;->EXTRA_MESSAGE_RES:Ljava/lang/String;

    invoke-virtual {p1, v0}, Landroid/os/Bundle;->containsKey(Ljava/lang/String;)Z

    move-result v1

    if-eqz v1, :cond_1

    .line 294
    invoke-virtual {p1, v0}, Landroid/os/Bundle;->getInt(Ljava/lang/String;)I

    move-result p1

    if-eqz p1, :cond_1

    .line 296
    invoke-virtual {p0, p1}, Landroid/content/Context;->getString(I)Ljava/lang/String;

    move-result-object p0

    return-object p0

    :cond_1
    return-object p2
.end method

.method private getResult()Landroid/content/Intent;
    .locals 2

    .line 305
    new-instance v0, Landroid/content/Intent;

    invoke-direct {v0}, Landroid/content/Intent;-><init>()V

    .line 306
    sget-object v1, Lcom/sonymobile/album/cinema/ui/common/ProjectNameInputDialog;->EXTRA_RESULT:Ljava/lang/String;

    iget-object p0, p0, Lcom/sonymobile/album/cinema/ui/common/ProjectNameInputDialog;->mResult:Ljava/lang/String;

    invoke-virtual {v0, v1, p0}, Landroid/content/Intent;->putExtra(Ljava/lang/String;Ljava/lang/String;)Landroid/content/Intent;

    return-object v0
.end method

.method private static getTitle(Landroid/content/Context;Landroid/os/Bundle;Ljava/lang/String;)Ljava/lang/String;
    .locals 2

    if-nez p1, :cond_0

    return-object p2

    .line 277
    :cond_0
    sget-object v0, Lcom/sonymobile/album/cinema/ui/common/ProjectNameInputDialog;->EXTRA_TITLE_RES:Ljava/lang/String;

    invoke-virtual {p1, v0}, Landroid/os/Bundle;->containsKey(Ljava/lang/String;)Z

    move-result v1

    if-eqz v1, :cond_1

    .line 278
    invoke-virtual {p1, v0}, Landroid/os/Bundle;->getInt(Ljava/lang/String;)I

    move-result p1

    if-eqz p1, :cond_1

    .line 280
    invoke-virtual {p0, p1}, Landroid/content/Context;->getString(I)Ljava/lang/String;

    move-result-object p0

    return-object p0

    :cond_1
    return-object p2
.end method

.method private hideSystemUi()V
    .locals 2

    .line 342
    invoke-virtual {p0}, Lcom/sonymobile/album/cinema/ui/common/ProjectNameInputDialog;->getContext()Landroid/content/Context;

    move-result-object v0

    if-eqz v0, :cond_1

    invoke-virtual {p0}, Lcom/sonymobile/album/cinema/ui/common/ProjectNameInputDialog;->getDialog()Landroid/app/Dialog;

    move-result-object v0

    if-nez v0, :cond_0

    goto :goto_0

    .line 345
    :cond_0
    invoke-virtual {p0}, Lcom/sonymobile/album/cinema/ui/common/ProjectNameInputDialog;->getContext()Landroid/content/Context;

    move-result-object v0

    const-string v1, "window"

    invoke-virtual {v0, v1}, Landroid/content/Context;->getSystemService(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Landroid/view/WindowManager;

    .line 346
    invoke-interface {v0}, Landroid/view/WindowManager;->getCurrentWindowMetrics()Landroid/view/WindowMetrics;

    move-result-object v0

    invoke-virtual {v0}, Landroid/view/WindowMetrics;->getWindowInsets()Landroid/view/WindowInsets;

    move-result-object v0

    .line 347
    invoke-static {}, Landroid/view/WindowInsets$Type;->statusBars()I

    move-result v1

    invoke-virtual {v0, v1}, Landroid/view/WindowInsets;->isVisible(I)Z

    move-result v0

    if-eqz v0, :cond_1

    .line 349
    invoke-virtual {p0}, Lcom/sonymobile/album/cinema/ui/common/ProjectNameInputDialog;->getDialog()Landroid/app/Dialog;

    move-result-object p0

    invoke-virtual {p0}, Landroid/app/Dialog;->getWindow()Landroid/view/Window;

    move-result-object p0

    invoke-virtual {p0}, Landroid/view/Window;->getDecorView()Landroid/view/View;

    move-result-object p0

    .line 350
    invoke-virtual {p0}, Landroid/view/View;->getWindowInsetsController()Landroid/view/WindowInsetsController;

    move-result-object p0

    if-eqz p0, :cond_1

    .line 352
    invoke-static {}, Landroid/view/WindowInsets$Type;->statusBars()I

    move-result v0

    invoke-interface {p0, v0}, Landroid/view/WindowInsetsController;->hide(I)V

    const/4 v0, 0x2

    .line 353
    invoke-interface {p0, v0}, Landroid/view/WindowInsetsController;->setSystemBarsBehavior(I)V

    :cond_1
    :goto_0
    return-void
.end method

.method private isInvalidChar(Ljava/lang/String;)Z
    .locals 4

    .line 325
    iget-object p0, p0, Lcom/sonymobile/album/cinema/ui/common/ProjectNameInputDialog;->INVALID_CHAR_LIST:[C

    array-length v0, p0

    const/4 v1, 0x0

    move v2, v1

    :goto_0
    if-ge v2, v0, :cond_1

    aget-char v3, p0, v2

    .line 326
    invoke-virtual {p1, v3}, Ljava/lang/String;->indexOf(I)I

    move-result v3

    if-ltz v3, :cond_0

    const/4 p0, 0x1

    return p0

    :cond_0
    add-int/lit8 v2, v2, 0x1

    goto :goto_0

    :cond_1
    return v1
.end method

.method private isInvalidInput(Ljava/lang/String;)Ljava/lang/String;
    .locals 2

    const/16 v0, 0x2e

    .line 311
    invoke-virtual {p1, v0}, Ljava/lang/String;->indexOf(I)I

    move-result v0

    if-nez v0, :cond_0

    .line 312
    sget p1, Lcom/sonymobile/album/cinema/R$string;->cine_arch_error_message_invalid_initial_character_txt:I

    invoke-virtual {p0, p1}, Lcom/sonymobile/album/cinema/ui/common/ProjectNameInputDialog;->getString(I)Ljava/lang/String;

    move-result-object p0

    return-object p0

    .line 313
    :cond_0
    invoke-direct {p0, p1}, Lcom/sonymobile/album/cinema/ui/common/ProjectNameInputDialog;->isInvalidChar(Ljava/lang/String;)Z

    move-result v0

    if-eqz v0, :cond_1

    .line 314
    sget p1, Lcom/sonymobile/album/cinema/R$string;->cine_arch_error_message_invalid_character_txt:I

    invoke-virtual {p0, p1}, Lcom/sonymobile/album/cinema/ui/common/ProjectNameInputDialog;->getString(I)Ljava/lang/String;

    move-result-object p0

    return-object p0

    .line 316
    :cond_1
    invoke-static {p1}, Lcom/sonymobile/cinemapro/common/util/project/ProjectPathUtils;->getProjectRelativePath(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p1

    .line 317
    invoke-virtual {p0}, Lcom/sonymobile/album/cinema/ui/common/ProjectNameInputDialog;->getContext()Landroid/content/Context;

    move-result-object v0

    iget-object v1, p0, Lcom/sonymobile/album/cinema/ui/common/ProjectNameInputDialog;->mStorageType:Lcom/sonymobile/cinemapro/common/util/storage/StorageType;

    invoke-static {v0, v1, p1}, Lcom/sonymobile/cinemapro/common/util/FileUtils;->exists(Landroid/content/Context;Lcom/sonymobile/cinemapro/common/util/storage/StorageType;Ljava/lang/String;)Z

    move-result p1

    if-eqz p1, :cond_2

    .line 318
    sget p1, Lcom/sonymobile/album/cinema/R$string;->cine_arch_error_message_duplicate_name_txt:I

    invoke-virtual {p0, p1}, Lcom/sonymobile/album/cinema/ui/common/ProjectNameInputDialog;->getString(I)Ljava/lang/String;

    move-result-object p0

    return-object p0

    :cond_2
    const/4 p0, 0x0

    return-object p0
.end method

.method private notifyError(Ljava/lang/String;)V
    .locals 0

    .line 334
    iget-object p0, p0, Lcom/sonymobile/album/cinema/ui/common/ProjectNameInputDialog;->mEditText:Landroid/widget/EditText;

    invoke-virtual {p0, p1}, Landroid/widget/EditText;->setError(Ljava/lang/CharSequence;)V

    return-void
.end method

.method private updateEnableButton(ZLandroid/widget/Button;)V
    .locals 0

    .line 338
    invoke-virtual {p2, p1}, Landroid/widget/Button;->setEnabled(Z)V

    return-void
.end method


# virtual methods
.method public onCancel(Landroid/content/DialogInterface;)V
    .locals 1

    .line 265
    invoke-super {p0, p1}, Lcom/sonymobile/album/cinema/common/dialog/BaseDialogFragment;->onCancel(Landroid/content/DialogInterface;)V

    const/4 p1, 0x0

    .line 267
    invoke-direct {p0}, Lcom/sonymobile/album/cinema/ui/common/ProjectNameInputDialog;->getResult()Landroid/content/Intent;

    move-result-object v0

    invoke-virtual {p0, p1, v0}, Lcom/sonymobile/album/cinema/ui/common/ProjectNameInputDialog;->setResult(ILandroid/content/Intent;)V

    .line 268
    invoke-virtual {p0}, Lcom/sonymobile/album/cinema/ui/common/ProjectNameInputDialog;->finish()V

    return-void
.end method

.method public onClick(Landroid/content/DialogInterface;I)V
    .locals 1

    const/4 p1, -0x2

    const/4 v0, 0x0

    if-eq p2, p1, :cond_1

    const/4 p1, -0x1

    if-eq p2, p1, :cond_0

    .line 255
    invoke-direct {p0}, Lcom/sonymobile/album/cinema/ui/common/ProjectNameInputDialog;->getResult()Landroid/content/Intent;

    move-result-object p1

    invoke-virtual {p0, v0, p1}, Lcom/sonymobile/album/cinema/ui/common/ProjectNameInputDialog;->setResult(ILandroid/content/Intent;)V

    goto :goto_0

    .line 250
    :cond_0
    invoke-direct {p0}, Lcom/sonymobile/album/cinema/ui/common/ProjectNameInputDialog;->getResult()Landroid/content/Intent;

    move-result-object p2

    invoke-virtual {p0, p1, p2}, Lcom/sonymobile/album/cinema/ui/common/ProjectNameInputDialog;->setResult(ILandroid/content/Intent;)V

    goto :goto_0

    .line 245
    :cond_1
    invoke-direct {p0}, Lcom/sonymobile/album/cinema/ui/common/ProjectNameInputDialog;->getResult()Landroid/content/Intent;

    move-result-object p1

    invoke-virtual {p0, v0, p1}, Lcom/sonymobile/album/cinema/ui/common/ProjectNameInputDialog;->setResult(ILandroid/content/Intent;)V

    .line 260
    :goto_0
    invoke-virtual {p0}, Lcom/sonymobile/album/cinema/ui/common/ProjectNameInputDialog;->finish()V

    return-void
.end method

.method public onCreate(Landroid/os/Bundle;)V
    .locals 4

    .line 89
    invoke-super {p0, p1}, Lcom/sonymobile/album/cinema/common/dialog/BaseDialogFragment;->onCreate(Landroid/os/Bundle;)V

    .line 91
    invoke-virtual {p0}, Lcom/sonymobile/album/cinema/ui/common/ProjectNameInputDialog;->getActivity()Landroidx/fragment/app/FragmentActivity;

    move-result-object v0

    .line 92
    invoke-virtual {p0}, Lcom/sonymobile/album/cinema/ui/common/ProjectNameInputDialog;->getArguments()Landroid/os/Bundle;

    move-result-object v1

    .line 94
    iget-object v2, p0, Lcom/sonymobile/album/cinema/ui/common/ProjectNameInputDialog;->mTitle:Ljava/lang/String;

    invoke-static {v0, v1, v2}, Lcom/sonymobile/album/cinema/ui/common/ProjectNameInputDialog;->getTitle(Landroid/content/Context;Landroid/os/Bundle;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    iput-object v2, p0, Lcom/sonymobile/album/cinema/ui/common/ProjectNameInputDialog;->mTitle:Ljava/lang/String;

    .line 95
    const-string v2, ""

    invoke-static {v0, v1, v2}, Lcom/sonymobile/album/cinema/ui/common/ProjectNameInputDialog;->getMessage(Landroid/content/Context;Landroid/os/Bundle;Ljava/lang/String;)Ljava/lang/CharSequence;

    move-result-object v0

    iput-object v0, p0, Lcom/sonymobile/album/cinema/ui/common/ProjectNameInputDialog;->mMessage:Ljava/lang/CharSequence;

    .line 96
    sget-object v0, Lcom/sonymobile/album/cinema/ui/common/ProjectNameInputDialog;->EXTRA_AFFIRMATIVE_ACTION:Ljava/lang/String;

    const v3, 0x104000a

    invoke-static {v1, v0, v3}, Lcom/sonymobile/album/cinema/common/os/Bundles;->getInt(Landroid/os/Bundle;Ljava/lang/String;I)I

    move-result v0

    iput v0, p0, Lcom/sonymobile/album/cinema/ui/common/ProjectNameInputDialog;->mAffirmativeAction:I

    .line 97
    sget-object v0, Lcom/sonymobile/album/cinema/ui/common/ProjectNameInputDialog;->EXTRA_DISMISSIVE_ACTION:Ljava/lang/String;

    const/high16 v3, 0x1040000

    invoke-static {v1, v0, v3}, Lcom/sonymobile/album/cinema/common/os/Bundles;->getInt(Landroid/os/Bundle;Ljava/lang/String;I)I

    move-result v0

    iput v0, p0, Lcom/sonymobile/album/cinema/ui/common/ProjectNameInputDialog;->mDismissiveAction:I

    .line 98
    const-string v0, "IS_CLEARED_BY_USER"

    const/4 v3, 0x0

    invoke-static {p1, v0, v3}, Lcom/sonymobile/album/cinema/common/os/Bundles;->getBoolean(Landroid/os/Bundle;Ljava/lang/String;Z)Z

    move-result p1

    iput-boolean p1, p0, Lcom/sonymobile/album/cinema/ui/common/ProjectNameInputDialog;->mIsClearedByUser:Z

    if-eqz p1, :cond_0

    goto :goto_0

    .line 100
    :cond_0
    sget-object p1, Lcom/sonymobile/album/cinema/ui/common/ProjectNameInputDialog;->EXTRA_DEFAULT_PROJECT_NAME:Ljava/lang/String;

    invoke-static {v1, p1, v2}, Lcom/sonymobile/album/cinema/common/os/Bundles;->getString(Landroid/os/Bundle;Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    :goto_0
    iput-object v2, p0, Lcom/sonymobile/album/cinema/ui/common/ProjectNameInputDialog;->mDefaultProjectName:Ljava/lang/String;

    .line 101
    sget-object p1, Lcom/sonymobile/album/cinema/ui/common/ProjectNameInputDialog;->EXTRA_STORAGE_TYPE:Ljava/lang/String;

    const-class v0, Lcom/sonymobile/cinemapro/common/util/storage/StorageType;

    sget-object v2, Lcom/sonymobile/cinemapro/common/util/storage/StorageType;->INTERNAL:Lcom/sonymobile/cinemapro/common/util/storage/StorageType;

    invoke-static {v1, p1, v0, v2}, Lcom/sonymobile/album/cinema/common/os/Bundles;->getSerializable(Landroid/os/Bundle;Ljava/lang/String;Ljava/lang/Class;Ljava/io/Serializable;)Ljava/io/Serializable;

    move-result-object p1

    check-cast p1, Lcom/sonymobile/cinemapro/common/util/storage/StorageType;

    iput-object p1, p0, Lcom/sonymobile/album/cinema/ui/common/ProjectNameInputDialog;->mStorageType:Lcom/sonymobile/cinemapro/common/util/storage/StorageType;

    .line 104
    iget-object p1, p0, Lcom/sonymobile/album/cinema/ui/common/ProjectNameInputDialog;->mTitle:Ljava/lang/String;

    invoke-static {p1}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result p1

    invoke-virtual {p0, p1, v3}, Lcom/sonymobile/album/cinema/ui/common/ProjectNameInputDialog;->setStyle(II)V

    return-void
.end method

.method public onCreateDialog(Landroid/os/Bundle;)Landroid/app/Dialog;
    .locals 5

    .line 136
    new-instance p1, Landroid/app/AlertDialog$Builder;

    invoke-virtual {p0}, Lcom/sonymobile/album/cinema/ui/common/ProjectNameInputDialog;->getActivity()Landroidx/fragment/app/FragmentActivity;

    move-result-object v0

    invoke-direct {p1, v0}, Landroid/app/AlertDialog$Builder;-><init>(Landroid/content/Context;)V

    .line 138
    iget-object v0, p0, Lcom/sonymobile/album/cinema/ui/common/ProjectNameInputDialog;->mTitle:Ljava/lang/String;

    invoke-static {v0}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v0

    if-nez v0, :cond_0

    .line 139
    iget-object v0, p0, Lcom/sonymobile/album/cinema/ui/common/ProjectNameInputDialog;->mTitle:Ljava/lang/String;

    invoke-virtual {p1, v0}, Landroid/app/AlertDialog$Builder;->setTitle(Ljava/lang/CharSequence;)Landroid/app/AlertDialog$Builder;

    .line 142
    :cond_0
    iget v0, p0, Lcom/sonymobile/album/cinema/ui/common/ProjectNameInputDialog;->mAffirmativeAction:I

    if-eqz v0, :cond_1

    .line 143
    invoke-virtual {p1, v0, p0}, Landroid/app/AlertDialog$Builder;->setPositiveButton(ILandroid/content/DialogInterface$OnClickListener;)Landroid/app/AlertDialog$Builder;

    .line 146
    :cond_1
    iget v0, p0, Lcom/sonymobile/album/cinema/ui/common/ProjectNameInputDialog;->mDismissiveAction:I

    if-eqz v0, :cond_2

    .line 147
    invoke-virtual {p1, v0, p0}, Landroid/app/AlertDialog$Builder;->setNegativeButton(ILandroid/content/DialogInterface$OnClickListener;)Landroid/app/AlertDialog$Builder;

    .line 150
    :cond_2
    invoke-virtual {p1}, Landroid/app/AlertDialog$Builder;->getContext()Landroid/content/Context;

    move-result-object v0

    invoke-static {v0}, Landroid/view/LayoutInflater;->from(Landroid/content/Context;)Landroid/view/LayoutInflater;

    move-result-object v0

    sget v1, Lcom/sonymobile/album/cinema/R$layout;->dialog_project_name_input:I

    const/4 v2, 0x0

    invoke-virtual {v0, v1, v2}, Landroid/view/LayoutInflater;->inflate(ILandroid/view/ViewGroup;)Landroid/view/View;

    move-result-object v0

    .line 153
    sget v1, Lcom/sonymobile/album/cinema/R$id;->txt_message:I

    invoke-virtual {v0, v1}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v1

    check-cast v1, Landroid/widget/TextView;

    .line 154
    iget-object v2, p0, Lcom/sonymobile/album/cinema/ui/common/ProjectNameInputDialog;->mMessage:Ljava/lang/CharSequence;

    invoke-virtual {v1, v2}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 155
    invoke-virtual {p0}, Lcom/sonymobile/album/cinema/ui/common/ProjectNameInputDialog;->getActivity()Landroidx/fragment/app/FragmentActivity;

    move-result-object v2

    const/4 v3, 0x0

    if-eqz v2, :cond_4

    .line 156
    invoke-virtual {p0}, Lcom/sonymobile/album/cinema/ui/common/ProjectNameInputDialog;->getActivity()Landroidx/fragment/app/FragmentActivity;

    move-result-object v2

    invoke-virtual {v2}, Landroidx/fragment/app/FragmentActivity;->getResources()Landroid/content/res/Resources;

    move-result-object v2

    invoke-virtual {v2}, Landroid/content/res/Resources;->getConfiguration()Landroid/content/res/Configuration;

    move-result-object v2

    iget v2, v2, Landroid/content/res/Configuration;->orientation:I

    const/4 v4, 0x2

    if-ne v2, v4, :cond_3

    const/16 v2, 0x8

    .line 158
    invoke-virtual {v1, v2}, Landroid/widget/TextView;->setVisibility(I)V

    goto :goto_0

    .line 160
    :cond_3
    invoke-virtual {v1, v3}, Landroid/widget/TextView;->setVisibility(I)V

    .line 164
    :cond_4
    :goto_0
    sget v1, Lcom/sonymobile/album/cinema/R$id;->edit:I

    invoke-virtual {v0, v1}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v1

    check-cast v1, Landroid/widget/EditText;

    iput-object v1, p0, Lcom/sonymobile/album/cinema/ui/common/ProjectNameInputDialog;->mEditText:Landroid/widget/EditText;

    .line 165
    invoke-virtual {p0}, Lcom/sonymobile/album/cinema/ui/common/ProjectNameInputDialog;->getActivity()Landroidx/fragment/app/FragmentActivity;

    move-result-object v1

    if-eqz v1, :cond_6

    .line 166
    invoke-virtual {p0}, Lcom/sonymobile/album/cinema/ui/common/ProjectNameInputDialog;->getActivity()Landroidx/fragment/app/FragmentActivity;

    move-result-object v1

    invoke-virtual {v1}, Landroidx/fragment/app/FragmentActivity;->getResources()Landroid/content/res/Resources;

    move-result-object v1

    invoke-virtual {v1}, Landroid/content/res/Resources;->getConfiguration()Landroid/content/res/Configuration;

    move-result-object v1

    iget v1, v1, Landroid/content/res/Configuration;->densityDpi:I

    .line 167
    sget v2, Landroid/util/DisplayMetrics;->DENSITY_DEVICE_STABLE:I

    if-le v1, v2, :cond_5

    .line 168
    iget-object v1, p0, Lcom/sonymobile/album/cinema/ui/common/ProjectNameInputDialog;->mEditText:Landroid/widget/EditText;

    invoke-virtual {v1, v3}, Landroid/widget/EditText;->setImeOptions(I)V

    goto :goto_1

    .line 170
    :cond_5
    iget-object v1, p0, Lcom/sonymobile/album/cinema/ui/common/ProjectNameInputDialog;->mEditText:Landroid/widget/EditText;

    const/high16 v2, 0x2000000

    invoke-virtual {v1, v2}, Landroid/widget/EditText;->setImeOptions(I)V

    .line 174
    :cond_6
    :goto_1
    new-instance v1, Lcom/sonymobile/album/cinema/ui/common/ProjectNameInputDialog$1;

    invoke-direct {v1, p0}, Lcom/sonymobile/album/cinema/ui/common/ProjectNameInputDialog$1;-><init>(Lcom/sonymobile/album/cinema/ui/common/ProjectNameInputDialog;)V

    .line 207
    invoke-virtual {p1, v0}, Landroid/app/AlertDialog$Builder;->setView(Landroid/view/View;)Landroid/app/AlertDialog$Builder;

    .line 209
    invoke-virtual {p1}, Landroid/app/AlertDialog$Builder;->create()Landroid/app/AlertDialog;

    move-result-object p1

    .line 210
    invoke-virtual {p1, v3}, Landroid/app/AlertDialog;->setCanceledOnTouchOutside(Z)V

    .line 212
    new-instance v0, Lcom/sonymobile/album/cinema/ui/common/ProjectNameInputDialog$2;

    invoke-direct {v0, p0, v1}, Lcom/sonymobile/album/cinema/ui/common/ProjectNameInputDialog$2;-><init>(Lcom/sonymobile/album/cinema/ui/common/ProjectNameInputDialog;Landroid/text/TextWatcher;)V

    invoke-virtual {p1, v0}, Landroid/app/AlertDialog;->setOnShowListener(Landroid/content/DialogInterface$OnShowListener;)V

    return-object p1
.end method

.method public onSaveInstanceState(Landroid/os/Bundle;)V
    .locals 1

    .line 128
    invoke-super {p0, p1}, Lcom/sonymobile/album/cinema/common/dialog/BaseDialogFragment;->onSaveInstanceState(Landroid/os/Bundle;)V

    .line 129
    const-string v0, "IS_CLEARED_BY_USER"

    iget-boolean p0, p0, Lcom/sonymobile/album/cinema/ui/common/ProjectNameInputDialog;->mIsClearedByUser:Z

    invoke-virtual {p1, v0, p0}, Landroid/os/Bundle;->putBoolean(Ljava/lang/String;Z)V

    return-void
.end method

.method public onStart()V
    .locals 2

    .line 109
    invoke-super {p0}, Lcom/sonymobile/album/cinema/common/dialog/BaseDialogFragment;->onStart()V

    .line 111
    iget-object v0, p0, Lcom/sonymobile/album/cinema/ui/common/ProjectNameInputDialog;->mEditText:Landroid/widget/EditText;

    invoke-virtual {v0}, Landroid/widget/EditText;->getText()Landroid/text/Editable;

    move-result-object v0

    invoke-static {v0}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v0

    if-nez v0, :cond_0

    .line 112
    iget-object v0, p0, Lcom/sonymobile/album/cinema/ui/common/ProjectNameInputDialog;->mEditText:Landroid/widget/EditText;

    invoke-virtual {v0}, Landroid/widget/EditText;->getText()Landroid/text/Editable;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-direct {p0, v0}, Lcom/sonymobile/album/cinema/ui/common/ProjectNameInputDialog;->isInvalidInput(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    if-eqz v0, :cond_0

    .line 115
    invoke-direct {p0, v0}, Lcom/sonymobile/album/cinema/ui/common/ProjectNameInputDialog;->notifyError(Ljava/lang/String;)V

    .line 116
    invoke-virtual {p0}, Lcom/sonymobile/album/cinema/ui/common/ProjectNameInputDialog;->getDialog()Landroid/app/Dialog;

    move-result-object v0

    check-cast v0, Landroid/app/AlertDialog;

    const/4 v1, -0x1

    .line 117
    invoke-virtual {v0, v1}, Landroid/app/AlertDialog;->getButton(I)Landroid/widget/Button;

    move-result-object v0

    const/4 v1, 0x0

    .line 116
    invoke-direct {p0, v1, v0}, Lcom/sonymobile/album/cinema/ui/common/ProjectNameInputDialog;->updateEnableButton(ZLandroid/widget/Button;)V

    .line 121
    :cond_0
    invoke-direct {p0}, Lcom/sonymobile/album/cinema/ui/common/ProjectNameInputDialog;->hideSystemUi()V

    .line 123
    iget-object p0, p0, Lcom/sonymobile/album/cinema/ui/common/ProjectNameInputDialog;->mEditText:Landroid/widget/EditText;

    invoke-virtual {p0}, Landroid/widget/EditText;->requestFocus()Z

    return-void
.end method
