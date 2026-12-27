.class Lcom/sonymobile/cinemapro/view/messagedialog/MessageDialogBuilder$CustomClickUrlSpan;
.super Landroid/text/style/ClickableSpan;
.source "MessageDialogBuilder.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/sonymobile/cinemapro/view/messagedialog/MessageDialogBuilder;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x2
    name = "CustomClickUrlSpan"
.end annotation


# instance fields
.field private mContext:Landroid/content/Context;

.field private mDialogId:Lcom/sonymobile/cinemapro/view/messagedialog/DialogId;

.field private mUrl:Ljava/lang/String;

.field final synthetic this$0:Lcom/sonymobile/cinemapro/view/messagedialog/MessageDialogBuilder;


# direct methods
.method public constructor <init>(Lcom/sonymobile/cinemapro/view/messagedialog/MessageDialogBuilder;Landroid/content/Context;Ljava/lang/String;Lcom/sonymobile/cinemapro/view/messagedialog/DialogId;)V
    .locals 0

    .line 253
    iput-object p1, p0, Lcom/sonymobile/cinemapro/view/messagedialog/MessageDialogBuilder$CustomClickUrlSpan;->this$0:Lcom/sonymobile/cinemapro/view/messagedialog/MessageDialogBuilder;

    invoke-direct {p0}, Landroid/text/style/ClickableSpan;-><init>()V

    .line 254
    iput-object p3, p0, Lcom/sonymobile/cinemapro/view/messagedialog/MessageDialogBuilder$CustomClickUrlSpan;->mUrl:Ljava/lang/String;

    .line 255
    iput-object p2, p0, Lcom/sonymobile/cinemapro/view/messagedialog/MessageDialogBuilder$CustomClickUrlSpan;->mContext:Landroid/content/Context;

    .line 256
    iput-object p4, p0, Lcom/sonymobile/cinemapro/view/messagedialog/MessageDialogBuilder$CustomClickUrlSpan;->mDialogId:Lcom/sonymobile/cinemapro/view/messagedialog/DialogId;

    return-void
.end method


# virtual methods
.method public onClick(Landroid/view/View;)V
    .locals 1

    .line 261
    iget-object p1, p0, Lcom/sonymobile/cinemapro/view/messagedialog/MessageDialogBuilder$CustomClickUrlSpan;->mUrl:Ljava/lang/String;

    if-nez p1, :cond_0

    return-void

    .line 264
    :cond_0
    const-string v0, "personal-data"

    invoke-virtual {p1, v0}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result p1

    if-eqz p1, :cond_1

    .line 265
    iget-object p1, p0, Lcom/sonymobile/cinemapro/view/messagedialog/MessageDialogBuilder$CustomClickUrlSpan;->mContext:Landroid/content/Context;

    instance-of v0, p1, Lcom/sonymobile/cinemapro/CinemaProActivity;

    if-eqz v0, :cond_2

    .line 266
    check-cast p1, Lcom/sonymobile/cinemapro/CinemaProActivity;

    .line 267
    iget-object p0, p0, Lcom/sonymobile/cinemapro/view/messagedialog/MessageDialogBuilder$CustomClickUrlSpan;->mDialogId:Lcom/sonymobile/cinemapro/view/messagedialog/DialogId;

    invoke-virtual {p1, p0}, Lcom/sonymobile/cinemapro/CinemaProActivity;->requestDismissDialog(Lcom/sonymobile/cinemapro/view/messagedialog/DialogId;)V

    .line 268
    sget-object p0, Lcom/sonymobile/cinemapro/view/messagedialog/DialogId;->PERSONAL_DATA:Lcom/sonymobile/cinemapro/view/messagedialog/DialogId;

    invoke-virtual {p1, p0}, Lcom/sonymobile/cinemapro/CinemaProActivity;->requestShowDialog(Lcom/sonymobile/cinemapro/view/messagedialog/DialogId;)V

    goto :goto_0

    .line 271
    :cond_1
    new-instance p1, Landroid/content/Intent;

    const-string v0, "android.intent.action.VIEW"

    invoke-direct {p1, v0}, Landroid/content/Intent;-><init>(Ljava/lang/String;)V

    .line 272
    iget-object v0, p0, Lcom/sonymobile/cinemapro/view/messagedialog/MessageDialogBuilder$CustomClickUrlSpan;->mUrl:Ljava/lang/String;

    invoke-static {v0}, Landroid/net/Uri;->parse(Ljava/lang/String;)Landroid/net/Uri;

    move-result-object v0

    invoke-virtual {p1, v0}, Landroid/content/Intent;->setData(Landroid/net/Uri;)Landroid/content/Intent;

    .line 278
    :try_start_0
    iget-object v0, p0, Lcom/sonymobile/cinemapro/view/messagedialog/MessageDialogBuilder$CustomClickUrlSpan;->mContext:Landroid/content/Context;

    invoke-virtual {v0, p1}, Landroid/content/Context;->startActivity(Landroid/content/Intent;)V
    :try_end_0
    .catch Landroid/content/ActivityNotFoundException; {:try_start_0 .. :try_end_0} :catch_0

    .line 282
    iget-object p1, p0, Lcom/sonymobile/cinemapro/view/messagedialog/MessageDialogBuilder$CustomClickUrlSpan;->mContext:Landroid/content/Context;

    instance-of v0, p1, Lcom/sonymobile/cinemapro/CinemaProActivity;

    if-eqz v0, :cond_2

    .line 283
    check-cast p1, Lcom/sonymobile/cinemapro/CinemaProActivity;

    .line 284
    iget-object p0, p0, Lcom/sonymobile/cinemapro/view/messagedialog/MessageDialogBuilder$CustomClickUrlSpan;->mDialogId:Lcom/sonymobile/cinemapro/view/messagedialog/DialogId;

    invoke-virtual {p1, p0}, Lcom/sonymobile/cinemapro/CinemaProActivity;->requestDismissDialog(Lcom/sonymobile/cinemapro/view/messagedialog/DialogId;)V

    :catch_0
    :cond_2
    :goto_0
    return-void
.end method
