.class public Lcom/sonymobile/album/cinema/common/dialog/ProgressDialogHelper;
.super Ljava/lang/Object;
.source "ProgressDialogHelper.java"


# static fields
.field private static final CANCELABLE_WITH_BACK_KEY:Z = false


# instance fields
.field private final mActivity:Landroid/app/Activity;

.field private mProgressDialog:Landroid/app/ProgressDialog;


# direct methods
.method static bridge synthetic -$$Nest$fgetmProgressDialog(Lcom/sonymobile/album/cinema/common/dialog/ProgressDialogHelper;)Landroid/app/ProgressDialog;
    .locals 0

    iget-object p0, p0, Lcom/sonymobile/album/cinema/common/dialog/ProgressDialogHelper;->mProgressDialog:Landroid/app/ProgressDialog;

    return-object p0
.end method

.method static bridge synthetic -$$Nest$fputmProgressDialog(Lcom/sonymobile/album/cinema/common/dialog/ProgressDialogHelper;Landroid/app/ProgressDialog;)V
    .locals 0

    iput-object p1, p0, Lcom/sonymobile/album/cinema/common/dialog/ProgressDialogHelper;->mProgressDialog:Landroid/app/ProgressDialog;

    return-void
.end method

.method public constructor <init>(Landroid/app/Activity;)V
    .locals 0

    .line 24
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 25
    iput-object p1, p0, Lcom/sonymobile/album/cinema/common/dialog/ProgressDialogHelper;->mActivity:Landroid/app/Activity;

    return-void
.end method

.method private show(IIIZLandroid/content/DialogInterface$OnClickListener;ZILjava/lang/String;)V
    .locals 9

    move-object v0, p0

    move v1, p1

    move v2, p2

    move/from16 v3, p7

    const/4 v4, 0x0

    if-lez v1, :cond_0

    .line 73
    iget-object v5, v0, Lcom/sonymobile/album/cinema/common/dialog/ProgressDialogHelper;->mActivity:Landroid/app/Activity;

    invoke-virtual {v5, p1}, Landroid/app/Activity;->getString(I)Ljava/lang/String;

    move-result-object v1

    goto :goto_0

    :cond_0
    move-object v1, v4

    :goto_0
    if-lez v2, :cond_1

    .line 78
    iget-object v5, v0, Lcom/sonymobile/album/cinema/common/dialog/ProgressDialogHelper;->mActivity:Landroid/app/Activity;

    invoke-virtual {v5, p2}, Landroid/app/Activity;->getString(I)Ljava/lang/String;

    move-result-object v2

    goto :goto_1

    :cond_1
    move-object v2, v4

    :goto_1
    if-lez v3, :cond_2

    .line 83
    iget-object v4, v0, Lcom/sonymobile/album/cinema/common/dialog/ProgressDialogHelper;->mActivity:Landroid/app/Activity;

    invoke-virtual {v4, v3}, Landroid/app/Activity;->getString(I)Ljava/lang/String;

    move-result-object v3

    move-object v7, v3

    goto :goto_2

    :cond_2
    move-object v7, v4

    :goto_2
    move-object v0, p0

    move v3, p3

    move v4, p4

    move-object v5, p5

    move v6, p6

    move-object/from16 v8, p8

    .line 86
    invoke-direct/range {v0 .. v8}, Lcom/sonymobile/album/cinema/common/dialog/ProgressDialogHelper;->show(Ljava/lang/String;Ljava/lang/String;IZLandroid/content/DialogInterface$OnClickListener;ZLjava/lang/String;Ljava/lang/String;)V

    return-void
.end method

.method private show(Ljava/lang/String;Ljava/lang/String;IZLandroid/content/DialogInterface$OnClickListener;ZLjava/lang/String;Ljava/lang/String;)V
    .locals 2

    .line 102
    iget-object v0, p0, Lcom/sonymobile/album/cinema/common/dialog/ProgressDialogHelper;->mProgressDialog:Landroid/app/ProgressDialog;

    if-eqz v0, :cond_0

    .line 103
    invoke-virtual {v0}, Landroid/app/ProgressDialog;->cancel()V

    .line 106
    :cond_0
    new-instance v0, Landroid/app/ProgressDialog;

    iget-object v1, p0, Lcom/sonymobile/album/cinema/common/dialog/ProgressDialogHelper;->mActivity:Landroid/app/Activity;

    invoke-direct {v0, v1}, Landroid/app/ProgressDialog;-><init>(Landroid/content/Context;)V

    iput-object v0, p0, Lcom/sonymobile/album/cinema/common/dialog/ProgressDialogHelper;->mProgressDialog:Landroid/app/ProgressDialog;

    .line 107
    invoke-virtual {v0, p6}, Landroid/app/ProgressDialog;->setIndeterminate(Z)V

    .line 108
    iget-object p6, p0, Lcom/sonymobile/album/cinema/common/dialog/ProgressDialogHelper;->mProgressDialog:Landroid/app/ProgressDialog;

    invoke-virtual {p6, p4}, Landroid/app/ProgressDialog;->setCancelable(Z)V

    const/4 p4, 0x0

    if-eqz p8, :cond_1

    .line 110
    iget-object p6, p0, Lcom/sonymobile/album/cinema/common/dialog/ProgressDialogHelper;->mProgressDialog:Landroid/app/ProgressDialog;

    invoke-virtual {p6, p4}, Landroid/app/ProgressDialog;->setProgressPercentFormat(Ljava/text/NumberFormat;)V

    .line 111
    iget-object p4, p0, Lcom/sonymobile/album/cinema/common/dialog/ProgressDialogHelper;->mProgressDialog:Landroid/app/ProgressDialog;

    invoke-virtual {p4, p8}, Landroid/app/ProgressDialog;->setProgressNumberFormat(Ljava/lang/String;)V

    goto :goto_0

    .line 114
    :cond_1
    iget-object p6, p0, Lcom/sonymobile/album/cinema/common/dialog/ProgressDialogHelper;->mProgressDialog:Landroid/app/ProgressDialog;

    invoke-virtual {p6, p4}, Landroid/app/ProgressDialog;->setProgressNumberFormat(Ljava/lang/String;)V

    .line 116
    :goto_0
    iget-object p4, p0, Lcom/sonymobile/album/cinema/common/dialog/ProgressDialogHelper;->mProgressDialog:Landroid/app/ProgressDialog;

    new-instance p6, Lcom/sonymobile/album/cinema/common/dialog/ProgressDialogHelper$1;

    invoke-direct {p6, p0}, Lcom/sonymobile/album/cinema/common/dialog/ProgressDialogHelper$1;-><init>(Lcom/sonymobile/album/cinema/common/dialog/ProgressDialogHelper;)V

    invoke-virtual {p4, p6}, Landroid/app/ProgressDialog;->setOnCancelListener(Landroid/content/DialogInterface$OnCancelListener;)V

    if-eqz p1, :cond_2

    .line 127
    iget-object p4, p0, Lcom/sonymobile/album/cinema/common/dialog/ProgressDialogHelper;->mProgressDialog:Landroid/app/ProgressDialog;

    invoke-virtual {p4, p1}, Landroid/app/ProgressDialog;->setTitle(Ljava/lang/CharSequence;)V

    :cond_2
    if-eqz p2, :cond_3

    .line 131
    iget-object p1, p0, Lcom/sonymobile/album/cinema/common/dialog/ProgressDialogHelper;->mProgressDialog:Landroid/app/ProgressDialog;

    invoke-virtual {p1, p2}, Landroid/app/ProgressDialog;->setMessage(Ljava/lang/CharSequence;)V

    .line 134
    :cond_3
    iget-object p1, p0, Lcom/sonymobile/album/cinema/common/dialog/ProgressDialogHelper;->mProgressDialog:Landroid/app/ProgressDialog;

    invoke-virtual {p1, p3}, Landroid/app/ProgressDialog;->setProgressStyle(I)V

    if-eqz p5, :cond_4

    .line 137
    iget-object p1, p0, Lcom/sonymobile/album/cinema/common/dialog/ProgressDialogHelper;->mProgressDialog:Landroid/app/ProgressDialog;

    const/4 p2, -0x2

    invoke-virtual {p1, p2, p7, p5}, Landroid/app/ProgressDialog;->setButton(ILjava/lang/CharSequence;Landroid/content/DialogInterface$OnClickListener;)V

    .line 140
    :cond_4
    iget-object p0, p0, Lcom/sonymobile/album/cinema/common/dialog/ProgressDialogHelper;->mProgressDialog:Landroid/app/ProgressDialog;

    invoke-virtual {p0}, Landroid/app/ProgressDialog;->show()V

    return-void
.end method


# virtual methods
.method public dismiss()V
    .locals 0

    .line 59
    iget-object p0, p0, Lcom/sonymobile/album/cinema/common/dialog/ProgressDialogHelper;->mProgressDialog:Landroid/app/ProgressDialog;

    if-eqz p0, :cond_0

    .line 60
    invoke-virtual {p0}, Landroid/app/ProgressDialog;->dismiss()V

    :cond_0
    return-void
.end method

.method public isShowing()Z
    .locals 0

    .line 92
    iget-object p0, p0, Lcom/sonymobile/album/cinema/common/dialog/ProgressDialogHelper;->mProgressDialog:Landroid/app/ProgressDialog;

    if-nez p0, :cond_0

    const/4 p0, 0x0

    return p0

    .line 96
    :cond_0
    invoke-virtual {p0}, Landroid/app/ProgressDialog;->isShowing()Z

    move-result p0

    return p0
.end method

.method public release()V
    .locals 1

    const/4 v0, 0x0

    .line 65
    iput-object v0, p0, Lcom/sonymobile/album/cinema/common/dialog/ProgressDialogHelper;->mProgressDialog:Landroid/app/ProgressDialog;

    return-void
.end method

.method public setProgress(II)V
    .locals 1

    .line 40
    iget-object v0, p0, Lcom/sonymobile/album/cinema/common/dialog/ProgressDialogHelper;->mProgressDialog:Landroid/app/ProgressDialog;

    if-nez v0, :cond_0

    return-void

    .line 43
    :cond_0
    invoke-virtual {v0, p2}, Landroid/app/ProgressDialog;->setMax(I)V

    .line 44
    iget-object v0, p0, Lcom/sonymobile/album/cinema/common/dialog/ProgressDialogHelper;->mProgressDialog:Landroid/app/ProgressDialog;

    invoke-virtual {v0, p1}, Landroid/app/ProgressDialog;->setProgress(I)V

    if-gtz p2, :cond_1

    .line 46
    iget-object p0, p0, Lcom/sonymobile/album/cinema/common/dialog/ProgressDialogHelper;->mProgressDialog:Landroid/app/ProgressDialog;

    const/4 p1, 0x1

    invoke-virtual {p0, p1}, Landroid/app/ProgressDialog;->setIndeterminate(Z)V

    goto :goto_0

    .line 48
    :cond_1
    iget-object p0, p0, Lcom/sonymobile/album/cinema/common/dialog/ProgressDialogHelper;->mProgressDialog:Landroid/app/ProgressDialog;

    const/4 p1, 0x0

    invoke-virtual {p0, p1}, Landroid/app/ProgressDialog;->setIndeterminate(Z)V

    :goto_0
    return-void
.end method

.method public show()V
    .locals 0

    .line 53
    iget-object p0, p0, Lcom/sonymobile/album/cinema/common/dialog/ProgressDialogHelper;->mProgressDialog:Landroid/app/ProgressDialog;

    if-eqz p0, :cond_0

    .line 54
    invoke-virtual {p0}, Landroid/app/ProgressDialog;->show()V

    :cond_0
    return-void
.end method

.method public showWithHorizontalBar(I)V
    .locals 9

    const/high16 v7, 0x1040000

    const/4 v8, 0x0

    const/4 v1, 0x0

    const/4 v3, 0x1

    const/4 v4, 0x0

    const/4 v5, 0x0

    const/4 v6, 0x0

    move-object v0, p0

    move v2, p1

    .line 29
    invoke-direct/range {v0 .. v8}, Lcom/sonymobile/album/cinema/common/dialog/ProgressDialogHelper;->show(IIIZLandroid/content/DialogInterface$OnClickListener;ZILjava/lang/String;)V

    return-void
.end method

.method public showWithHorizontalBar(ILandroid/content/DialogInterface$OnClickListener;ZILjava/lang/String;)V
    .locals 9

    const/4 v3, 0x1

    const/4 v4, 0x0

    const/4 v1, 0x0

    move-object v0, p0

    move v2, p1

    move-object v5, p2

    move v6, p3

    move v7, p4

    move-object v8, p5

    .line 35
    invoke-direct/range {v0 .. v8}, Lcom/sonymobile/album/cinema/common/dialog/ProgressDialogHelper;->show(IIIZLandroid/content/DialogInterface$OnClickListener;ZILjava/lang/String;)V

    return-void
.end method
