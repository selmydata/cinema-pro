.class Lcom/sonymobile/cinemapro/view/settingdialog/FocusSettingDialog$21;
.super Ljava/lang/Object;
.source "FocusSettingDialog.java"

# interfaces
.implements Lcom/sonymobile/cinemapro/setting/CinemaSettings$CinemaSettingChangedListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/sonymobile/cinemapro/view/settingdialog/FocusSettingDialog;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lcom/sonymobile/cinemapro/view/settingdialog/FocusSettingDialog;


# direct methods
.method constructor <init>(Lcom/sonymobile/cinemapro/view/settingdialog/FocusSettingDialog;)V
    .locals 0

    .line 984
    iput-object p1, p0, Lcom/sonymobile/cinemapro/view/settingdialog/FocusSettingDialog$21;->this$0:Lcom/sonymobile/cinemapro/view/settingdialog/FocusSettingDialog;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onSettingChanged(Lcom/sonymobile/cinemapro/setting/CinemaSettingKeys$Key;Ljava/lang/Object;)V
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "<T:",
            "Ljava/lang/Object;",
            ">(",
            "Lcom/sonymobile/cinemapro/setting/CinemaSettingKeys$Key<",
            "TT;>;TT;)V"
        }
    .end annotation

    .line 987
    sget-object p2, Lcom/sonymobile/cinemapro/setting/CinemaSettingKeys;->KEY_FOCUS_LABEL_ENABLED:Lcom/sonymobile/cinemapro/setting/CinemaSettingKeys$Key;

    if-ne p1, p2, :cond_0

    .line 988
    iget-object p1, p0, Lcom/sonymobile/cinemapro/view/settingdialog/FocusSettingDialog$21;->this$0:Lcom/sonymobile/cinemapro/view/settingdialog/FocusSettingDialog;

    invoke-static {p1}, Lcom/sonymobile/cinemapro/view/settingdialog/FocusSettingDialog;->-$$Nest$fgetmSettings(Lcom/sonymobile/cinemapro/view/settingdialog/FocusSettingDialog;)Lcom/sonymobile/cinemapro/setting/UserSettings;

    move-result-object p1

    if-eqz p1, :cond_0

    .line 989
    iget-object p0, p0, Lcom/sonymobile/cinemapro/view/settingdialog/FocusSettingDialog$21;->this$0:Lcom/sonymobile/cinemapro/view/settingdialog/FocusSettingDialog;

    invoke-static {p0}, Lcom/sonymobile/cinemapro/view/settingdialog/FocusSettingDialog;->-$$Nest$fgetmSettings(Lcom/sonymobile/cinemapro/view/settingdialog/FocusSettingDialog;)Lcom/sonymobile/cinemapro/setting/UserSettings;

    move-result-object p1

    sget-object p2, Lcom/sonymobile/cinemapro/configuration/UserSettingKey;->FOCUS_RANGE:Lcom/sonymobile/cinemapro/configuration/UserSettingKey;

    invoke-interface {p1, p2}, Lcom/sonymobile/cinemapro/setting/UserSettings;->get(Lcom/sonymobile/cinemapro/configuration/UserSettingKey;)Lcom/sonymobile/cinemapro/configuration/parameters/UserSettingValue;

    move-result-object p1

    invoke-static {p0, p1}, Lcom/sonymobile/cinemapro/view/settingdialog/FocusSettingDialog;->-$$Nest$mchangeDisplay(Lcom/sonymobile/cinemapro/view/settingdialog/FocusSettingDialog;Lcom/sonymobile/cinemapro/configuration/parameters/UserSettingValue;)V

    :cond_0
    return-void
.end method
