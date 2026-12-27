.class public Lcom/sonymobile/cinemapro/view/messagedialog/MessageDialogResultHandler;
.super Ljava/lang/Object;
.source "MessageDialogResultHandler.java"

# interfaces
.implements Lcom/sonymobile/cinemapro/Messageable$MessageDialogListener;


# instance fields
.field private final mActivity:Lcom/sonymobile/cinemapro/CinemaProActivity;

.field private final mStateMachine:Lcom/sonymobile/cinemapro/controller/StateMachine;


# direct methods
.method public constructor <init>(Lcom/sonymobile/cinemapro/CinemaProActivity;Lcom/sonymobile/cinemapro/controller/StateMachine;)V
    .locals 0

    .line 30
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 31
    iput-object p1, p0, Lcom/sonymobile/cinemapro/view/messagedialog/MessageDialogResultHandler;->mActivity:Lcom/sonymobile/cinemapro/CinemaProActivity;

    .line 32
    iput-object p2, p0, Lcom/sonymobile/cinemapro/view/messagedialog/MessageDialogResultHandler;->mStateMachine:Lcom/sonymobile/cinemapro/controller/StateMachine;

    return-void
.end method

.method private exitByError()V
    .locals 1

    .line 121
    invoke-static {}, Lcom/sonymobile/cinemapro/util/capability/PlatformCapability;->hasDeviceError()Z

    move-result v0

    if-eqz v0, :cond_1

    .line 122
    iget-object p0, p0, Lcom/sonymobile/cinemapro/view/messagedialog/MessageDialogResultHandler;->mActivity:Lcom/sonymobile/cinemapro/CinemaProActivity;

    if-eqz p0, :cond_0

    .line 123
    invoke-virtual {p0}, Lcom/sonymobile/cinemapro/CinemaProActivity;->finishAndKillProcess()V

    goto :goto_0

    .line 125
    :cond_0
    invoke-static {}, Landroid/os/Process;->myPid()I

    move-result p0

    invoke-static {p0}, Landroid/os/Process;->killProcess(I)V

    goto :goto_0

    .line 128
    :cond_1
    iget-object p0, p0, Lcom/sonymobile/cinemapro/view/messagedialog/MessageDialogResultHandler;->mActivity:Lcom/sonymobile/cinemapro/CinemaProActivity;

    if-eqz p0, :cond_2

    .line 129
    invoke-virtual {p0}, Lcom/sonymobile/cinemapro/CinemaProActivity;->finish()V

    :cond_2
    :goto_0
    return-void
.end method


# virtual methods
.method public onClick(Lcom/sonymobile/cinemapro/view/messagedialog/MessageDialogRequest;I)V
    .locals 3

    .line 42
    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "message dialog click: "

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    filled-new-array {v0}, [Ljava/lang/String;

    move-result-object v0

    invoke-static {v0}, Lcom/sonymobile/cinemapro/common/util/CamLog;->d([Ljava/lang/String;)V

    if-nez p1, :cond_0

    return-void

    .line 47
    :cond_0
    sget-object v0, Lcom/sonymobile/cinemapro/view/messagedialog/MessageDialogResultHandler$1;->$SwitchMap$com$sonymobile$cinemapro$view$messagedialog$DialogId:[I

    iget-object p1, p1, Lcom/sonymobile/cinemapro/view/messagedialog/MessageDialogRequest;->mDialogId:Lcom/sonymobile/cinemapro/view/messagedialog/DialogId;

    invoke-virtual {p1}, Lcom/sonymobile/cinemapro/view/messagedialog/DialogId;->ordinal()I

    move-result p1

    aget p1, v0, p1

    const/4 v0, -0x1

    const/4 v1, 0x1

    if-eq p1, v1, :cond_3

    const/4 v2, 0x2

    if-eq p1, v2, :cond_3

    const/4 v1, 0x3

    if-eq p1, v1, :cond_1

    goto :goto_0

    .line 63
    :cond_1
    iget-object p0, p0, Lcom/sonymobile/cinemapro/view/messagedialog/MessageDialogResultHandler;->mActivity:Lcom/sonymobile/cinemapro/CinemaProActivity;

    if-eqz p0, :cond_5

    if-eq p2, v0, :cond_2

    const/4 p1, -0x3

    if-ne p2, p1, :cond_5

    .line 65
    :cond_2
    sget-object p1, Lcom/sonymobile/cinemapro/view/messagedialog/DialogId;->ACCEPT_PRIVACY_POLICY:Lcom/sonymobile/cinemapro/view/messagedialog/DialogId;

    invoke-virtual {p0, p1}, Lcom/sonymobile/cinemapro/CinemaProActivity;->requestShowDialog(Lcom/sonymobile/cinemapro/view/messagedialog/DialogId;)V

    goto :goto_0

    :cond_3
    if-ne p2, v0, :cond_4

    .line 51
    invoke-static {v1}, Lcom/sonymobile/cinemapro/research/idd/IddUtil;->setIddEnabled(Z)V

    .line 52
    invoke-static {}, Lcom/sonymobile/cinemapro/setting/CinemaSettings;->getInstance()Lcom/sonymobile/cinemapro/setting/CinemaSettings;

    move-result-object p0

    sget-object p1, Lcom/sonymobile/cinemapro/setting/CinemaSettingKeys;->KEY_ACCEPT_CTA_PRIVACY_POLICY:Lcom/sonymobile/cinemapro/setting/CinemaSettingKeys$Key;

    .line 53
    invoke-static {v1}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object p2

    .line 52
    invoke-virtual {p0, p1, p2}, Lcom/sonymobile/cinemapro/setting/CinemaSettings;->set(Lcom/sonymobile/cinemapro/setting/CinemaSettingKeys$Key;Ljava/lang/Object;)V

    .line 54
    invoke-static {}, Lcom/sonymobile/cinemapro/setting/CinemaSettings;->getInstance()Lcom/sonymobile/cinemapro/setting/CinemaSettings;

    move-result-object p0

    invoke-virtual {p0}, Lcom/sonymobile/cinemapro/setting/CinemaSettings;->apply()V

    goto :goto_0

    :cond_4
    const/4 p0, -0x2

    if-ne p2, p0, :cond_5

    const/4 p0, 0x0

    .line 56
    invoke-static {p0}, Lcom/sonymobile/cinemapro/research/idd/IddUtil;->setIddEnabled(Z)V

    .line 57
    invoke-static {}, Lcom/sonymobile/cinemapro/setting/CinemaSettings;->getInstance()Lcom/sonymobile/cinemapro/setting/CinemaSettings;

    move-result-object p1

    sget-object p2, Lcom/sonymobile/cinemapro/setting/CinemaSettingKeys;->KEY_ACCEPT_CTA_PRIVACY_POLICY:Lcom/sonymobile/cinemapro/setting/CinemaSettingKeys$Key;

    .line 58
    invoke-static {p0}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object p0

    .line 57
    invoke-virtual {p1, p2, p0}, Lcom/sonymobile/cinemapro/setting/CinemaSettings;->set(Lcom/sonymobile/cinemapro/setting/CinemaSettingKeys$Key;Ljava/lang/Object;)V

    .line 59
    invoke-static {}, Lcom/sonymobile/cinemapro/setting/CinemaSettings;->getInstance()Lcom/sonymobile/cinemapro/setting/CinemaSettings;

    move-result-object p0

    invoke-virtual {p0}, Lcom/sonymobile/cinemapro/setting/CinemaSettings;->apply()V

    :cond_5
    :goto_0
    return-void
.end method

.method public onDismiss(Lcom/sonymobile/cinemapro/view/messagedialog/MessageDialogRequest;)V
    .locals 2

    .line 75
    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "message dialog dismiss: "

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    filled-new-array {v0}, [Ljava/lang/String;

    move-result-object v0

    invoke-static {v0}, Lcom/sonymobile/cinemapro/common/util/CamLog;->d([Ljava/lang/String;)V

    if-nez p1, :cond_0

    return-void

    .line 80
    :cond_0
    sget-object v0, Lcom/sonymobile/cinemapro/view/messagedialog/MessageDialogResultHandler$1;->$SwitchMap$com$sonymobile$cinemapro$view$messagedialog$DialogId:[I

    iget-object p1, p1, Lcom/sonymobile/cinemapro/view/messagedialog/MessageDialogRequest;->mDialogId:Lcom/sonymobile/cinemapro/view/messagedialog/DialogId;

    invoke-virtual {p1}, Lcom/sonymobile/cinemapro/view/messagedialog/DialogId;->ordinal()I

    move-result p1

    aget p1, v0, p1

    packed-switch p1, :pswitch_data_0

    goto :goto_0

    .line 109
    :pswitch_0
    iget-object p0, p0, Lcom/sonymobile/cinemapro/view/messagedialog/MessageDialogResultHandler;->mStateMachine:Lcom/sonymobile/cinemapro/controller/StateMachine;

    sget-object p1, Lcom/sonymobile/cinemapro/controller/StateMachine$TransitterEvent;->EVENT_DIALOG_CLOSED:Lcom/sonymobile/cinemapro/controller/StateMachine$TransitterEvent;

    sget-object v0, Lcom/sonymobile/cinemapro/view/messagedialog/UiComponentKind;->NOTICE_DIALOG:Lcom/sonymobile/cinemapro/view/messagedialog/UiComponentKind;

    filled-new-array {v0}, [Ljava/lang/Object;

    move-result-object v0

    invoke-virtual {p0, p1, v0}, Lcom/sonymobile/cinemapro/controller/StateMachine;->sendEvent(Lcom/sonymobile/cinemapro/controller/StateMachine$TransitterEvent;[Ljava/lang/Object;)V

    goto :goto_0

    .line 99
    :pswitch_1
    iget-object p0, p0, Lcom/sonymobile/cinemapro/view/messagedialog/MessageDialogResultHandler;->mStateMachine:Lcom/sonymobile/cinemapro/controller/StateMachine;

    sget-object p1, Lcom/sonymobile/cinemapro/controller/StateMachine$TransitterEvent;->EVENT_DIALOG_CLOSED:Lcom/sonymobile/cinemapro/controller/StateMachine$TransitterEvent;

    sget-object v0, Lcom/sonymobile/cinemapro/view/messagedialog/UiComponentKind;->FATAL_ALERT_DIALOG:Lcom/sonymobile/cinemapro/view/messagedialog/UiComponentKind;

    filled-new-array {v0}, [Ljava/lang/Object;

    move-result-object v0

    invoke-virtual {p0, p1, v0}, Lcom/sonymobile/cinemapro/controller/StateMachine;->sendEvent(Lcom/sonymobile/cinemapro/controller/StateMachine$TransitterEvent;[Ljava/lang/Object;)V

    goto :goto_0

    .line 91
    :pswitch_2
    invoke-direct {p0}, Lcom/sonymobile/cinemapro/view/messagedialog/MessageDialogResultHandler;->exitByError()V

    goto :goto_0

    :pswitch_3
    const/4 p1, 0x1

    .line 86
    invoke-static {p1}, Lcom/sonymobile/cinemapro/util/capability/PlatformCapability;->setDeviceError(Z)V

    .line 87
    invoke-direct {p0}, Lcom/sonymobile/cinemapro/view/messagedialog/MessageDialogResultHandler;->exitByError()V

    :goto_0
    return-void

    nop

    :pswitch_data_0
    .packed-switch 0x4
        :pswitch_3
        :pswitch_3
        :pswitch_3
        :pswitch_3
        :pswitch_2
        :pswitch_1
        :pswitch_1
        :pswitch_1
        :pswitch_1
        :pswitch_1
        :pswitch_0
        :pswitch_0
        :pswitch_0
        :pswitch_0
        :pswitch_0
        :pswitch_0
    .end packed-switch
.end method

.method public onOpened(Lcom/sonymobile/cinemapro/view/messagedialog/MessageDialogRequest;)V
    .locals 0

    return-void
.end method
