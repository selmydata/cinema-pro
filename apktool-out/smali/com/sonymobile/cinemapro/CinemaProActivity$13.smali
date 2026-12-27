.class Lcom/sonymobile/cinemapro/CinemaProActivity$13;
.super Ljava/lang/Object;
.source "CinemaProActivity.java"

# interfaces
.implements Lcom/sonyericsson/cameracommon/activity/OnActivityResultListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/sonymobile/cinemapro/CinemaProActivity;->checkAndRequestSelfPermissions(I[Ljava/lang/String;Lcom/sonymobile/cinemapro/CinemaProActivity$PermissionCheckCallback;)Z
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lcom/sonymobile/cinemapro/CinemaProActivity;

.field final synthetic val$callback:Lcom/sonymobile/cinemapro/CinemaProActivity$PermissionCheckCallback;

.field final synthetic val$permissions:[Ljava/lang/String;


# direct methods
.method constructor <init>(Lcom/sonymobile/cinemapro/CinemaProActivity;[Ljava/lang/String;Lcom/sonymobile/cinemapro/CinemaProActivity$PermissionCheckCallback;)V
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()V"
        }
    .end annotation

    .line 2160
    iput-object p1, p0, Lcom/sonymobile/cinemapro/CinemaProActivity$13;->this$0:Lcom/sonymobile/cinemapro/CinemaProActivity;

    iput-object p2, p0, Lcom/sonymobile/cinemapro/CinemaProActivity$13;->val$permissions:[Ljava/lang/String;

    iput-object p3, p0, Lcom/sonymobile/cinemapro/CinemaProActivity$13;->val$callback:Lcom/sonymobile/cinemapro/CinemaProActivity$PermissionCheckCallback;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onActivityResult(IILandroid/content/Intent;)Z
    .locals 1

    .line 2168
    sget-boolean p3, Lcom/sonymobile/cinemapro/common/util/CamLog;->VERBOSE:Z

    if-eqz p3, :cond_0

    new-instance p3, Ljava/lang/StringBuilder;

    const-string v0, "RequestPermissionActivity requestCode="

    invoke-direct {p3, v0}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {p3, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object p3

    const-string v0, ", result="

    invoke-virtual {p3, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p3

    invoke-virtual {p3, p2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object p3

    invoke-virtual {p3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p3

    filled-new-array {p3}, [Ljava/lang/String;

    move-result-object p3

    invoke-static {p3}, Lcom/sonymobile/cinemapro/common/util/CamLog;->d([Ljava/lang/String;)V

    :cond_0
    const/16 p3, 0xc

    if-eq p1, p3, :cond_1

    goto :goto_0

    :cond_1
    const/4 p1, -0x1

    if-ne p2, p1, :cond_3

    .line 2177
    iget-object p1, p0, Lcom/sonymobile/cinemapro/CinemaProActivity$13;->this$0:Lcom/sonymobile/cinemapro/CinemaProActivity;

    iget-object p2, p0, Lcom/sonymobile/cinemapro/CinemaProActivity$13;->val$permissions:[Ljava/lang/String;

    invoke-static {p1, p2}, Lcom/sonyericsson/cameracommon/utility/PermissionsUtil;->arePermissionsGranted(Landroid/content/Context;[Ljava/lang/String;)Z

    move-result p1

    if-nez p1, :cond_2

    .line 2179
    iget-object p1, p0, Lcom/sonymobile/cinemapro/CinemaProActivity$13;->this$0:Lcom/sonymobile/cinemapro/CinemaProActivity;

    invoke-virtual {p1}, Lcom/sonymobile/cinemapro/CinemaProActivity;->finish()V

    goto :goto_0

    .line 2181
    :cond_2
    iget-object p1, p0, Lcom/sonymobile/cinemapro/CinemaProActivity$13;->this$0:Lcom/sonymobile/cinemapro/CinemaProActivity;

    invoke-static {p1}, Lcom/sonymobile/cinemapro/CinemaProActivity;->-$$Nest$msetup(Lcom/sonymobile/cinemapro/CinemaProActivity;)V

    .line 2192
    :cond_3
    :goto_0
    iget-object p1, p0, Lcom/sonymobile/cinemapro/CinemaProActivity$13;->val$callback:Lcom/sonymobile/cinemapro/CinemaProActivity$PermissionCheckCallback;

    if-eqz p1, :cond_4

    .line 2193
    iget-object p0, p0, Lcom/sonymobile/cinemapro/CinemaProActivity$13;->val$permissions:[Ljava/lang/String;

    invoke-interface {p1, p0}, Lcom/sonymobile/cinemapro/CinemaProActivity$PermissionCheckCallback;->onPermissionChecked([Ljava/lang/String;)Z

    :cond_4
    const/4 p0, 0x1

    return p0
.end method
