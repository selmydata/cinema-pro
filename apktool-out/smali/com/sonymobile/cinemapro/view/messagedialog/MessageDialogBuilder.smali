.class public Lcom/sonymobile/cinemapro/view/messagedialog/MessageDialogBuilder;
.super Ljava/lang/Object;
.source "MessageDialogBuilder.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/sonymobile/cinemapro/view/messagedialog/MessageDialogBuilder$KeyEventKiller;,
        Lcom/sonymobile/cinemapro/view/messagedialog/MessageDialogBuilder$CustomClickUrlSpan;
    }
.end annotation


# static fields
.field private static final NOTICE_FILE_NAME:Ljava/lang/String; = "NOTICE"


# direct methods
.method public constructor <init>()V
    .locals 0

    .line 46
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method private adjustPadding(Landroid/content/Context;Landroid/view/View;Lcom/sonymobile/cinemapro/view/messagedialog/MessageDialogRequest;)Landroid/view/View;
    .locals 3

    .line 292
    invoke-virtual {p1}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object p1

    const v0, 0x7f070156

    .line 293
    invoke-virtual {p1, v0}, Landroid/content/res/Resources;->getDimensionPixelSize(I)I

    move-result v1

    .line 294
    invoke-virtual {p1, v0}, Landroid/content/res/Resources;->getDimensionPixelSize(I)I

    move-result v0

    .line 296
    iget-object v2, p3, Lcom/sonymobile/cinemapro/view/messagedialog/MessageDialogRequest;->mDialogId:Lcom/sonymobile/cinemapro/view/messagedialog/DialogId;

    iget-object v2, v2, Lcom/sonymobile/cinemapro/view/messagedialog/DialogId;->checkBoxKey:Lcom/sonymobile/cinemapro/setting/CinemaSettingKeys$Key;

    if-eqz v2, :cond_0

    const/4 v0, 0x0

    .line 300
    :cond_0
    iget-object v2, p3, Lcom/sonymobile/cinemapro/view/messagedialog/MessageDialogRequest;->mDialogId:Lcom/sonymobile/cinemapro/view/messagedialog/DialogId;

    iget v2, v2, Lcom/sonymobile/cinemapro/view/messagedialog/DialogId;->titleResourceID:I

    invoke-direct {p0, v2}, Lcom/sonymobile/cinemapro/view/messagedialog/MessageDialogBuilder;->isValid(I)Z

    move-result p0

    if-nez p0, :cond_1

    const p0, 0x7f070155

    .line 301
    invoke-virtual {p1, p0}, Landroid/content/res/Resources;->getDimensionPixelSize(I)I

    move-result v1

    goto :goto_0

    .line 302
    :cond_1
    iget-object p0, p3, Lcom/sonymobile/cinemapro/view/messagedialog/MessageDialogRequest;->mDialogId:Lcom/sonymobile/cinemapro/view/messagedialog/DialogId;

    sget-object p3, Lcom/sonymobile/cinemapro/view/messagedialog/DialogId;->SOFTWARE_LICENSE:Lcom/sonymobile/cinemapro/view/messagedialog/DialogId;

    if-ne p0, p3, :cond_2

    const p0, 0x7f07025c

    .line 303
    invoke-virtual {p1, p0}, Landroid/content/res/Resources;->getDimensionPixelSize(I)I

    move-result v1

    .line 306
    :cond_2
    :goto_0
    invoke-virtual {p2}, Landroid/view/View;->getPaddingLeft()I

    move-result p0

    invoke-virtual {p2}, Landroid/view/View;->getPaddingRight()I

    move-result p1

    invoke-virtual {p2, p0, v1, p1, v0}, Landroid/view/View;->setPadding(IIII)V

    return-object p2
.end method

.method private getLinkText(Landroid/content/Context;Ljava/lang/String;Lcom/sonymobile/cinemapro/view/messagedialog/DialogId;)Landroid/text/SpannableStringBuilder;
    .locals 7

    .line 218
    invoke-static {p2}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v0

    if-nez v0, :cond_2

    const/16 v0, 0x3f

    .line 219
    invoke-static {p2, v0}, Landroid/text/Html;->fromHtml(Ljava/lang/String;I)Landroid/text/Spanned;

    move-result-object v0

    .line 220
    instance-of v1, v0, Landroid/text/SpannableStringBuilder;

    if-eqz v1, :cond_2

    .line 221
    check-cast v0, Landroid/text/SpannableStringBuilder;

    .line 224
    invoke-virtual {v0}, Landroid/text/SpannableStringBuilder;->length()I

    move-result p2

    const-class v1, Landroid/text/style/URLSpan;

    const/4 v2, 0x0

    .line 223
    invoke-virtual {v0, v2, p2, v1}, Landroid/text/SpannableStringBuilder;->getSpans(IILjava/lang/Class;)[Ljava/lang/Object;

    move-result-object p2

    if-eqz p2, :cond_1

    .line 225
    array-length v1, p2

    if-eqz v1, :cond_1

    .line 226
    array-length v1, p2

    :goto_0
    if-ge v2, v1, :cond_1

    aget-object v3, p2, v2

    .line 227
    invoke-virtual {v0, v3}, Landroid/text/SpannableStringBuilder;->getSpanStart(Ljava/lang/Object;)I

    move-result v4

    .line 228
    invoke-virtual {v0, v3}, Landroid/text/SpannableStringBuilder;->getSpanEnd(Ljava/lang/Object;)I

    move-result v5

    .line 229
    instance-of v6, v3, Landroid/text/style/URLSpan;

    if-eqz v6, :cond_0

    .line 230
    move-object v6, v3

    check-cast v6, Landroid/text/style/URLSpan;

    .line 231
    invoke-virtual {v6}, Landroid/text/style/URLSpan;->getURL()Ljava/lang/String;

    move-result-object v6

    .line 232
    invoke-virtual {v0, v3}, Landroid/text/SpannableStringBuilder;->removeSpan(Ljava/lang/Object;)V

    .line 233
    new-instance v3, Lcom/sonymobile/cinemapro/view/messagedialog/MessageDialogBuilder$CustomClickUrlSpan;

    invoke-direct {v3, p0, p1, v6, p3}, Lcom/sonymobile/cinemapro/view/messagedialog/MessageDialogBuilder$CustomClickUrlSpan;-><init>(Lcom/sonymobile/cinemapro/view/messagedialog/MessageDialogBuilder;Landroid/content/Context;Ljava/lang/String;Lcom/sonymobile/cinemapro/view/messagedialog/DialogId;)V

    const/16 v6, 0x11

    .line 234
    invoke-virtual {v0, v3, v4, v5, v6}, Landroid/text/SpannableStringBuilder;->setSpan(Ljava/lang/Object;III)V

    :cond_0
    add-int/lit8 v2, v2, 0x1

    goto :goto_0

    :cond_1
    return-object v0

    .line 242
    :cond_2
    new-instance p0, Landroid/text/SpannableStringBuilder;

    invoke-direct {p0, p2}, Landroid/text/SpannableStringBuilder;-><init>(Ljava/lang/CharSequence;)V

    return-object p0
.end method

.method private getSoftwareLicensesFromAssets(Landroid/content/Context;Ljava/lang/String;)Ljava/lang/String;
    .locals 5

    .line 180
    const-string p0, "http://"

    const-string v0, " "

    const/4 v1, 0x0

    .line 181
    :try_start_0
    new-instance v2, Ljava/io/BufferedReader;

    new-instance v3, Ljava/io/InputStreamReader;

    .line 182
    invoke-virtual {p1}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object p1

    invoke-virtual {p1}, Landroid/content/res/Resources;->getAssets()Landroid/content/res/AssetManager;

    move-result-object p1

    invoke-virtual {p1, p2}, Landroid/content/res/AssetManager;->open(Ljava/lang/String;)Ljava/io/InputStream;

    move-result-object p1

    invoke-direct {v3, p1}, Ljava/io/InputStreamReader;-><init>(Ljava/io/InputStream;)V

    invoke-direct {v2, v3}, Ljava/io/BufferedReader;-><init>(Ljava/io/Reader;)V
    :try_end_0
    .catch Ljava/io/IOException; {:try_start_0 .. :try_end_0} :catch_0

    .line 183
    :goto_0
    :try_start_1
    invoke-virtual {v2}, Ljava/io/BufferedReader;->readLine()Ljava/lang/String;

    move-result-object p1

    if-eqz p1, :cond_3

    if-nez v1, :cond_0

    .line 185
    new-instance p2, Ljava/lang/StringBuilder;

    invoke-direct {p2}, Ljava/lang/StringBuilder;-><init>()V

    move-object v1, p2

    goto :goto_1

    .line 187
    :cond_0
    const-string p2, "<br>"

    invoke-virtual {v1, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 191
    :goto_1
    invoke-virtual {p1, v0}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result p2
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    const-string v3, "&nbsp;"

    if-eqz p2, :cond_1

    .line 192
    :try_start_2
    invoke-virtual {p1, v0, v3}, Ljava/lang/String;->replaceAll(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object p1

    .line 195
    :cond_1
    invoke-virtual {p1}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object p2

    invoke-virtual {p2, p0}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result p2

    if-eqz p2, :cond_2

    .line 196
    new-instance p2, Ljava/lang/StringBuilder;

    invoke-direct {p2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v4, "<a href=\""

    invoke-virtual {p2, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p2

    .line 197
    invoke-virtual {p1, v3, v0}, Ljava/lang/String;->replaceAll(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v3}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object v3

    invoke-virtual {p2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p2

    const-string v3, "\">http://"

    invoke-virtual {p2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p2

    invoke-virtual {p2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p2

    .line 196
    invoke-virtual {p1, p0, p2}, Ljava/lang/String;->replace(Ljava/lang/CharSequence;Ljava/lang/CharSequence;)Ljava/lang/String;

    move-result-object p1

    const-string p2, "</a>"

    .line 198
    invoke-virtual {p1, p2}, Ljava/lang/String;->concat(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p1

    .line 200
    :cond_2
    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    :try_end_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_0

    goto :goto_0

    .line 202
    :cond_3
    :try_start_3
    invoke-virtual {v2}, Ljava/io/BufferedReader;->close()V
    :try_end_3
    .catch Ljava/io/IOException; {:try_start_3 .. :try_end_3} :catch_0

    goto :goto_3

    :catchall_0
    move-exception p0

    .line 181
    :try_start_4
    invoke-virtual {v2}, Ljava/io/BufferedReader;->close()V
    :try_end_4
    .catchall {:try_start_4 .. :try_end_4} :catchall_1

    goto :goto_2

    :catchall_1
    move-exception p1

    :try_start_5
    invoke-virtual {p0, p1}, Ljava/lang/Throwable;->addSuppressed(Ljava/lang/Throwable;)V

    :goto_2
    throw p0
    :try_end_5
    .catch Ljava/io/IOException; {:try_start_5 .. :try_end_5} :catch_0

    .line 203
    :catch_0
    const-string p0, "Can not load assets file."

    filled-new-array {p0}, [Ljava/lang/String;

    move-result-object p0

    invoke-static {p0}, Lcom/sonymobile/cinemapro/common/util/CamLog;->e([Ljava/lang/String;)V

    :goto_3
    if-eqz v1, :cond_4

    .line 205
    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    goto :goto_4

    :cond_4
    const-string p0, ""

    :goto_4
    return-object p0
.end method

.method private isValid(I)Z
    .locals 0

    const/4 p0, -0x1

    if-eq p1, p0, :cond_0

    const/4 p0, 0x1

    goto :goto_0

    :cond_0
    const/4 p0, 0x0

    :goto_0
    return p0
.end method


# virtual methods
.method public create(Landroid/content/Context;Lcom/sonymobile/cinemapro/view/messagedialog/MessageDialogRequest;Landroid/content/DialogInterface$OnClickListener;Landroid/content/DialogInterface$OnClickListener;Landroid/content/DialogInterface$OnCancelListener;Landroid/content/DialogInterface$OnDismissListener;Landroid/widget/CompoundButton$OnCheckedChangeListener;)Landroid/app/AlertDialog;
    .locals 13

    move-object v0, p0

    move-object v1, p1

    move-object v2, p2

    .line 68
    new-instance v3, Landroid/app/AlertDialog$Builder;

    invoke-direct {v3, p1}, Landroid/app/AlertDialog$Builder;-><init>(Landroid/content/Context;)V

    .line 70
    invoke-static {p1}, Landroid/view/LayoutInflater;->from(Landroid/content/Context;)Landroid/view/LayoutInflater;

    move-result-object v4

    const v5, 0x7f0c0047

    const/4 v6, 0x0

    .line 71
    invoke-virtual {v4, v5, v6}, Landroid/view/LayoutInflater;->inflate(ILandroid/view/ViewGroup;)Landroid/view/View;

    move-result-object v4

    .line 73
    iget-object v5, v2, Lcom/sonymobile/cinemapro/view/messagedialog/MessageDialogRequest;->mDialogId:Lcom/sonymobile/cinemapro/view/messagedialog/DialogId;

    iget v5, v5, Lcom/sonymobile/cinemapro/view/messagedialog/DialogId;->titleResourceID:I

    invoke-direct {p0, v5}, Lcom/sonymobile/cinemapro/view/messagedialog/MessageDialogBuilder;->isValid(I)Z

    move-result v5

    if-eqz v5, :cond_0

    .line 74
    iget-object v5, v2, Lcom/sonymobile/cinemapro/view/messagedialog/MessageDialogRequest;->mDialogId:Lcom/sonymobile/cinemapro/view/messagedialog/DialogId;

    iget v5, v5, Lcom/sonymobile/cinemapro/view/messagedialog/DialogId;->titleResourceID:I

    invoke-virtual {v3, v5}, Landroid/app/AlertDialog$Builder;->setTitle(I)Landroid/app/AlertDialog$Builder;

    :cond_0
    const v5, 0x7f09015c

    .line 77
    invoke-virtual {v4, v5}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v5

    check-cast v5, Landroid/widget/TextView;

    .line 78
    iget-object v7, v2, Lcom/sonymobile/cinemapro/view/messagedialog/MessageDialogRequest;->mDialogId:Lcom/sonymobile/cinemapro/view/messagedialog/DialogId;

    iget v7, v7, Lcom/sonymobile/cinemapro/view/messagedialog/DialogId;->messageResourceID:I

    invoke-direct {p0, v7}, Lcom/sonymobile/cinemapro/view/messagedialog/MessageDialogBuilder;->isValid(I)Z

    move-result v7

    const/4 v8, 0x1

    const/4 v9, 0x0

    if-eqz v7, :cond_1

    .line 79
    iget-object v7, v2, Lcom/sonymobile/cinemapro/view/messagedialog/MessageDialogRequest;->mDialogId:Lcom/sonymobile/cinemapro/view/messagedialog/DialogId;

    iget v7, v7, Lcom/sonymobile/cinemapro/view/messagedialog/DialogId;->messageResourceID:I

    invoke-virtual {v5, v7}, Landroid/widget/TextView;->setText(I)V

    goto/16 :goto_0

    .line 80
    :cond_1
    iget-object v7, v2, Lcom/sonymobile/cinemapro/view/messagedialog/MessageDialogRequest;->mDialogId:Lcom/sonymobile/cinemapro/view/messagedialog/DialogId;

    sget-object v10, Lcom/sonymobile/cinemapro/view/messagedialog/DialogId;->SOFTWARE_LICENSE:Lcom/sonymobile/cinemapro/view/messagedialog/DialogId;

    if-ne v7, v10, :cond_2

    .line 81
    invoke-virtual {v5, v8}, Landroid/widget/TextView;->setAutoLinkMask(I)V

    .line 82
    invoke-static {}, Landroid/text/method/LinkMovementMethod;->getInstance()Landroid/text/method/MovementMethod;

    move-result-object v7

    invoke-virtual {v5, v7}, Landroid/widget/TextView;->setMovementMethod(Landroid/text/method/MovementMethod;)V

    .line 83
    const-string v7, "NOTICE"

    .line 84
    invoke-direct {p0, p1, v7}, Lcom/sonymobile/cinemapro/view/messagedialog/MessageDialogBuilder;->getSoftwareLicensesFromAssets(Landroid/content/Context;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v7

    iget-object v10, v2, Lcom/sonymobile/cinemapro/view/messagedialog/MessageDialogRequest;->mDialogId:Lcom/sonymobile/cinemapro/view/messagedialog/DialogId;

    .line 83
    invoke-direct {p0, p1, v7, v10}, Lcom/sonymobile/cinemapro/view/messagedialog/MessageDialogBuilder;->getLinkText(Landroid/content/Context;Ljava/lang/String;Lcom/sonymobile/cinemapro/view/messagedialog/DialogId;)Landroid/text/SpannableStringBuilder;

    move-result-object v7

    invoke-virtual {v5, v7}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    goto/16 :goto_0

    .line 86
    :cond_2
    iget-object v7, v2, Lcom/sonymobile/cinemapro/view/messagedialog/MessageDialogRequest;->mDialogId:Lcom/sonymobile/cinemapro/view/messagedialog/DialogId;

    sget-object v10, Lcom/sonymobile/cinemapro/view/messagedialog/DialogId;->PERSONAL_DATA:Lcom/sonymobile/cinemapro/view/messagedialog/DialogId;

    const-string v11, "\n"

    if-ne v7, v10, :cond_3

    .line 87
    new-instance v7, Ljava/lang/StringBuilder;

    invoke-direct {v7}, Ljava/lang/StringBuilder;-><init>()V

    .line 88
    invoke-virtual {p1}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object v10

    const v12, 0x7f100246

    invoke-virtual {v10, v12}, Landroid/content/res/Resources;->getString(I)Ljava/lang/String;

    move-result-object v10

    invoke-virtual {v7, v10}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 89
    invoke-virtual {v7, v11}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 90
    invoke-virtual {p1}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object v10

    const v11, 0x7f100212

    invoke-virtual {v10, v11}, Landroid/content/res/Resources;->getString(I)Ljava/lang/String;

    move-result-object v10

    invoke-virtual {v7, v10}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 91
    invoke-virtual {v7}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v7

    invoke-virtual {v5, v7}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    goto/16 :goto_0

    .line 92
    :cond_3
    iget-object v7, v2, Lcom/sonymobile/cinemapro/view/messagedialog/MessageDialogRequest;->mDialogId:Lcom/sonymobile/cinemapro/view/messagedialog/DialogId;

    sget-object v10, Lcom/sonymobile/cinemapro/view/messagedialog/DialogId;->ACCESSIBILITY:Lcom/sonymobile/cinemapro/view/messagedialog/DialogId;

    if-ne v7, v10, :cond_4

    .line 93
    invoke-virtual {v5, v8}, Landroid/widget/TextView;->setAutoLinkMask(I)V

    .line 94
    invoke-static {}, Landroid/text/method/LinkMovementMethod;->getInstance()Landroid/text/method/MovementMethod;

    move-result-object v7

    invoke-virtual {v5, v7}, Landroid/widget/TextView;->setMovementMethod(Landroid/text/method/MovementMethod;)V

    .line 95
    invoke-virtual {p1}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object v7

    .line 97
    invoke-virtual {p1}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object v10

    const v11, 0x7f1001fa

    invoke-virtual {v10, v11}, Landroid/content/res/Resources;->getString(I)Ljava/lang/String;

    move-result-object v10

    filled-new-array {v10}, [Ljava/lang/Object;

    move-result-object v10

    const v11, 0x7f1001f9

    .line 95
    invoke-virtual {v7, v11, v10}, Landroid/content/res/Resources;->getString(I[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v7

    iget-object v10, v2, Lcom/sonymobile/cinemapro/view/messagedialog/MessageDialogRequest;->mDialogId:Lcom/sonymobile/cinemapro/view/messagedialog/DialogId;

    invoke-direct {p0, p1, v7, v10}, Lcom/sonymobile/cinemapro/view/messagedialog/MessageDialogBuilder;->getLinkText(Landroid/content/Context;Ljava/lang/String;Lcom/sonymobile/cinemapro/view/messagedialog/DialogId;)Landroid/text/SpannableStringBuilder;

    move-result-object v7

    invoke-virtual {v5, v7}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 100
    invoke-virtual {p1}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object v7

    const v10, 0x7f07008c

    invoke-virtual {v7, v10}, Landroid/content/res/Resources;->getDimensionPixelSize(I)I

    move-result v7

    invoke-virtual {v5, v9, v7, v9, v9}, Landroid/widget/TextView;->setPadding(IIII)V

    goto :goto_0

    .line 102
    :cond_4
    iget-object v7, v2, Lcom/sonymobile/cinemapro/view/messagedialog/MessageDialogRequest;->mDialogId:Lcom/sonymobile/cinemapro/view/messagedialog/DialogId;

    sget-object v10, Lcom/sonymobile/cinemapro/view/messagedialog/DialogId;->MEMORY_RECALL_SETTING_SAVED_SUCCESSFUL:Lcom/sonymobile/cinemapro/view/messagedialog/DialogId;

    if-ne v7, v10, :cond_5

    .line 103
    invoke-virtual {p1}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object v7

    const v10, 0x7f100252

    iget-object v11, v2, Lcom/sonymobile/cinemapro/view/messagedialog/MessageDialogRequest;->mOptions:[Ljava/lang/Object;

    invoke-virtual {v7, v10, v11}, Landroid/content/res/Resources;->getString(I[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v7

    invoke-virtual {v5, v7}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    goto :goto_0

    .line 106
    :cond_5
    iget-object v7, v2, Lcom/sonymobile/cinemapro/view/messagedialog/MessageDialogRequest;->mDialogId:Lcom/sonymobile/cinemapro/view/messagedialog/DialogId;

    sget-object v10, Lcom/sonymobile/cinemapro/view/messagedialog/DialogId;->MEMORY_RECALL_SETTING_LOADED_SUCCESSFUL:Lcom/sonymobile/cinemapro/view/messagedialog/DialogId;

    if-ne v7, v10, :cond_6

    .line 107
    invoke-virtual {p1}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object v7

    const v10, 0x7f100251

    iget-object v11, v2, Lcom/sonymobile/cinemapro/view/messagedialog/MessageDialogRequest;->mOptions:[Ljava/lang/Object;

    invoke-virtual {v7, v10, v11}, Landroid/content/res/Resources;->getString(I[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v7

    invoke-virtual {v5, v7}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    goto :goto_0

    .line 110
    :cond_6
    iget-object v7, v2, Lcom/sonymobile/cinemapro/view/messagedialog/MessageDialogRequest;->mDialogId:Lcom/sonymobile/cinemapro/view/messagedialog/DialogId;

    sget-object v10, Lcom/sonymobile/cinemapro/view/messagedialog/DialogId;->ERROR_IN_USE_BY_SD_CARD:Lcom/sonymobile/cinemapro/view/messagedialog/DialogId;

    if-ne v7, v10, :cond_7

    .line 111
    new-instance v7, Ljava/lang/StringBuilder;

    invoke-direct {v7}, Ljava/lang/StringBuilder;-><init>()V

    .line 112
    invoke-virtual {p1}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object v10

    const v12, 0x7f10026f

    invoke-virtual {v10, v12}, Landroid/content/res/Resources;->getString(I)Ljava/lang/String;

    move-result-object v10

    invoke-virtual {v7, v10}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 114
    invoke-virtual {v7, v11}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 115
    invoke-virtual {p1}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object v10

    const v11, 0x7f100260

    invoke-virtual {v10, v11}, Landroid/content/res/Resources;->getString(I)Ljava/lang/String;

    move-result-object v10

    invoke-virtual {v7, v10}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 117
    invoke-virtual {v7}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v7

    invoke-virtual {v5, v7}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    :cond_7
    :goto_0
    const v5, 0x7f090129

    .line 120
    invoke-virtual {v4, v5}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v5

    check-cast v5, Landroid/widget/ImageView;

    .line 121
    iget-object v7, v2, Lcom/sonymobile/cinemapro/view/messagedialog/MessageDialogRequest;->mDialogId:Lcom/sonymobile/cinemapro/view/messagedialog/DialogId;

    iget v7, v7, Lcom/sonymobile/cinemapro/view/messagedialog/DialogId;->drawableResourceID:I

    const/4 v10, -0x1

    if-eq v7, v10, :cond_8

    .line 122
    invoke-virtual {v5, v9}, Landroid/widget/ImageView;->setVisibility(I)V

    .line 123
    iget-object v7, v2, Lcom/sonymobile/cinemapro/view/messagedialog/MessageDialogRequest;->mDialogId:Lcom/sonymobile/cinemapro/view/messagedialog/DialogId;

    iget v7, v7, Lcom/sonymobile/cinemapro/view/messagedialog/DialogId;->drawableResourceID:I

    invoke-virtual {p1, v7}, Landroid/content/Context;->getDrawable(I)Landroid/graphics/drawable/Drawable;

    move-result-object v7

    invoke-virtual {v5, v7}, Landroid/widget/ImageView;->setImageDrawable(Landroid/graphics/drawable/Drawable;)V

    :cond_8
    const v5, 0x7f0900fa

    .line 126
    invoke-virtual {v4, v5}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v5

    check-cast v5, Landroid/widget/TextView;

    .line 127
    iget-object v7, v2, Lcom/sonymobile/cinemapro/view/messagedialog/MessageDialogRequest;->mDialogId:Lcom/sonymobile/cinemapro/view/messagedialog/DialogId;

    sget-object v10, Lcom/sonymobile/cinemapro/view/messagedialog/DialogId;->ACCEPT_PRIVACY_POLICY:Lcom/sonymobile/cinemapro/view/messagedialog/DialogId;

    const/16 v11, 0x8

    if-eq v7, v10, :cond_a

    iget-object v7, v2, Lcom/sonymobile/cinemapro/view/messagedialog/MessageDialogRequest;->mDialogId:Lcom/sonymobile/cinemapro/view/messagedialog/DialogId;

    sget-object v10, Lcom/sonymobile/cinemapro/view/messagedialog/DialogId;->DECLINE_PRIVACY_POLICY:Lcom/sonymobile/cinemapro/view/messagedialog/DialogId;

    if-ne v7, v10, :cond_9

    goto :goto_1

    .line 135
    :cond_9
    invoke-virtual {v5, v11}, Landroid/widget/TextView;->setVisibility(I)V

    goto :goto_2

    .line 129
    :cond_a
    :goto_1
    invoke-static {}, Landroid/text/method/LinkMovementMethod;->getInstance()Landroid/text/method/MovementMethod;

    move-result-object v7

    invoke-virtual {v5, v7}, Landroid/widget/TextView;->setMovementMethod(Landroid/text/method/MovementMethod;)V

    .line 130
    invoke-virtual {v5, v9}, Landroid/widget/TextView;->setVisibility(I)V

    .line 131
    invoke-virtual {p1}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object v7

    const v10, 0x7f10025e

    .line 132
    invoke-virtual {v7, v10}, Landroid/content/res/Resources;->getString(I)Ljava/lang/String;

    move-result-object v7

    iget-object v10, v2, Lcom/sonymobile/cinemapro/view/messagedialog/MessageDialogRequest;->mDialogId:Lcom/sonymobile/cinemapro/view/messagedialog/DialogId;

    .line 131
    invoke-direct {p0, p1, v7, v10}, Lcom/sonymobile/cinemapro/view/messagedialog/MessageDialogBuilder;->getLinkText(Landroid/content/Context;Ljava/lang/String;Lcom/sonymobile/cinemapro/view/messagedialog/DialogId;)Landroid/text/SpannableStringBuilder;

    move-result-object v7

    invoke-virtual {v5, v7}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    :goto_2
    const v5, 0x7f0900a8

    .line 138
    invoke-virtual {v4, v5}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v5

    check-cast v5, Landroid/widget/CheckBox;

    .line 139
    iget-object v7, v2, Lcom/sonymobile/cinemapro/view/messagedialog/MessageDialogRequest;->mDialogId:Lcom/sonymobile/cinemapro/view/messagedialog/DialogId;

    iget-object v7, v7, Lcom/sonymobile/cinemapro/view/messagedialog/DialogId;->checkBoxKey:Lcom/sonymobile/cinemapro/setting/CinemaSettingKeys$Key;

    if-eqz v7, :cond_b

    .line 140
    invoke-virtual {v5, v9}, Landroid/widget/CheckBox;->setVisibility(I)V

    move-object/from16 v7, p7

    .line 141
    invoke-virtual {v5, v7}, Landroid/widget/CheckBox;->setOnCheckedChangeListener(Landroid/widget/CompoundButton$OnCheckedChangeListener;)V

    goto :goto_3

    .line 143
    :cond_b
    invoke-virtual {v5, v11}, Landroid/widget/CheckBox;->setVisibility(I)V

    .line 146
    :goto_3
    iget-object v5, v2, Lcom/sonymobile/cinemapro/view/messagedialog/MessageDialogRequest;->mDialogId:Lcom/sonymobile/cinemapro/view/messagedialog/DialogId;

    iget v5, v5, Lcom/sonymobile/cinemapro/view/messagedialog/DialogId;->positiveButtonResourceID:I

    invoke-direct {p0, v5}, Lcom/sonymobile/cinemapro/view/messagedialog/MessageDialogBuilder;->isValid(I)Z

    move-result v5

    if-eqz v5, :cond_c

    .line 147
    iget-object v5, v2, Lcom/sonymobile/cinemapro/view/messagedialog/MessageDialogRequest;->mDialogId:Lcom/sonymobile/cinemapro/view/messagedialog/DialogId;

    iget v5, v5, Lcom/sonymobile/cinemapro/view/messagedialog/DialogId;->positiveButtonResourceID:I

    move-object/from16 v7, p3

    invoke-virtual {v3, v5, v7}, Landroid/app/AlertDialog$Builder;->setPositiveButton(ILandroid/content/DialogInterface$OnClickListener;)Landroid/app/AlertDialog$Builder;

    goto :goto_4

    .line 150
    :cond_c
    invoke-virtual {v3, v6, v6}, Landroid/app/AlertDialog$Builder;->setPositiveButton(Ljava/lang/CharSequence;Landroid/content/DialogInterface$OnClickListener;)Landroid/app/AlertDialog$Builder;

    .line 153
    :goto_4
    iget-object v5, v2, Lcom/sonymobile/cinemapro/view/messagedialog/MessageDialogRequest;->mDialogId:Lcom/sonymobile/cinemapro/view/messagedialog/DialogId;

    iget v5, v5, Lcom/sonymobile/cinemapro/view/messagedialog/DialogId;->negativeButtonResourceID:I

    invoke-direct {p0, v5}, Lcom/sonymobile/cinemapro/view/messagedialog/MessageDialogBuilder;->isValid(I)Z

    move-result v5

    if-eqz v5, :cond_d

    .line 154
    iget-object v5, v2, Lcom/sonymobile/cinemapro/view/messagedialog/MessageDialogRequest;->mDialogId:Lcom/sonymobile/cinemapro/view/messagedialog/DialogId;

    iget v5, v5, Lcom/sonymobile/cinemapro/view/messagedialog/DialogId;->negativeButtonResourceID:I

    move-object/from16 v6, p4

    invoke-virtual {v3, v5, v6}, Landroid/app/AlertDialog$Builder;->setNegativeButton(ILandroid/content/DialogInterface$OnClickListener;)Landroid/app/AlertDialog$Builder;

    goto :goto_5

    .line 157
    :cond_d
    invoke-virtual {v3, v6, v6}, Landroid/app/AlertDialog$Builder;->setNegativeButton(Ljava/lang/CharSequence;Landroid/content/DialogInterface$OnClickListener;)Landroid/app/AlertDialog$Builder;

    .line 160
    :goto_5
    invoke-direct {p0, p1, v4, p2}, Lcom/sonymobile/cinemapro/view/messagedialog/MessageDialogBuilder;->adjustPadding(Landroid/content/Context;Landroid/view/View;Lcom/sonymobile/cinemapro/view/messagedialog/MessageDialogRequest;)Landroid/view/View;

    move-result-object v0

    invoke-virtual {v3, v0}, Landroid/app/AlertDialog$Builder;->setView(Landroid/view/View;)Landroid/app/AlertDialog$Builder;

    .line 161
    new-instance v0, Lcom/sonymobile/cinemapro/view/messagedialog/MessageDialogBuilder$KeyEventKiller;

    invoke-direct {v0}, Lcom/sonymobile/cinemapro/view/messagedialog/MessageDialogBuilder$KeyEventKiller;-><init>()V

    invoke-virtual {v3, v0}, Landroid/app/AlertDialog$Builder;->setOnKeyListener(Landroid/content/DialogInterface$OnKeyListener;)Landroid/app/AlertDialog$Builder;

    move-object/from16 v0, p5

    .line 162
    invoke-virtual {v3, v0}, Landroid/app/AlertDialog$Builder;->setOnCancelListener(Landroid/content/DialogInterface$OnCancelListener;)Landroid/app/AlertDialog$Builder;

    move-object/from16 v0, p6

    .line 163
    invoke-virtual {v3, v0}, Landroid/app/AlertDialog$Builder;->setOnDismissListener(Landroid/content/DialogInterface$OnDismissListener;)Landroid/app/AlertDialog$Builder;

    .line 165
    invoke-virtual {v3}, Landroid/app/AlertDialog$Builder;->create()Landroid/app/AlertDialog;

    move-result-object v0

    .line 166
    iget-object v1, v2, Lcom/sonymobile/cinemapro/view/messagedialog/MessageDialogRequest;->mDialogId:Lcom/sonymobile/cinemapro/view/messagedialog/DialogId;

    iget-object v1, v1, Lcom/sonymobile/cinemapro/view/messagedialog/DialogId;->isCancelableOnTouchOutside:Lcom/sonymobile/cinemapro/view/messagedialog/Cancelable;

    sget-object v3, Lcom/sonymobile/cinemapro/view/messagedialog/Cancelable;->USE_DEFAULT:Lcom/sonymobile/cinemapro/view/messagedialog/Cancelable;

    if-eq v1, v3, :cond_f

    .line 167
    iget-object v1, v2, Lcom/sonymobile/cinemapro/view/messagedialog/MessageDialogRequest;->mDialogId:Lcom/sonymobile/cinemapro/view/messagedialog/DialogId;

    iget-object v1, v1, Lcom/sonymobile/cinemapro/view/messagedialog/DialogId;->isCancelableOnTouchOutside:Lcom/sonymobile/cinemapro/view/messagedialog/Cancelable;

    sget-object v2, Lcom/sonymobile/cinemapro/view/messagedialog/Cancelable;->TRUE:Lcom/sonymobile/cinemapro/view/messagedialog/Cancelable;

    if-ne v1, v2, :cond_e

    goto :goto_6

    :cond_e
    move v8, v9

    :goto_6
    invoke-virtual {v0, v8}, Landroid/app/AlertDialog;->setCanceledOnTouchOutside(Z)V

    :cond_f
    return-object v0
.end method
