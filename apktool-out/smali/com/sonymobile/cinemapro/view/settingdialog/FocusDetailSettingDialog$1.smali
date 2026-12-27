.class Lcom/sonymobile/cinemapro/view/settingdialog/FocusDetailSettingDialog$1;
.super Ljava/lang/Object;
.source "FocusDetailSettingDialog.java"

# interfaces
.implements Landroid/view/View$OnClickListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/sonymobile/cinemapro/view/settingdialog/FocusDetailSettingDialog;->onActivityCreated(Landroid/os/Bundle;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lcom/sonymobile/cinemapro/view/settingdialog/FocusDetailSettingDialog;

.field final synthetic val$labelButton:Landroid/widget/TextView;


# direct methods
.method constructor <init>(Lcom/sonymobile/cinemapro/view/settingdialog/FocusDetailSettingDialog;Landroid/widget/TextView;)V
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()V"
        }
    .end annotation

    .line 73
    iput-object p1, p0, Lcom/sonymobile/cinemapro/view/settingdialog/FocusDetailSettingDialog$1;->this$0:Lcom/sonymobile/cinemapro/view/settingdialog/FocusDetailSettingDialog;

    iput-object p2, p0, Lcom/sonymobile/cinemapro/view/settingdialog/FocusDetailSettingDialog$1;->val$labelButton:Landroid/widget/TextView;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onClick(Landroid/view/View;)V
    .locals 3

    .line 76
    invoke-static {}, Lcom/sonymobile/cinemapro/setting/CinemaSettings;->getInstance()Lcom/sonymobile/cinemapro/setting/CinemaSettings;

    move-result-object p1

    sget-object v0, Lcom/sonymobile/cinemapro/setting/CinemaSettingKeys;->KEY_FOCUS_LABEL_ENABLED:Lcom/sonymobile/cinemapro/setting/CinemaSettingKeys$Key;

    invoke-virtual {p1, v0}, Lcom/sonymobile/cinemapro/setting/CinemaSettings;->get(Lcom/sonymobile/cinemapro/setting/CinemaSettingKeys$Key;)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Ljava/lang/Boolean;

    invoke-virtual {p1}, Ljava/lang/Boolean;->booleanValue()Z

    move-result p1

    xor-int/lit8 p1, p1, 0x1

    .line 79
    invoke-static {}, Lcom/sonymobile/cinemapro/setting/CinemaSettings;->getInstance()Lcom/sonymobile/cinemapro/setting/CinemaSettings;

    move-result-object v0

    sget-object v1, Lcom/sonymobile/cinemapro/setting/CinemaSettingKeys;->KEY_FOCUS_LABEL_ENABLED:Lcom/sonymobile/cinemapro/setting/CinemaSettingKeys$Key;

    .line 80
    invoke-static {p1}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object v2

    .line 79
    invoke-virtual {v0, v1, v2}, Lcom/sonymobile/cinemapro/setting/CinemaSettings;->set(Lcom/sonymobile/cinemapro/setting/CinemaSettingKeys$Key;Ljava/lang/Object;)V

    if-eqz p1, :cond_0

    .line 82
    iget-object p0, p0, Lcom/sonymobile/cinemapro/view/settingdialog/FocusDetailSettingDialog$1;->val$labelButton:Landroid/widget/TextView;

    const p1, 0x7f100230

    invoke-virtual {p0, p1}, Landroid/widget/TextView;->setText(I)V

    goto :goto_0

    .line 84
    :cond_0
    iget-object p0, p0, Lcom/sonymobile/cinemapro/view/settingdialog/FocusDetailSettingDialog$1;->val$labelButton:Landroid/widget/TextView;

    const p1, 0x7f10022f

    invoke-virtual {p0, p1}, Landroid/widget/TextView;->setText(I)V

    :goto_0
    return-void
.end method
