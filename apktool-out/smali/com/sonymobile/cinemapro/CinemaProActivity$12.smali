.class Lcom/sonymobile/cinemapro/CinemaProActivity$12;
.super Ljava/lang/Object;
.source "CinemaProActivity.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/sonymobile/cinemapro/CinemaProActivity;->checkAndRequestSelfPermissions(I)Z
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lcom/sonymobile/cinemapro/CinemaProActivity;

.field final synthetic val$requestCode:I


# direct methods
.method constructor <init>(Lcom/sonymobile/cinemapro/CinemaProActivity;I)V
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()V"
        }
    .end annotation

    .line 2133
    iput-object p1, p0, Lcom/sonymobile/cinemapro/CinemaProActivity$12;->this$0:Lcom/sonymobile/cinemapro/CinemaProActivity;

    iput p2, p0, Lcom/sonymobile/cinemapro/CinemaProActivity$12;->val$requestCode:I

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .locals 3

    .line 2136
    const-string v0, "CheckAndRequestSelfPermissionsTask run"

    filled-new-array {v0}, [Ljava/lang/String;

    move-result-object v0

    invoke-static {v0}, Lcom/sonymobile/cinemapro/common/util/CamLog;->d([Ljava/lang/String;)V

    .line 2137
    iget-object v0, p0, Lcom/sonymobile/cinemapro/CinemaProActivity$12;->this$0:Lcom/sonymobile/cinemapro/CinemaProActivity;

    iget p0, p0, Lcom/sonymobile/cinemapro/CinemaProActivity$12;->val$requestCode:I

    invoke-static {v0}, Lcom/sonymobile/cinemapro/CinemaProActivity;->-$$Nest$fgetREQUESTED_PERMISSIONS(Lcom/sonymobile/cinemapro/CinemaProActivity;)[Ljava/lang/String;

    move-result-object v1

    const/4 v2, 0x0

    invoke-virtual {v0, p0, v1, v2}, Lcom/sonymobile/cinemapro/CinemaProActivity;->checkAndRequestSelfPermissions(I[Ljava/lang/String;Lcom/sonymobile/cinemapro/CinemaProActivity$PermissionCheckCallback;)Z

    return-void
.end method
