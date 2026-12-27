.class public Lcom/sonymobile/cinemapro/CtaDataConsentActivity;
.super Landroidx/appcompat/app/AppCompatActivity;
.source "CtaDataConsentActivity.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/sonymobile/cinemapro/CtaDataConsentActivity$DialogId;,
        Lcom/sonymobile/cinemapro/CtaDataConsentActivity$PermissionAdapter;,
        Lcom/sonymobile/cinemapro/CtaDataConsentActivity$OnClickPositiveListener;,
        Lcom/sonymobile/cinemapro/CtaDataConsentActivity$OnClickNegativeListener;,
        Lcom/sonymobile/cinemapro/CtaDataConsentActivity$CustomClickUrlSpan;,
        Lcom/sonymobile/cinemapro/CtaDataConsentActivity$PermissionGroup;
    }
.end annotation


# instance fields
.field private mDialog:Landroid/app/AlertDialog;


# direct methods
.method static bridge synthetic -$$Nest$msetupCompleted(Lcom/sonymobile/cinemapro/CtaDataConsentActivity;Z)V
    .locals 0

    invoke-direct {p0, p1}, Lcom/sonymobile/cinemapro/CtaDataConsentActivity;->setupCompleted(Z)V

    return-void
.end method

.method static bridge synthetic -$$Nest$mshowConsentDialog(Lcom/sonymobile/cinemapro/CtaDataConsentActivity;Lcom/sonymobile/cinemapro/CtaDataConsentActivity$DialogId;)V
    .locals 0

    invoke-direct {p0, p1}, Lcom/sonymobile/cinemapro/CtaDataConsentActivity;->showConsentDialog(Lcom/sonymobile/cinemapro/CtaDataConsentActivity$DialogId;)V

    return-void
.end method

.method public constructor <init>()V
    .locals 1

    .line 47
    invoke-direct {p0}, Landroidx/appcompat/app/AppCompatActivity;-><init>()V

    const/4 v0, 0x0

    .line 49
    iput-object v0, p0, Lcom/sonymobile/cinemapro/CtaDataConsentActivity;->mDialog:Landroid/app/AlertDialog;

    return-void
.end method

.method private dismissDialog()V
    .locals 1

    .line 192
    iget-object v0, p0, Lcom/sonymobile/cinemapro/CtaDataConsentActivity;->mDialog:Landroid/app/AlertDialog;

    if-eqz v0, :cond_0

    invoke-virtual {v0}, Landroid/app/AlertDialog;->isShowing()Z

    move-result v0

    if-eqz v0, :cond_0

    .line 193
    iget-object v0, p0, Lcom/sonymobile/cinemapro/CtaDataConsentActivity;->mDialog:Landroid/app/AlertDialog;

    invoke-virtual {v0}, Landroid/app/AlertDialog;->dismiss()V

    const/4 v0, 0x0

    .line 194
    iput-object v0, p0, Lcom/sonymobile/cinemapro/CtaDataConsentActivity;->mDialog:Landroid/app/AlertDialog;

    :cond_0
    return-void
.end method

.method private getLinkText(Ljava/lang/String;)Landroid/text/SpannableStringBuilder;
    .locals 7

    .line 222
    invoke-static {p1}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v0

    if-nez v0, :cond_2

    const/16 v0, 0x3f

    .line 223
    invoke-static {p1, v0}, Landroid/text/Html;->fromHtml(Ljava/lang/String;I)Landroid/text/Spanned;

    move-result-object v0

    .line 224
    instance-of v1, v0, Landroid/text/SpannableStringBuilder;

    if-eqz v1, :cond_2

    .line 225
    check-cast v0, Landroid/text/SpannableStringBuilder;

    .line 228
    invoke-virtual {v0}, Landroid/text/SpannableStringBuilder;->length()I

    move-result p1

    const-class v1, Landroid/text/style/URLSpan;

    const/4 v2, 0x0

    .line 227
    invoke-virtual {v0, v2, p1, v1}, Landroid/text/SpannableStringBuilder;->getSpans(IILjava/lang/Class;)[Ljava/lang/Object;

    move-result-object p1

    if-eqz p1, :cond_1

    .line 229
    array-length v1, p1

    if-eqz v1, :cond_1

    .line 230
    array-length v1, p1

    :goto_0
    if-ge v2, v1, :cond_1

    aget-object v3, p1, v2

    .line 231
    invoke-virtual {v0, v3}, Landroid/text/SpannableStringBuilder;->getSpanStart(Ljava/lang/Object;)I

    move-result v4

    .line 232
    invoke-virtual {v0, v3}, Landroid/text/SpannableStringBuilder;->getSpanEnd(Ljava/lang/Object;)I

    move-result v5

    .line 233
    instance-of v6, v3, Landroid/text/style/URLSpan;

    if-eqz v6, :cond_0

    .line 234
    move-object v6, v3

    check-cast v6, Landroid/text/style/URLSpan;

    .line 235
    invoke-virtual {v6}, Landroid/text/style/URLSpan;->getURL()Ljava/lang/String;

    move-result-object v6

    .line 236
    invoke-virtual {v0, v3}, Landroid/text/SpannableStringBuilder;->removeSpan(Ljava/lang/Object;)V

    .line 237
    new-instance v3, Lcom/sonymobile/cinemapro/CtaDataConsentActivity$CustomClickUrlSpan;

    invoke-direct {v3, p0, v6}, Lcom/sonymobile/cinemapro/CtaDataConsentActivity$CustomClickUrlSpan;-><init>(Lcom/sonymobile/cinemapro/CtaDataConsentActivity;Ljava/lang/String;)V

    const/16 v6, 0x11

    invoke-virtual {v0, v3, v4, v5, v6}, Landroid/text/SpannableStringBuilder;->setSpan(Ljava/lang/Object;III)V

    :cond_0
    add-int/lit8 v2, v2, 0x1

    goto :goto_0

    :cond_1
    return-object v0

    .line 245
    :cond_2
    new-instance p0, Landroid/text/SpannableStringBuilder;

    invoke-direct {p0, p1}, Landroid/text/SpannableStringBuilder;-><init>(Ljava/lang/CharSequence;)V

    return-object p0
.end method

.method private setupCompleted(Z)V
    .locals 2

    .line 202
    invoke-static {p1}, Lcom/sonymobile/cinemapro/research/idd/IddUtil;->setIddEnabled(Z)V

    .line 203
    invoke-static {}, Lcom/sonymobile/cinemapro/setting/CinemaSettings;->getInstance()Lcom/sonymobile/cinemapro/setting/CinemaSettings;

    move-result-object v0

    sget-object v1, Lcom/sonymobile/cinemapro/setting/CinemaSettingKeys;->KEY_ACCEPT_CTA_PRIVACY_POLICY:Lcom/sonymobile/cinemapro/setting/CinemaSettingKeys$Key;

    .line 204
    invoke-static {p1}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object p1

    .line 203
    invoke-virtual {v0, v1, p1}, Lcom/sonymobile/cinemapro/setting/CinemaSettings;->set(Lcom/sonymobile/cinemapro/setting/CinemaSettingKeys$Key;Ljava/lang/Object;)V

    .line 205
    invoke-static {}, Lcom/sonymobile/cinemapro/setting/CinemaSettings;->getInstance()Lcom/sonymobile/cinemapro/setting/CinemaSettings;

    move-result-object p1

    sget-object v0, Lcom/sonymobile/cinemapro/setting/CinemaSettingKeys;->KEY_REQUEST_CTA_PERMISSION:Lcom/sonymobile/cinemapro/setting/CinemaSettingKeys$Key;

    const/4 v1, 0x1

    .line 206
    invoke-static {v1}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object v1

    .line 205
    invoke-virtual {p1, v0, v1}, Lcom/sonymobile/cinemapro/setting/CinemaSettings;->set(Lcom/sonymobile/cinemapro/setting/CinemaSettingKeys$Key;Ljava/lang/Object;)V

    .line 207
    invoke-static {}, Lcom/sonymobile/cinemapro/setting/CinemaSettings;->getInstance()Lcom/sonymobile/cinemapro/setting/CinemaSettings;

    move-result-object p1

    invoke-virtual {p1}, Lcom/sonymobile/cinemapro/setting/CinemaSettings;->apply()V

    .line 208
    invoke-direct {p0}, Lcom/sonymobile/cinemapro/CtaDataConsentActivity;->dismissDialog()V

    .line 209
    new-instance p1, Landroid/content/Intent;

    const-class v0, Lcom/sonymobile/cinemapro/CinemaProFirstBootActivity;

    invoke-direct {p1, p0, v0}, Landroid/content/Intent;-><init>(Landroid/content/Context;Ljava/lang/Class;)V

    .line 211
    invoke-virtual {p0, p1}, Lcom/sonymobile/cinemapro/CtaDataConsentActivity;->startActivity(Landroid/content/Intent;)V

    .line 212
    invoke-virtual {p0}, Lcom/sonymobile/cinemapro/CtaDataConsentActivity;->finish()V

    return-void
.end method

.method private showConsentDialog(Lcom/sonymobile/cinemapro/CtaDataConsentActivity$DialogId;)V
    .locals 6

    .line 122
    new-instance v0, Landroid/app/AlertDialog$Builder;

    invoke-direct {v0, p0}, Landroid/app/AlertDialog$Builder;-><init>(Landroid/content/Context;)V

    .line 123
    invoke-static {p0}, Landroid/view/LayoutInflater;->from(Landroid/content/Context;)Landroid/view/LayoutInflater;

    move-result-object v1

    const v2, 0x7f0c002f

    const/4 v3, 0x0

    .line 125
    invoke-virtual {v1, v2, v3}, Landroid/view/LayoutInflater;->inflate(ILandroid/view/ViewGroup;)Landroid/view/View;

    move-result-object v1

    check-cast v1, Landroid/view/ViewGroup;

    const v2, 0x7f090058

    .line 126
    invoke-virtual {v1, v2}, Landroid/view/ViewGroup;->findViewById(I)Landroid/view/View;

    move-result-object v2

    check-cast v2, Landroid/widget/TextView;

    const v4, 0x7f09018d

    .line 127
    invoke-virtual {v1, v4}, Landroid/view/ViewGroup;->findViewById(I)Landroid/view/View;

    move-result-object v4

    check-cast v4, Landroid/widget/ListView;

    const/16 v5, 0x8

    .line 128
    invoke-virtual {v4, v5}, Landroid/widget/ListView;->setVisibility(I)V

    .line 129
    sget-object v5, Lcom/sonymobile/cinemapro/CtaDataConsentActivity$DialogId;->CTA_PERMISSIONS:Lcom/sonymobile/cinemapro/CtaDataConsentActivity$DialogId;

    if-ne p1, v5, :cond_0

    const v5, 0x7f10029e

    .line 130
    invoke-virtual {v2, v5}, Landroid/widget/TextView;->setText(I)V

    const/4 v2, 0x0

    .line 131
    invoke-virtual {v4, v2}, Landroid/widget/ListView;->setVisibility(I)V

    .line 132
    new-instance v2, Lcom/sonymobile/cinemapro/CtaDataConsentActivity$PermissionAdapter;

    invoke-direct {v2, v3}, Lcom/sonymobile/cinemapro/CtaDataConsentActivity$PermissionAdapter;-><init>(Lcom/sonymobile/cinemapro/CtaDataConsentActivity$PermissionAdapter-IA;)V

    invoke-virtual {v4, v2}, Landroid/widget/ListView;->setAdapter(Landroid/widget/ListAdapter;)V

    goto :goto_0

    .line 133
    :cond_0
    sget-object v3, Lcom/sonymobile/cinemapro/CtaDataConsentActivity$DialogId;->CTA_PRIVACY_POLICY:Lcom/sonymobile/cinemapro/CtaDataConsentActivity$DialogId;

    if-ne p1, v3, :cond_1

    const v3, 0x7f10025e

    .line 134
    invoke-virtual {p0, v3}, Lcom/sonymobile/cinemapro/CtaDataConsentActivity;->getString(I)Ljava/lang/String;

    move-result-object v3

    .line 135
    invoke-direct {p0, v3}, Lcom/sonymobile/cinemapro/CtaDataConsentActivity;->getLinkText(Ljava/lang/String;)Landroid/text/SpannableStringBuilder;

    move-result-object v3

    invoke-virtual {v2, v3}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 136
    invoke-static {}, Landroid/text/method/LinkMovementMethod;->getInstance()Landroid/text/method/MovementMethod;

    move-result-object v3

    invoke-virtual {v2, v3}, Landroid/widget/TextView;->setMovementMethod(Landroid/text/method/MovementMethod;)V

    goto :goto_0

    .line 137
    :cond_1
    sget-object v3, Lcom/sonymobile/cinemapro/CtaDataConsentActivity$DialogId;->CTA_PERSONAL_DATA:Lcom/sonymobile/cinemapro/CtaDataConsentActivity$DialogId;

    if-ne p1, v3, :cond_2

    .line 138
    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    const v4, 0x7f100246

    invoke-virtual {p0, v4}, Lcom/sonymobile/cinemapro/CtaDataConsentActivity;->getString(I)Ljava/lang/String;

    move-result-object v4

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    const-string v4, "\n"

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    const v4, 0x7f100212

    .line 140
    invoke-virtual {p0, v4}, Lcom/sonymobile/cinemapro/CtaDataConsentActivity;->getString(I)Ljava/lang/String;

    move-result-object v4

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    .line 141
    invoke-virtual {v2, v3}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 143
    :cond_2
    :goto_0
    invoke-virtual {v0, v1}, Landroid/app/AlertDialog$Builder;->setView(Landroid/view/View;)Landroid/app/AlertDialog$Builder;

    .line 145
    iget v1, p1, Lcom/sonymobile/cinemapro/CtaDataConsentActivity$DialogId;->titleResourceID:I

    const/4 v2, -0x1

    if-eq v1, v2, :cond_3

    .line 146
    iget v1, p1, Lcom/sonymobile/cinemapro/CtaDataConsentActivity$DialogId;->titleResourceID:I

    invoke-virtual {v0, v1}, Landroid/app/AlertDialog$Builder;->setTitle(I)Landroid/app/AlertDialog$Builder;

    .line 148
    :cond_3
    iget v1, p1, Lcom/sonymobile/cinemapro/CtaDataConsentActivity$DialogId;->positiveButtonResourceID:I

    if-eq v1, v2, :cond_4

    .line 149
    iget v1, p1, Lcom/sonymobile/cinemapro/CtaDataConsentActivity$DialogId;->positiveButtonResourceID:I

    new-instance v3, Lcom/sonymobile/cinemapro/CtaDataConsentActivity$OnClickPositiveListener;

    invoke-direct {v3, p0, p1}, Lcom/sonymobile/cinemapro/CtaDataConsentActivity$OnClickPositiveListener;-><init>(Lcom/sonymobile/cinemapro/CtaDataConsentActivity;Lcom/sonymobile/cinemapro/CtaDataConsentActivity$DialogId;)V

    invoke-virtual {v0, v1, v3}, Landroid/app/AlertDialog$Builder;->setPositiveButton(ILandroid/content/DialogInterface$OnClickListener;)Landroid/app/AlertDialog$Builder;

    .line 152
    :cond_4
    iget v1, p1, Lcom/sonymobile/cinemapro/CtaDataConsentActivity$DialogId;->negativeButtonResourceID:I

    if-eq v1, v2, :cond_5

    .line 153
    iget v1, p1, Lcom/sonymobile/cinemapro/CtaDataConsentActivity$DialogId;->negativeButtonResourceID:I

    new-instance v2, Lcom/sonymobile/cinemapro/CtaDataConsentActivity$OnClickNegativeListener;

    invoke-direct {v2, p0, p1}, Lcom/sonymobile/cinemapro/CtaDataConsentActivity$OnClickNegativeListener;-><init>(Lcom/sonymobile/cinemapro/CtaDataConsentActivity;Lcom/sonymobile/cinemapro/CtaDataConsentActivity$DialogId;)V

    invoke-virtual {v0, v1, v2}, Landroid/app/AlertDialog$Builder;->setNegativeButton(ILandroid/content/DialogInterface$OnClickListener;)Landroid/app/AlertDialog$Builder;

    .line 157
    :cond_5
    iget-boolean p1, p1, Lcom/sonymobile/cinemapro/CtaDataConsentActivity$DialogId;->isCancelable:Z

    invoke-virtual {v0, p1}, Landroid/app/AlertDialog$Builder;->setCancelable(Z)Landroid/app/AlertDialog$Builder;

    .line 158
    invoke-direct {p0}, Lcom/sonymobile/cinemapro/CtaDataConsentActivity;->dismissDialog()V

    .line 159
    invoke-virtual {v0}, Landroid/app/AlertDialog$Builder;->create()Landroid/app/AlertDialog;

    move-result-object p1

    iput-object p1, p0, Lcom/sonymobile/cinemapro/CtaDataConsentActivity;->mDialog:Landroid/app/AlertDialog;

    .line 160
    new-instance v0, Lcom/sonymobile/cinemapro/CtaDataConsentActivity$1;

    invoke-direct {v0, p0}, Lcom/sonymobile/cinemapro/CtaDataConsentActivity$1;-><init>(Lcom/sonymobile/cinemapro/CtaDataConsentActivity;)V

    invoke-virtual {p1, v0}, Landroid/app/AlertDialog;->setOnKeyListener(Landroid/content/DialogInterface$OnKeyListener;)V

    .line 181
    iget-object p1, p0, Lcom/sonymobile/cinemapro/CtaDataConsentActivity;->mDialog:Landroid/app/AlertDialog;

    invoke-virtual {p1}, Landroid/app/AlertDialog;->getWindow()Landroid/view/Window;

    move-result-object p1

    const/16 v0, 0x700

    invoke-virtual {p1, v0}, Landroid/view/Window;->addFlags(I)V

    .line 184
    iget-object p0, p0, Lcom/sonymobile/cinemapro/CtaDataConsentActivity;->mDialog:Landroid/app/AlertDialog;

    invoke-virtual {p0}, Landroid/app/AlertDialog;->show()V

    return-void
.end method


# virtual methods
.method protected onCreate(Landroid/os/Bundle;)V
    .locals 0

    .line 93
    invoke-super {p0, p1}, Landroidx/appcompat/app/AppCompatActivity;->onCreate(Landroid/os/Bundle;)V

    const p1, 0x7f0c0020

    .line 94
    invoke-virtual {p0, p1}, Lcom/sonymobile/cinemapro/CtaDataConsentActivity;->setContentView(I)V

    .line 95
    sget-object p1, Lcom/sonymobile/cinemapro/CtaDataConsentActivity$DialogId;->CTA_PERMISSIONS:Lcom/sonymobile/cinemapro/CtaDataConsentActivity$DialogId;

    invoke-direct {p0, p1}, Lcom/sonymobile/cinemapro/CtaDataConsentActivity;->showConsentDialog(Lcom/sonymobile/cinemapro/CtaDataConsentActivity$DialogId;)V

    return-void
.end method

.method protected onDestroy()V
    .locals 0

    .line 112
    invoke-super {p0}, Landroidx/appcompat/app/AppCompatActivity;->onDestroy()V

    .line 113
    invoke-direct {p0}, Lcom/sonymobile/cinemapro/CtaDataConsentActivity;->dismissDialog()V

    return-void
.end method

.method protected onResume()V
    .locals 2

    .line 100
    invoke-virtual {p0}, Lcom/sonymobile/cinemapro/CtaDataConsentActivity;->getWindow()Landroid/view/Window;

    move-result-object v0

    invoke-virtual {v0}, Landroid/view/Window;->getDecorView()Landroid/view/View;

    move-result-object v0

    const/16 v1, 0x1004

    invoke-virtual {v0, v1}, Landroid/view/View;->setSystemUiVisibility(I)V

    .line 102
    invoke-virtual {p0}, Lcom/sonymobile/cinemapro/CtaDataConsentActivity;->getWindow()Landroid/view/Window;

    move-result-object v0

    const/16 v1, 0x800

    invoke-virtual {v0, v1}, Landroid/view/Window;->clearFlags(I)V

    .line 103
    invoke-virtual {p0}, Lcom/sonymobile/cinemapro/CtaDataConsentActivity;->getWindow()Landroid/view/Window;

    move-result-object v0

    const/16 v1, 0x700

    invoke-virtual {v0, v1}, Landroid/view/Window;->addFlags(I)V

    .line 107
    invoke-super {p0}, Landroidx/appcompat/app/AppCompatActivity;->onResume()V

    return-void
.end method
