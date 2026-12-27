.class Lcom/sonymobile/cinemapro/CinemaProActivity$19;
.super Ljava/lang/Object;
.source "CinemaProActivity.java"

# interfaces
.implements Lcom/sonyericsson/cameracommon/activity/OnActivityResultListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/sonymobile/cinemapro/CinemaProActivity;->requestLaunchSaveSettingsActivity()V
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

    .line 2973
    iput-object p1, p0, Lcom/sonymobile/cinemapro/CinemaProActivity$19;->this$0:Lcom/sonymobile/cinemapro/CinemaProActivity;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onActivityResult(IILandroid/content/Intent;)Z
    .locals 3

    const/4 v0, 0x0

    if-eqz p3, :cond_0

    .line 2979
    const-string v1, "mr_result"

    invoke-virtual {p3, v1, v0}, Landroid/content/Intent;->getIntExtra(Ljava/lang/String;I)I

    move-result v0

    :cond_0
    const/16 v1, 0x19

    const/4 v2, 0x1

    if-ne p1, v1, :cond_1

    const/4 p1, -0x1

    if-ne p2, p1, :cond_1

    if-ne v0, v2, :cond_1

    .line 2986
    const-string p1, "saved_or_loaded_slot_number"

    invoke-virtual {p3, p1}, Landroid/content/Intent;->getStringExtra(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p1

    .line 2987
    iget-object p0, p0, Lcom/sonymobile/cinemapro/CinemaProActivity$19;->this$0:Lcom/sonymobile/cinemapro/CinemaProActivity;

    invoke-static {p0}, Lcom/sonymobile/cinemapro/CinemaProActivity;->-$$Nest$fgetmViewBinder(Lcom/sonymobile/cinemapro/CinemaProActivity;)Lcom/sonymobile/cinemapro/view/ViewBinder;

    move-result-object p0

    sget-object p2, Lcom/sonymobile/cinemapro/view/messagedialog/DialogId;->MEMORY_RECALL_SETTING_SAVED_SUCCESSFUL:Lcom/sonymobile/cinemapro/view/messagedialog/DialogId;

    .line 2989
    invoke-static {p1}, Ljava/util/Objects;->requireNonNull(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p1

    filled-new-array {p1}, [Ljava/lang/Object;

    move-result-object p1

    .line 2987
    invoke-virtual {p0, p2, p1}, Lcom/sonymobile/cinemapro/view/ViewBinder;->showMessageDialog(Lcom/sonymobile/cinemapro/view/messagedialog/DialogId;[Ljava/lang/Object;)V

    .line 2990
    invoke-static {}, Lcom/sonymobile/cinemapro/research/ResearchUtil;->getInstance()Lcom/sonymobile/cinemapro/research/ResearchUtil;

    move-result-object p0

    sget-object p1, Lcom/sonymobile/cinemapro/research/parameters/Event$ChangeSettingAction;->SET:Lcom/sonymobile/cinemapro/research/parameters/Event$ChangeSettingAction;

    .line 2991
    invoke-virtual {p1}, Lcom/sonymobile/cinemapro/research/parameters/Event$ChangeSettingAction;->toString()Ljava/lang/String;

    move-result-object p1

    sget-object p2, Lcom/sonymobile/cinemapro/research/parameters/Event$MemoryOrRecall;->MEMORY:Lcom/sonymobile/cinemapro/research/parameters/Event$MemoryOrRecall;

    .line 2992
    invoke-virtual {p2}, Lcom/sonymobile/cinemapro/research/parameters/Event$MemoryOrRecall;->toString()Ljava/lang/String;

    move-result-object p2

    .line 2990
    invoke-virtual {p0, p1, p2}, Lcom/sonymobile/cinemapro/research/ResearchUtil;->sendMemoryEvent(Ljava/lang/String;Ljava/lang/String;)V

    :cond_1
    return v2
.end method
