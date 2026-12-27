.class Lcom/sonymobile/cinemapro/CtaDataConsentActivity$OnClickNegativeListener;
.super Ljava/lang/Object;
.source "CtaDataConsentActivity.java"

# interfaces
.implements Landroid/content/DialogInterface$OnClickListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/sonymobile/cinemapro/CtaDataConsentActivity;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x2
    name = "OnClickNegativeListener"
.end annotation


# instance fields
.field private mDialogId:Lcom/sonymobile/cinemapro/CtaDataConsentActivity$DialogId;

.field final synthetic this$0:Lcom/sonymobile/cinemapro/CtaDataConsentActivity;


# direct methods
.method public constructor <init>(Lcom/sonymobile/cinemapro/CtaDataConsentActivity;Lcom/sonymobile/cinemapro/CtaDataConsentActivity$DialogId;)V
    .locals 0

    .line 310
    iput-object p1, p0, Lcom/sonymobile/cinemapro/CtaDataConsentActivity$OnClickNegativeListener;->this$0:Lcom/sonymobile/cinemapro/CtaDataConsentActivity;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 311
    iput-object p2, p0, Lcom/sonymobile/cinemapro/CtaDataConsentActivity$OnClickNegativeListener;->mDialogId:Lcom/sonymobile/cinemapro/CtaDataConsentActivity$DialogId;

    return-void
.end method


# virtual methods
.method public onClick(Landroid/content/DialogInterface;I)V
    .locals 0

    .line 316
    sget-object p1, Lcom/sonymobile/cinemapro/CtaDataConsentActivity$2;->$SwitchMap$com$sonymobile$cinemapro$CtaDataConsentActivity$DialogId:[I

    iget-object p2, p0, Lcom/sonymobile/cinemapro/CtaDataConsentActivity$OnClickNegativeListener;->mDialogId:Lcom/sonymobile/cinemapro/CtaDataConsentActivity$DialogId;

    invoke-virtual {p2}, Lcom/sonymobile/cinemapro/CtaDataConsentActivity$DialogId;->ordinal()I

    move-result p2

    aget p1, p1, p2

    const/4 p2, 0x2

    if-eq p1, p2, :cond_1

    const/4 p2, 0x3

    if-eq p1, p2, :cond_0

    goto :goto_0

    .line 321
    :cond_0
    iget-object p0, p0, Lcom/sonymobile/cinemapro/CtaDataConsentActivity$OnClickNegativeListener;->this$0:Lcom/sonymobile/cinemapro/CtaDataConsentActivity;

    const/4 p1, 0x0

    invoke-static {p0, p1}, Lcom/sonymobile/cinemapro/CtaDataConsentActivity;->-$$Nest$msetupCompleted(Lcom/sonymobile/cinemapro/CtaDataConsentActivity;Z)V

    goto :goto_0

    .line 318
    :cond_1
    iget-object p0, p0, Lcom/sonymobile/cinemapro/CtaDataConsentActivity$OnClickNegativeListener;->this$0:Lcom/sonymobile/cinemapro/CtaDataConsentActivity;

    invoke-virtual {p0}, Lcom/sonymobile/cinemapro/CtaDataConsentActivity;->finish()V

    :goto_0
    return-void
.end method
