.class Lcom/sonymobile/cinemapro/CtaDataConsentActivity$1;
.super Ljava/lang/Object;
.source "CtaDataConsentActivity.java"

# interfaces
.implements Landroid/content/DialogInterface$OnKeyListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/sonymobile/cinemapro/CtaDataConsentActivity;->showConsentDialog(Lcom/sonymobile/cinemapro/CtaDataConsentActivity$DialogId;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lcom/sonymobile/cinemapro/CtaDataConsentActivity;


# direct methods
.method constructor <init>(Lcom/sonymobile/cinemapro/CtaDataConsentActivity;)V
    .locals 0

    .line 160
    iput-object p1, p0, Lcom/sonymobile/cinemapro/CtaDataConsentActivity$1;->this$0:Lcom/sonymobile/cinemapro/CtaDataConsentActivity;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onKey(Landroid/content/DialogInterface;ILandroid/view/KeyEvent;)Z
    .locals 0

    .line 163
    invoke-static {p2}, Lcom/sonymobile/cinemapro/keytranslator/KeyEventTranslator;->translateKeyCode(I)Lcom/sonymobile/cinemapro/keytranslator/KeyEventTranslator$TranslatedKeyCode;

    move-result-object p0

    .line 164
    sget-object p1, Lcom/sonymobile/cinemapro/CtaDataConsentActivity$2;->$SwitchMap$com$sonymobile$cinemapro$keytranslator$KeyEventTranslator$TranslatedKeyCode:[I

    invoke-virtual {p0}, Lcom/sonymobile/cinemapro/keytranslator/KeyEventTranslator$TranslatedKeyCode;->ordinal()I

    move-result p0

    aget p0, p1, p0

    packed-switch p0, :pswitch_data_0

    const/4 p0, 0x0

    return p0

    :pswitch_0
    const/4 p0, 0x1

    return p0

    nop

    :pswitch_data_0
    .packed-switch 0x1
        :pswitch_0
        :pswitch_0
        :pswitch_0
        :pswitch_0
        :pswitch_0
        :pswitch_0
        :pswitch_0
        :pswitch_0
        :pswitch_0
    .end packed-switch
.end method
