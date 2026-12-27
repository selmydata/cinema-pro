.class Lcom/sonymobile/cinemapro/view/settingdialog/FpsSettingDialog$MessageDialogListenerImpl;
.super Ljava/lang/Object;
.source "FpsSettingDialog.java"

# interfaces
.implements Lcom/sonymobile/cinemapro/Messageable$MessageDialogListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/sonymobile/cinemapro/view/settingdialog/FpsSettingDialog;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x2
    name = "MessageDialogListenerImpl"
.end annotation


# instance fields
.field final synthetic this$0:Lcom/sonymobile/cinemapro/view/settingdialog/FpsSettingDialog;


# direct methods
.method private constructor <init>(Lcom/sonymobile/cinemapro/view/settingdialog/FpsSettingDialog;)V
    .locals 0

    .line 164
    iput-object p1, p0, Lcom/sonymobile/cinemapro/view/settingdialog/FpsSettingDialog$MessageDialogListenerImpl;->this$0:Lcom/sonymobile/cinemapro/view/settingdialog/FpsSettingDialog;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method synthetic constructor <init>(Lcom/sonymobile/cinemapro/view/settingdialog/FpsSettingDialog;Lcom/sonymobile/cinemapro/view/settingdialog/FpsSettingDialog$MessageDialogListenerImpl-IA;)V
    .locals 0

    invoke-direct {p0, p1}, Lcom/sonymobile/cinemapro/view/settingdialog/FpsSettingDialog$MessageDialogListenerImpl;-><init>(Lcom/sonymobile/cinemapro/view/settingdialog/FpsSettingDialog;)V

    return-void
.end method


# virtual methods
.method public onClick(Lcom/sonymobile/cinemapro/view/messagedialog/MessageDialogRequest;I)V
    .locals 0

    return-void
.end method

.method public onDismiss(Lcom/sonymobile/cinemapro/view/messagedialog/MessageDialogRequest;)V
    .locals 1

    .line 177
    sget-object v0, Lcom/sonymobile/cinemapro/view/settingdialog/FpsSettingDialog$2;->$SwitchMap$com$sonymobile$cinemapro$view$messagedialog$DialogId:[I

    iget-object p1, p1, Lcom/sonymobile/cinemapro/view/messagedialog/MessageDialogRequest;->mDialogId:Lcom/sonymobile/cinemapro/view/messagedialog/DialogId;

    invoke-virtual {p1}, Lcom/sonymobile/cinemapro/view/messagedialog/DialogId;->ordinal()I

    move-result p1

    aget p1, v0, p1

    const/4 v0, 0x1

    if-eq p1, v0, :cond_0

    const/4 v0, 0x2

    if-eq p1, v0, :cond_0

    goto :goto_0

    .line 180
    :cond_0
    iget-object p1, p0, Lcom/sonymobile/cinemapro/view/settingdialog/FpsSettingDialog$MessageDialogListenerImpl;->this$0:Lcom/sonymobile/cinemapro/view/settingdialog/FpsSettingDialog;

    invoke-virtual {p1}, Lcom/sonymobile/cinemapro/view/settingdialog/FpsSettingDialog;->isVisible()Z

    move-result p1

    if-eqz p1, :cond_1

    .line 181
    iget-object p1, p0, Lcom/sonymobile/cinemapro/view/settingdialog/FpsSettingDialog$MessageDialogListenerImpl;->this$0:Lcom/sonymobile/cinemapro/view/settingdialog/FpsSettingDialog;

    iget-object p1, p1, Lcom/sonymobile/cinemapro/view/settingdialog/FpsSettingDialog;->mUserSettings:Lcom/sonymobile/cinemapro/setting/UserSettings;

    iget-object v0, p0, Lcom/sonymobile/cinemapro/view/settingdialog/FpsSettingDialog$MessageDialogListenerImpl;->this$0:Lcom/sonymobile/cinemapro/view/settingdialog/FpsSettingDialog;

    invoke-virtual {v0}, Lcom/sonymobile/cinemapro/view/settingdialog/FpsSettingDialog;->getUserSettingKey()Lcom/sonymobile/cinemapro/configuration/UserSettingKey;

    move-result-object v0

    invoke-interface {p1, v0}, Lcom/sonymobile/cinemapro/setting/UserSettings;->get(Lcom/sonymobile/cinemapro/configuration/UserSettingKey;)Lcom/sonymobile/cinemapro/configuration/parameters/UserSettingValue;

    move-result-object p1

    check-cast p1, Lcom/sonymobile/cinemapro/configuration/parameters/Fps;

    .line 182
    iget-object v0, p0, Lcom/sonymobile/cinemapro/view/settingdialog/FpsSettingDialog$MessageDialogListenerImpl;->this$0:Lcom/sonymobile/cinemapro/view/settingdialog/FpsSettingDialog;

    invoke-static {v0, p1}, Lcom/sonymobile/cinemapro/view/settingdialog/FpsSettingDialog;->-$$Nest$mgetFpsSettingIndex(Lcom/sonymobile/cinemapro/view/settingdialog/FpsSettingDialog;Lcom/sonymobile/cinemapro/configuration/parameters/Fps;)I

    move-result p1

    .line 183
    iget-object p0, p0, Lcom/sonymobile/cinemapro/view/settingdialog/FpsSettingDialog$MessageDialogListenerImpl;->this$0:Lcom/sonymobile/cinemapro/view/settingdialog/FpsSettingDialog;

    invoke-virtual {p0}, Lcom/sonymobile/cinemapro/view/settingdialog/FpsSettingDialog;->getView()Landroid/view/View;

    move-result-object p0

    const v0, 0x7f090177

    invoke-virtual {p0, v0}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object p0

    check-cast p0, Lcom/sonymobile/cinemapro/view/widget/DrumPicker;

    .line 184
    invoke-virtual {p0, p1}, Lcom/sonymobile/cinemapro/view/widget/DrumPicker;->setPosition(I)V

    :cond_1
    :goto_0
    return-void
.end method

.method public onOpened(Lcom/sonymobile/cinemapro/view/messagedialog/MessageDialogRequest;)V
    .locals 0

    return-void
.end method
