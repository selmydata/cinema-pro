.class Lcom/sonymobile/cinemapro/view/settingdialog/GlobalMenuDialog$20;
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

.field final synthetic val$remainingMemoryFormatValue:Landroid/widget/TextView;


# direct methods
.method constructor <init>(Lcom/sonymobile/cinemapro/view/settingdialog/GlobalMenuDialog;Landroid/widget/TextView;)V
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()V"
        }
    .end annotation

    .line 595
    iput-object p1, p0, Lcom/sonymobile/cinemapro/view/settingdialog/GlobalMenuDialog$20;->this$0:Lcom/sonymobile/cinemapro/view/settingdialog/GlobalMenuDialog;

    iput-object p2, p0, Lcom/sonymobile/cinemapro/view/settingdialog/GlobalMenuDialog$20;->val$remainingMemoryFormatValue:Landroid/widget/TextView;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onClick(Landroid/view/View;)V
    .locals 3

    .line 598
    invoke-static {}, Lcom/sonymobile/cinemapro/setting/CinemaSettings;->getInstance()Lcom/sonymobile/cinemapro/setting/CinemaSettings;

    move-result-object p1

    sget-object v0, Lcom/sonymobile/cinemapro/setting/CinemaSettingKeys;->KEY_REMAINING_MEMORY_FORMAT:Lcom/sonymobile/cinemapro/setting/CinemaSettingKeys$Key;

    .line 599
    invoke-virtual {p1, v0}, Lcom/sonymobile/cinemapro/setting/CinemaSettings;->get(Lcom/sonymobile/cinemapro/setting/CinemaSettingKeys$Key;)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Lcom/sonymobile/cinemapro/setting/parameters/RemainingMemoryFormat;

    .line 600
    iget-object v0, p0, Lcom/sonymobile/cinemapro/view/settingdialog/GlobalMenuDialog$20;->this$0:Lcom/sonymobile/cinemapro/view/settingdialog/GlobalMenuDialog;

    invoke-static {v0, p1}, Lcom/sonymobile/cinemapro/view/settingdialog/GlobalMenuDialog;->-$$Nest$mgetNextRemainingMemoryFormat(Lcom/sonymobile/cinemapro/view/settingdialog/GlobalMenuDialog;Lcom/sonymobile/cinemapro/setting/parameters/RemainingMemoryFormat;)Lcom/sonymobile/cinemapro/setting/parameters/RemainingMemoryFormat;

    move-result-object v0

    .line 601
    invoke-static {}, Lcom/sonymobile/cinemapro/setting/CinemaSettings;->getInstance()Lcom/sonymobile/cinemapro/setting/CinemaSettings;

    move-result-object v1

    sget-object v2, Lcom/sonymobile/cinemapro/setting/CinemaSettingKeys;->KEY_REMAINING_MEMORY_FORMAT:Lcom/sonymobile/cinemapro/setting/CinemaSettingKeys$Key;

    .line 602
    invoke-virtual {v1, v2, v0}, Lcom/sonymobile/cinemapro/setting/CinemaSettings;->set(Lcom/sonymobile/cinemapro/setting/CinemaSettingKeys$Key;Ljava/lang/Object;)V

    .line 603
    iget-object p0, p0, Lcom/sonymobile/cinemapro/view/settingdialog/GlobalMenuDialog$20;->val$remainingMemoryFormatValue:Landroid/widget/TextView;

    .line 604
    invoke-static {v0}, Lcom/sonymobile/cinemapro/setting/parameters/CinemaSettingResource;->getShortStringResId(Lcom/sonymobile/cinemapro/setting/parameters/RemainingMemoryFormat;)I

    move-result v1

    invoke-virtual {p0, v1}, Landroid/widget/TextView;->setText(I)V

    .line 605
    invoke-static {}, Lcom/sonymobile/cinemapro/research/ResearchUtil;->getInstance()Lcom/sonymobile/cinemapro/research/ResearchUtil;

    move-result-object p0

    sget-object v1, Lcom/sonymobile/cinemapro/research/parameters/Event$RemainingMemoryFormat;->REMAINING_MEMORY_FORMAT:Lcom/sonymobile/cinemapro/research/parameters/Event$RemainingMemoryFormat;

    .line 606
    invoke-virtual {v1}, Lcom/sonymobile/cinemapro/research/parameters/Event$RemainingMemoryFormat;->toString()Ljava/lang/String;

    move-result-object v1

    sget-object v2, Lcom/sonymobile/cinemapro/research/parameters/Event$ChangeLocation;->MENU:Lcom/sonymobile/cinemapro/research/parameters/Event$ChangeLocation;

    .line 605
    invoke-virtual {p0, v1, p1, v0, v2}, Lcom/sonymobile/cinemapro/research/ResearchUtil;->sendRemainingMemoryFormatChangeEvent(Ljava/lang/String;Lcom/sonymobile/cinemapro/setting/parameters/RemainingMemoryFormat;Lcom/sonymobile/cinemapro/setting/parameters/RemainingMemoryFormat;Lcom/sonymobile/cinemapro/research/parameters/Event$ChangeLocation;)V

    return-void
.end method
