.class Lcom/sonymobile/cinemapro/CinemaProFirstBootActivity$3;
.super Ljava/lang/Object;
.source "CinemaProFirstBootActivity.java"

# interfaces
.implements Lcom/sonymobile/cinemapro/view/tutorial/TutorialController$OnClickButtonListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/sonymobile/cinemapro/CinemaProFirstBootActivity;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lcom/sonymobile/cinemapro/CinemaProFirstBootActivity;


# direct methods
.method constructor <init>(Lcom/sonymobile/cinemapro/CinemaProFirstBootActivity;)V
    .locals 0

    .line 172
    iput-object p1, p0, Lcom/sonymobile/cinemapro/CinemaProFirstBootActivity$3;->this$0:Lcom/sonymobile/cinemapro/CinemaProFirstBootActivity;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onClose(Ljava/util/List;)V
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/List<",
            "Lcom/sonymobile/cinemapro/view/tutorial/TutorialType;",
            ">;)V"
        }
    .end annotation

    .line 176
    iget-object p1, p0, Lcom/sonymobile/cinemapro/CinemaProFirstBootActivity$3;->this$0:Lcom/sonymobile/cinemapro/CinemaProFirstBootActivity;

    invoke-static {p1}, Lcom/sonymobile/cinemapro/CinemaProFirstBootActivity;->-$$Nest$fgetmTutorial(Lcom/sonymobile/cinemapro/CinemaProFirstBootActivity;)Lcom/sonymobile/cinemapro/view/tutorial/TutorialController;

    move-result-object p1

    invoke-virtual {p1}, Lcom/sonymobile/cinemapro/view/tutorial/TutorialController;->close()V

    .line 177
    iget-object p1, p0, Lcom/sonymobile/cinemapro/CinemaProFirstBootActivity$3;->this$0:Lcom/sonymobile/cinemapro/CinemaProFirstBootActivity;

    invoke-static {}, Lcom/sonymobile/cinemapro/CinemaProFirstBootActivity;->-$$Nest$sfgetNOTIFICATION_PERMISSION()[Ljava/lang/String;

    move-result-object v0

    invoke-static {p1, v0}, Lcom/sonyericsson/cameracommon/utility/PermissionsUtil;->arePermissionsGranted(Landroid/content/Context;[Ljava/lang/String;)Z

    move-result p1

    if-nez p1, :cond_0

    .line 179
    invoke-static {}, Lcom/sonymobile/cinemapro/setting/CinemaSettings;->getInstance()Lcom/sonymobile/cinemapro/setting/CinemaSettings;

    move-result-object p1

    sget-object v0, Lcom/sonymobile/cinemapro/setting/CinemaSettingKeys;->KEY_REQUEST_TUTORIAL:Lcom/sonymobile/cinemapro/setting/CinemaSettingKeys$Key;

    invoke-virtual {p1, v0}, Lcom/sonymobile/cinemapro/setting/CinemaSettings;->get(Lcom/sonymobile/cinemapro/setting/CinemaSettingKeys$Key;)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Ljava/lang/Boolean;

    invoke-virtual {p1}, Ljava/lang/Boolean;->booleanValue()Z

    move-result p1

    if-nez p1, :cond_0

    .line 180
    iget-object p0, p0, Lcom/sonymobile/cinemapro/CinemaProFirstBootActivity$3;->this$0:Lcom/sonymobile/cinemapro/CinemaProFirstBootActivity;

    invoke-static {}, Lcom/sonymobile/cinemapro/CinemaProFirstBootActivity;->-$$Nest$sfgetNOTIFICATION_PERMISSION()[Ljava/lang/String;

    move-result-object p1

    const/16 v0, 0x100

    invoke-virtual {p0, p1, v0}, Lcom/sonymobile/cinemapro/CinemaProFirstBootActivity;->requestPermissions([Ljava/lang/String;I)V

    goto :goto_0

    .line 182
    :cond_0
    iget-object p0, p0, Lcom/sonymobile/cinemapro/CinemaProFirstBootActivity$3;->this$0:Lcom/sonymobile/cinemapro/CinemaProFirstBootActivity;

    invoke-static {p0}, Lcom/sonymobile/cinemapro/CinemaProFirstBootActivity;->-$$Nest$msetupCompleted(Lcom/sonymobile/cinemapro/CinemaProFirstBootActivity;)V

    :goto_0
    return-void
.end method
