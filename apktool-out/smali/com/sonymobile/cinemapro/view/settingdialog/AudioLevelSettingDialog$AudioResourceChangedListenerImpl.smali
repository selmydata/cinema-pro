.class Lcom/sonymobile/cinemapro/view/settingdialog/AudioLevelSettingDialog$AudioResourceChangedListenerImpl;
.super Ljava/lang/Object;
.source "AudioLevelSettingDialog.java"

# interfaces
.implements Lcom/sonymobile/cinemapro/recorder/AudioDeviceManager$AudioResourceChangedListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/sonymobile/cinemapro/view/settingdialog/AudioLevelSettingDialog;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x2
    name = "AudioResourceChangedListenerImpl"
.end annotation


# instance fields
.field final synthetic this$0:Lcom/sonymobile/cinemapro/view/settingdialog/AudioLevelSettingDialog;


# direct methods
.method private constructor <init>(Lcom/sonymobile/cinemapro/view/settingdialog/AudioLevelSettingDialog;)V
    .locals 0

    .line 340
    iput-object p1, p0, Lcom/sonymobile/cinemapro/view/settingdialog/AudioLevelSettingDialog$AudioResourceChangedListenerImpl;->this$0:Lcom/sonymobile/cinemapro/view/settingdialog/AudioLevelSettingDialog;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method synthetic constructor <init>(Lcom/sonymobile/cinemapro/view/settingdialog/AudioLevelSettingDialog;Lcom/sonymobile/cinemapro/view/settingdialog/AudioLevelSettingDialog$AudioResourceChangedListenerImpl-IA;)V
    .locals 0

    invoke-direct {p0, p1}, Lcom/sonymobile/cinemapro/view/settingdialog/AudioLevelSettingDialog$AudioResourceChangedListenerImpl;-><init>(Lcom/sonymobile/cinemapro/view/settingdialog/AudioLevelSettingDialog;)V

    return-void
.end method


# virtual methods
.method public onAudioResourceChanged()V
    .locals 0

    .line 345
    iget-object p0, p0, Lcom/sonymobile/cinemapro/view/settingdialog/AudioLevelSettingDialog$AudioResourceChangedListenerImpl;->this$0:Lcom/sonymobile/cinemapro/view/settingdialog/AudioLevelSettingDialog;

    invoke-static {p0}, Lcom/sonymobile/cinemapro/view/settingdialog/AudioLevelSettingDialog;->-$$Nest$mUpdateMicSetting(Lcom/sonymobile/cinemapro/view/settingdialog/AudioLevelSettingDialog;)V

    return-void
.end method
