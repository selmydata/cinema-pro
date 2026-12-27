.class Lcom/sonymobile/album/cinema/ui/screengrab/ScreenGrabPagerFragment$6;
.super Ljava/lang/Object;
.source "ScreenGrabPagerFragment.java"

# interfaces
.implements Lcom/sonymobile/album/cinema/ui/action/RotateActionTask$Callback;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/sonymobile/album/cinema/ui/screengrab/ScreenGrabPagerFragment;->startRotateAction(ILcom/sonymobile/cinemapro/common/util/idd/value/IddRotateDirection;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lcom/sonymobile/album/cinema/ui/screengrab/ScreenGrabPagerFragment;


# direct methods
.method constructor <init>(Lcom/sonymobile/album/cinema/ui/screengrab/ScreenGrabPagerFragment;)V
    .locals 0

    .line 681
    iput-object p1, p0, Lcom/sonymobile/album/cinema/ui/screengrab/ScreenGrabPagerFragment$6;->this$0:Lcom/sonymobile/album/cinema/ui/screengrab/ScreenGrabPagerFragment;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onContentsAccessFailed(Landroid/content/IntentSender;)V
    .locals 8

    .line 685
    :try_start_0
    iget-object v0, p0, Lcom/sonymobile/album/cinema/ui/screengrab/ScreenGrabPagerFragment$6;->this$0:Lcom/sonymobile/album/cinema/ui/screengrab/ScreenGrabPagerFragment;

    const/4 v6, 0x0

    const/4 v7, 0x0

    const/16 v2, 0x3e8

    const/4 v3, 0x0

    const/4 v4, 0x0

    const/4 v5, 0x0

    move-object v1, p1

    invoke-virtual/range {v0 .. v7}, Lcom/sonymobile/album/cinema/ui/screengrab/ScreenGrabPagerFragment;->startIntentSenderForResult(Landroid/content/IntentSender;ILandroid/content/Intent;IIILandroid/os/Bundle;)V
    :try_end_0
    .catch Landroid/content/IntentSender$SendIntentException; {:try_start_0 .. :try_end_0} :catch_0

    goto :goto_0

    :catch_0
    move-exception p0

    .line 688
    new-instance p1, Ljava/lang/StringBuilder;

    const-string v0, "Failed to rotate the contents. message:"

    invoke-direct {p1, v0}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {p1, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    filled-new-array {p0}, [Ljava/lang/String;

    move-result-object p0

    invoke-static {p0}, Lcom/sonymobile/cinemapro/common/util/CamLog;->e([Ljava/lang/String;)V

    :goto_0
    return-void
.end method
