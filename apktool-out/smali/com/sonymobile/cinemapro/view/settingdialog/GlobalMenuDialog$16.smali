.class Lcom/sonymobile/cinemapro/view/settingdialog/GlobalMenuDialog$16;
.super Ljava/lang/Object;
.source "GlobalMenuDialog.java"

# interfaces
.implements Landroid/view/View$OnClickListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/sonymobile/cinemapro/view/settingdialog/GlobalMenuDialog;->onActivityCreated(Landroid/os/Bundle;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lcom/sonymobile/cinemapro/view/settingdialog/GlobalMenuDialog;


# direct methods
.method constructor <init>(Lcom/sonymobile/cinemapro/view/settingdialog/GlobalMenuDialog;)V
    .locals 0

    .line 502
    iput-object p1, p0, Lcom/sonymobile/cinemapro/view/settingdialog/GlobalMenuDialog$16;->this$0:Lcom/sonymobile/cinemapro/view/settingdialog/GlobalMenuDialog;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onClick(Landroid/view/View;)V
    .locals 1

    .line 505
    iget-object p1, p0, Lcom/sonymobile/cinemapro/view/settingdialog/GlobalMenuDialog$16;->this$0:Lcom/sonymobile/cinemapro/view/settingdialog/GlobalMenuDialog;

    iget-object p1, p1, Lcom/sonymobile/cinemapro/view/settingdialog/GlobalMenuDialog;->mMessageable:Lcom/sonymobile/cinemapro/Messageable;

    if-eqz p1, :cond_1

    .line 506
    invoke-static {}, Lcom/sonymobile/cinemapro/setting/CinemaSettings;->getInstance()Lcom/sonymobile/cinemapro/setting/CinemaSettings;

    move-result-object p1

    sget-object v0, Lcom/sonymobile/cinemapro/setting/CinemaSettingKeys;->KEY_ACCEPT_CTA_PRIVACY_POLICY:Lcom/sonymobile/cinemapro/setting/CinemaSettingKeys$Key;

    invoke-virtual {p1, v0}, Lcom/sonymobile/cinemapro/setting/CinemaSettings;->get(Lcom/sonymobile/cinemapro/setting/CinemaSettingKeys$Key;)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Ljava/lang/Boolean;

    invoke-virtual {p1}, Ljava/lang/Boolean;->booleanValue()Z

    move-result p1

    if-eqz p1, :cond_0

    .line 508
    iget-object p0, p0, Lcom/sonymobile/cinemapro/view/settingdialog/GlobalMenuDialog$16;->this$0:Lcom/sonymobile/cinemapro/view/settingdialog/GlobalMenuDialog;

    iget-object p0, p0, Lcom/sonymobile/cinemapro/view/settingdialog/GlobalMenuDialog;->mMessageable:Lcom/sonymobile/cinemapro/Messageable;

    sget-object p1, Lcom/sonymobile/cinemapro/view/messagedialog/DialogId;->ACCEPT_PRIVACY_POLICY:Lcom/sonymobile/cinemapro/view/messagedialog/DialogId;

    invoke-interface {p0, p1}, Lcom/sonymobile/cinemapro/Messageable;->requestShowDialog(Lcom/sonymobile/cinemapro/view/messagedialog/DialogId;)V

    goto :goto_0

    .line 510
    :cond_0
    iget-object p0, p0, Lcom/sonymobile/cinemapro/view/settingdialog/GlobalMenuDialog$16;->this$0:Lcom/sonymobile/cinemapro/view/settingdialog/GlobalMenuDialog;

    iget-object p0, p0, Lcom/sonymobile/cinemapro/view/settingdialog/GlobalMenuDialog;->mMessageable:Lcom/sonymobile/cinemapro/Messageable;

    sget-object p1, Lcom/sonymobile/cinemapro/view/messagedialog/DialogId;->DECLINE_PRIVACY_POLICY:Lcom/sonymobile/cinemapro/view/messagedialog/DialogId;

    invoke-interface {p0, p1}, Lcom/sonymobile/cinemapro/Messageable;->requestShowDialog(Lcom/sonymobile/cinemapro/view/messagedialog/DialogId;)V

    :cond_1
    :goto_0
    return-void
.end method
