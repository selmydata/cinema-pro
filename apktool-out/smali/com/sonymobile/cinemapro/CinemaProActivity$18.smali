.class Lcom/sonymobile/cinemapro/CinemaProActivity$18;
.super Ljava/lang/Object;
.source "CinemaProActivity.java"

# interfaces
.implements Lcom/sonyericsson/cameracommon/activity/OnActivityResultListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/sonymobile/cinemapro/CinemaProActivity;->requestLaunchRecallSettingsActivity()V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lcom/sonymobile/cinemapro/CinemaProActivity;


# direct methods
.method constructor <init>(Lcom/sonymobile/cinemapro/CinemaProActivity;)V
    .locals 0

    .line 2921
    iput-object p1, p0, Lcom/sonymobile/cinemapro/CinemaProActivity$18;->this$0:Lcom/sonymobile/cinemapro/CinemaProActivity;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onActivityResult(IILandroid/content/Intent;)Z
    .locals 3

    const/4 v0, 0x0

    if-eqz p3, :cond_0

    .line 2927
    const-string v1, "mr_result"

    invoke-virtual {p3, v1, v0}, Landroid/content/Intent;->getIntExtra(Ljava/lang/String;I)I

    move-result v0

    :cond_0
    const/16 v1, 0x1a

    const/4 v2, 0x1

    if-ne p1, v1, :cond_4

    const/4 p1, -0x1

    if-ne p2, p1, :cond_4

    const/4 p1, 0x3

    if-ne v0, p1, :cond_1

    .line 2934
    iget-object p0, p0, Lcom/sonymobile/cinemapro/CinemaProActivity$18;->this$0:Lcom/sonymobile/cinemapro/CinemaProActivity;

    sget-object p1, Lcom/sonymobile/cinemapro/view/messagedialog/DialogId;->MEMORY_RECALL_SETTING_LOAD_FAILED:Lcom/sonymobile/cinemapro/view/messagedialog/DialogId;

    invoke-virtual {p0, p1}, Lcom/sonymobile/cinemapro/CinemaProActivity;->requestShowDialog(Lcom/sonymobile/cinemapro/view/messagedialog/DialogId;)V

    goto :goto_0

    :cond_1
    const/4 p1, 0x2

    if-ne v0, p1, :cond_4

    .line 2936
    const-string p1, "common_settings"

    const-class p2, Lcom/sonymobile/cinemapro/mr/setting/MrCommonSettings;

    invoke-virtual {p3, p1, p2}, Landroid/content/Intent;->getSerializableExtra(Ljava/lang/String;Ljava/lang/Class;)Ljava/io/Serializable;

    move-result-object p1

    check-cast p1, Lcom/sonymobile/cinemapro/mr/setting/MrCommonSettings;

    .line 2938
    const-string p2, "camera_settings"

    const-class v0, Lcom/sonymobile/cinemapro/mr/setting/MrCameraSettings;

    invoke-virtual {p3, p2, v0}, Landroid/content/Intent;->getSerializableExtra(Ljava/lang/String;Ljava/lang/Class;)Ljava/io/Serializable;

    move-result-object p2

    check-cast p2, Lcom/sonymobile/cinemapro/mr/setting/MrCameraSettings;

    if-eqz p1, :cond_3

    if-eqz p2, :cond_3

    .line 2943
    iget-object v0, p0, Lcom/sonymobile/cinemapro/CinemaProActivity$18;->this$0:Lcom/sonymobile/cinemapro/CinemaProActivity;

    invoke-static {v0, p2}, Lcom/sonymobile/cinemapro/CinemaProActivity;->-$$Nest$mcanMrSettingsBeApplied(Lcom/sonymobile/cinemapro/CinemaProActivity;Lcom/sonymobile/cinemapro/mr/setting/MrCameraSettings;)Z

    move-result v0

    if-nez v0, :cond_2

    return v2

    .line 2948
    :cond_2
    const-string v0, "saved_or_loaded_slot_number"

    .line 2949
    invoke-virtual {p3, v0}, Landroid/content/Intent;->getStringExtra(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p3

    .line 2950
    iget-object v0, p0, Lcom/sonymobile/cinemapro/CinemaProActivity$18;->this$0:Lcom/sonymobile/cinemapro/CinemaProActivity;

    invoke-static {v0, p1}, Lcom/sonymobile/cinemapro/CinemaProActivity;->-$$Nest$mapplyMRCommonSettings(Lcom/sonymobile/cinemapro/CinemaProActivity;Lcom/sonymobile/cinemapro/mr/setting/MrCommonSettings;)V

    .line 2951
    iget-object p1, p0, Lcom/sonymobile/cinemapro/CinemaProActivity$18;->this$0:Lcom/sonymobile/cinemapro/CinemaProActivity;

    invoke-static {p1, p2}, Lcom/sonymobile/cinemapro/CinemaProActivity;->-$$Nest$mapplyMRCameraSettings(Lcom/sonymobile/cinemapro/CinemaProActivity;Lcom/sonymobile/cinemapro/mr/setting/MrCameraSettings;)V

    .line 2952
    iget-object p0, p0, Lcom/sonymobile/cinemapro/CinemaProActivity$18;->this$0:Lcom/sonymobile/cinemapro/CinemaProActivity;

    invoke-static {p0}, Lcom/sonymobile/cinemapro/CinemaProActivity;->-$$Nest$fgetmViewBinder(Lcom/sonymobile/cinemapro/CinemaProActivity;)Lcom/sonymobile/cinemapro/view/ViewBinder;

    move-result-object p0

    sget-object p1, Lcom/sonymobile/cinemapro/view/messagedialog/DialogId;->MEMORY_RECALL_SETTING_LOADED_SUCCESSFUL:Lcom/sonymobile/cinemapro/view/messagedialog/DialogId;

    .line 2954
    invoke-static {p3}, Ljava/util/Objects;->requireNonNull(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p2

    filled-new-array {p2}, [Ljava/lang/Object;

    move-result-object p2

    .line 2952
    invoke-virtual {p0, p1, p2}, Lcom/sonymobile/cinemapro/view/ViewBinder;->showMessageDialog(Lcom/sonymobile/cinemapro/view/messagedialog/DialogId;[Ljava/lang/Object;)V

    .line 2955
    invoke-static {}, Lcom/sonymobile/cinemapro/research/ResearchUtil;->getInstance()Lcom/sonymobile/cinemapro/research/ResearchUtil;

    move-result-object p0

    sget-object p1, Lcom/sonymobile/cinemapro/research/parameters/Event$ChangeSettingAction;->SET:Lcom/sonymobile/cinemapro/research/parameters/Event$ChangeSettingAction;

    .line 2956
    invoke-virtual {p1}, Lcom/sonymobile/cinemapro/research/parameters/Event$ChangeSettingAction;->toString()Ljava/lang/String;

    move-result-object p1

    sget-object p2, Lcom/sonymobile/cinemapro/research/parameters/Event$MemoryOrRecall;->RECALL:Lcom/sonymobile/cinemapro/research/parameters/Event$MemoryOrRecall;

    .line 2957
    invoke-virtual {p2}, Lcom/sonymobile/cinemapro/research/parameters/Event$MemoryOrRecall;->toString()Ljava/lang/String;

    move-result-object p2

    .line 2955
    invoke-virtual {p0, p1, p2}, Lcom/sonymobile/cinemapro/research/ResearchUtil;->sendMemoryEvent(Ljava/lang/String;Ljava/lang/String;)V

    goto :goto_0

    .line 2941
    :cond_3
    new-instance p0, Ljava/lang/IllegalArgumentException;

    const-string p1, "settings cannot be null"

    invoke-direct {p0, p1}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    throw p0

    :cond_4
    :goto_0
    return v2
.end method
