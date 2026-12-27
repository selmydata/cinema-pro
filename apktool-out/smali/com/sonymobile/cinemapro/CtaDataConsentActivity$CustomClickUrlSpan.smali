.class Lcom/sonymobile/cinemapro/CtaDataConsentActivity$CustomClickUrlSpan;
.super Landroid/text/style/ClickableSpan;
.source "CtaDataConsentActivity.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/sonymobile/cinemapro/CtaDataConsentActivity;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x2
    name = "CustomClickUrlSpan"
.end annotation


# instance fields
.field private mUrl:Ljava/lang/String;

.field final synthetic this$0:Lcom/sonymobile/cinemapro/CtaDataConsentActivity;


# direct methods
.method public constructor <init>(Lcom/sonymobile/cinemapro/CtaDataConsentActivity;Ljava/lang/String;)V
    .locals 0

    .line 255
    iput-object p1, p0, Lcom/sonymobile/cinemapro/CtaDataConsentActivity$CustomClickUrlSpan;->this$0:Lcom/sonymobile/cinemapro/CtaDataConsentActivity;

    invoke-direct {p0}, Landroid/text/style/ClickableSpan;-><init>()V

    .line 256
    iput-object p2, p0, Lcom/sonymobile/cinemapro/CtaDataConsentActivity$CustomClickUrlSpan;->mUrl:Ljava/lang/String;

    return-void
.end method


# virtual methods
.method public onClick(Landroid/view/View;)V
    .locals 1

    .line 261
    iget-object p1, p0, Lcom/sonymobile/cinemapro/CtaDataConsentActivity$CustomClickUrlSpan;->mUrl:Ljava/lang/String;

    if-nez p1, :cond_0

    return-void

    .line 264
    :cond_0
    const-string v0, "personal-data"

    invoke-virtual {p1, v0}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result p1

    if-eqz p1, :cond_1

    .line 265
    iget-object p0, p0, Lcom/sonymobile/cinemapro/CtaDataConsentActivity$CustomClickUrlSpan;->this$0:Lcom/sonymobile/cinemapro/CtaDataConsentActivity;

    sget-object p1, Lcom/sonymobile/cinemapro/CtaDataConsentActivity$DialogId;->CTA_PERSONAL_DATA:Lcom/sonymobile/cinemapro/CtaDataConsentActivity$DialogId;

    invoke-static {p0, p1}, Lcom/sonymobile/cinemapro/CtaDataConsentActivity;->-$$Nest$mshowConsentDialog(Lcom/sonymobile/cinemapro/CtaDataConsentActivity;Lcom/sonymobile/cinemapro/CtaDataConsentActivity$DialogId;)V

    goto :goto_0

    .line 267
    :cond_1
    new-instance p1, Landroid/content/Intent;

    const-string v0, "android.intent.action.VIEW"

    invoke-direct {p1, v0}, Landroid/content/Intent;-><init>(Ljava/lang/String;)V

    .line 268
    iget-object v0, p0, Lcom/sonymobile/cinemapro/CtaDataConsentActivity$CustomClickUrlSpan;->mUrl:Ljava/lang/String;

    invoke-static {v0}, Landroid/net/Uri;->parse(Ljava/lang/String;)Landroid/net/Uri;

    move-result-object v0

    invoke-virtual {p1, v0}, Landroid/content/Intent;->setData(Landroid/net/Uri;)Landroid/content/Intent;

    .line 270
    :try_start_0
    iget-object p0, p0, Lcom/sonymobile/cinemapro/CtaDataConsentActivity$CustomClickUrlSpan;->this$0:Lcom/sonymobile/cinemapro/CtaDataConsentActivity;

    invoke-virtual {p0, p1}, Lcom/sonymobile/cinemapro/CtaDataConsentActivity;->startActivity(Landroid/content/Intent;)V
    :try_end_0
    .catch Landroid/content/ActivityNotFoundException; {:try_start_0 .. :try_end_0} :catch_0

    :catch_0
    :goto_0
    return-void
.end method
