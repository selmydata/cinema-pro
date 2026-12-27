.class Lcom/sonymobile/cinemapro/view/settingdialog/GlobalMenuDialog$19;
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

.field final synthetic val$volumekeyValue:Landroid/widget/TextView;


# direct methods
.method constructor <init>(Lcom/sonymobile/cinemapro/view/settingdialog/GlobalMenuDialog;Landroid/widget/TextView;)V
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()V"
        }
    .end annotation

    .line 567
    iput-object p1, p0, Lcom/sonymobile/cinemapro/view/settingdialog/GlobalMenuDialog$19;->this$0:Lcom/sonymobile/cinemapro/view/settingdialog/GlobalMenuDialog;

    iput-object p2, p0, Lcom/sonymobile/cinemapro/view/settingdialog/GlobalMenuDialog$19;->val$volumekeyValue:Landroid/widget/TextView;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onClick(Landroid/view/View;)V
    .locals 3

    .line 571
    invoke-static {}, Lcom/sonymobile/cinemapro/setting/CinemaSettings;->getInstance()Lcom/sonymobile/cinemapro/setting/CinemaSettings;

    move-result-object p1

    sget-object v0, Lcom/sonymobile/cinemapro/setting/CinemaSettingKeys;->KEY_VOLUME_KEY:Lcom/sonymobile/cinemapro/setting/CinemaSettingKeys$Key;

    invoke-virtual {p1, v0}, Lcom/sonymobile/cinemapro/setting/CinemaSettings;->get(Lcom/sonymobile/cinemapro/setting/CinemaSettingKeys$Key;)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Lcom/sonymobile/cinemapro/setting/parameters/VolumeKey;

    .line 572
    iget-object v0, p0, Lcom/sonymobile/cinemapro/view/settingdialog/GlobalMenuDialog$19;->this$0:Lcom/sonymobile/cinemapro/view/settingdialog/GlobalMenuDialog;

    invoke-static {v0, p1}, Lcom/sonymobile/cinemapro/view/settingdialog/GlobalMenuDialog;->-$$Nest$mgetNextVolumeKey(Lcom/sonymobile/cinemapro/view/settingdialog/GlobalMenuDialog;Lcom/sonymobile/cinemapro/setting/parameters/VolumeKey;)Lcom/sonymobile/cinemapro/setting/parameters/VolumeKey;

    move-result-object v0

    .line 573
    invoke-static {}, Lcom/sonymobile/cinemapro/setting/CinemaSettings;->getInstance()Lcom/sonymobile/cinemapro/setting/CinemaSettings;

    move-result-object v1

    sget-object v2, Lcom/sonymobile/cinemapro/setting/CinemaSettingKeys;->KEY_VOLUME_KEY:Lcom/sonymobile/cinemapro/setting/CinemaSettingKeys$Key;

    invoke-virtual {v1, v2, v0}, Lcom/sonymobile/cinemapro/setting/CinemaSettings;->set(Lcom/sonymobile/cinemapro/setting/CinemaSettingKeys$Key;Ljava/lang/Object;)V

    .line 574
    iget-object p0, p0, Lcom/sonymobile/cinemapro/view/settingdialog/GlobalMenuDialog$19;->val$volumekeyValue:Landroid/widget/TextView;

    invoke-static {v0}, Lcom/sonymobile/cinemapro/setting/parameters/CinemaSettingResource;->getShortStringResId(Lcom/sonymobile/cinemapro/setting/parameters/VolumeKey;)I

    move-result v1

    invoke-virtual {p0, v1}, Landroid/widget/TextView;->setText(I)V

    .line 575
    invoke-static {}, Lcom/sonymobile/cinemapro/research/ResearchUtil;->getInstance()Lcom/sonymobile/cinemapro/research/ResearchUtil;

    move-result-object p0

    sget-object v1, Lcom/sonymobile/cinemapro/research/parameters/Event$VolumeKey;->VOLUME_KEY:Lcom/sonymobile/cinemapro/research/parameters/Event$VolumeKey;

    .line 576
    invoke-virtual {v1}, Lcom/sonymobile/cinemapro/research/parameters/Event$VolumeKey;->toString()Ljava/lang/String;

    move-result-object v1

    sget-object v2, Lcom/sonymobile/cinemapro/research/parameters/Event$ChangeLocation;->MENU:Lcom/sonymobile/cinemapro/research/parameters/Event$ChangeLocation;

    .line 575
    invoke-virtual {p0, v1, p1, v0, v2}, Lcom/sonymobile/cinemapro/research/ResearchUtil;->sendVolumeKeyChangeEvent(Ljava/lang/String;Lcom/sonymobile/cinemapro/setting/parameters/VolumeKey;Lcom/sonymobile/cinemapro/setting/parameters/VolumeKey;Lcom/sonymobile/cinemapro/research/parameters/Event$ChangeLocation;)V

    return-void
.end method
