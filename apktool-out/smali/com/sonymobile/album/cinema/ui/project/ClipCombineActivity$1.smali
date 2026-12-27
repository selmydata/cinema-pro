.class Lcom/sonymobile/album/cinema/ui/project/ClipCombineActivity$1;
.super Ljava/lang/Object;
.source "ClipCombineActivity.java"

# interfaces
.implements Lcom/sonymobile/album/cinema/service/VideoCombineChangeListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/sonymobile/album/cinema/ui/project/ClipCombineActivity;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lcom/sonymobile/album/cinema/ui/project/ClipCombineActivity;


# direct methods
.method constructor <init>(Lcom/sonymobile/album/cinema/ui/project/ClipCombineActivity;)V
    .locals 0

    .line 69
    iput-object p1, p0, Lcom/sonymobile/album/cinema/ui/project/ClipCombineActivity$1;->this$0:Lcom/sonymobile/album/cinema/ui/project/ClipCombineActivity;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public asBinder()Landroid/os/IBinder;
    .locals 0

    const/4 p0, 0x0

    return-object p0
.end method

.method public onCompleted(Ljava/lang/String;Landroid/net/Uri;)V
    .locals 2

    .line 93
    iget-object v0, p0, Lcom/sonymobile/album/cinema/ui/project/ClipCombineActivity$1;->this$0:Lcom/sonymobile/album/cinema/ui/project/ClipCombineActivity;

    new-instance v1, Lcom/sonymobile/album/cinema/ui/project/ClipCombineActivity$1$2;

    invoke-direct {v1, p0, p2, p1}, Lcom/sonymobile/album/cinema/ui/project/ClipCombineActivity$1$2;-><init>(Lcom/sonymobile/album/cinema/ui/project/ClipCombineActivity$1;Landroid/net/Uri;Ljava/lang/String;)V

    invoke-virtual {v0, v1}, Lcom/sonymobile/album/cinema/ui/project/ClipCombineActivity;->runOnUiThread(Ljava/lang/Runnable;)V

    return-void
.end method

.method public onError(Ljava/lang/String;I)V
    .locals 2

    .line 109
    iget-object v0, p0, Lcom/sonymobile/album/cinema/ui/project/ClipCombineActivity$1;->this$0:Lcom/sonymobile/album/cinema/ui/project/ClipCombineActivity;

    new-instance v1, Lcom/sonymobile/album/cinema/ui/project/ClipCombineActivity$1$3;

    invoke-direct {v1, p0, p2, p1}, Lcom/sonymobile/album/cinema/ui/project/ClipCombineActivity$1$3;-><init>(Lcom/sonymobile/album/cinema/ui/project/ClipCombineActivity$1;ILjava/lang/String;)V

    invoke-virtual {v0, v1}, Lcom/sonymobile/album/cinema/ui/project/ClipCombineActivity;->runOnUiThread(Ljava/lang/Runnable;)V

    return-void
.end method

.method public onProgress(Ljava/lang/String;II)V
    .locals 1

    .line 78
    iget-object p1, p0, Lcom/sonymobile/album/cinema/ui/project/ClipCombineActivity$1;->this$0:Lcom/sonymobile/album/cinema/ui/project/ClipCombineActivity;

    new-instance v0, Lcom/sonymobile/album/cinema/ui/project/ClipCombineActivity$1$1;

    invoke-direct {v0, p0, p2, p3}, Lcom/sonymobile/album/cinema/ui/project/ClipCombineActivity$1$1;-><init>(Lcom/sonymobile/album/cinema/ui/project/ClipCombineActivity$1;II)V

    invoke-virtual {p1, v0}, Lcom/sonymobile/album/cinema/ui/project/ClipCombineActivity;->runOnUiThread(Ljava/lang/Runnable;)V

    return-void
.end method
