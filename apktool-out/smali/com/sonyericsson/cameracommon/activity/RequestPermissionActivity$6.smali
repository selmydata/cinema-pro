.class Lcom/sonyericsson/cameracommon/activity/RequestPermissionActivity$6;
.super Ljava/lang/Object;
.source "RequestPermissionActivity.java"

# interfaces
.implements Landroid/content/DialogInterface$OnDismissListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/sonyericsson/cameracommon/activity/RequestPermissionActivity;->showPermissionDialog(ILjava/util/List;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lcom/sonyericsson/cameracommon/activity/RequestPermissionActivity;


# direct methods
.method constructor <init>(Lcom/sonyericsson/cameracommon/activity/RequestPermissionActivity;)V
    .locals 0

    .line 666
    iput-object p1, p0, Lcom/sonyericsson/cameracommon/activity/RequestPermissionActivity$6;->this$0:Lcom/sonyericsson/cameracommon/activity/RequestPermissionActivity;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onDismiss(Landroid/content/DialogInterface;)V
    .locals 0

    .line 669
    iget-object p0, p0, Lcom/sonyericsson/cameracommon/activity/RequestPermissionActivity$6;->this$0:Lcom/sonyericsson/cameracommon/activity/RequestPermissionActivity;

    invoke-static {p0}, Lcom/sonyericsson/cameracommon/activity/RequestPermissionActivity;->-$$Nest$mdismissDialog(Lcom/sonyericsson/cameracommon/activity/RequestPermissionActivity;)V

    return-void
.end method
