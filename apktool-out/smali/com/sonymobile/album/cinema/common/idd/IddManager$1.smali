.class Lcom/sonymobile/album/cinema/common/idd/IddManager$1;
.super Landroid/os/HandlerThread;
.source "IddManager.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/sonymobile/album/cinema/common/idd/IddManager;-><init>(Landroid/content/Context;Ljava/lang/String;Z)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lcom/sonymobile/album/cinema/common/idd/IddManager;


# direct methods
.method constructor <init>(Lcom/sonymobile/album/cinema/common/idd/IddManager;Ljava/lang/String;)V
    .locals 0

    .line 132
    iput-object p1, p0, Lcom/sonymobile/album/cinema/common/idd/IddManager$1;->this$0:Lcom/sonymobile/album/cinema/common/idd/IddManager;

    invoke-direct {p0, p2}, Landroid/os/HandlerThread;-><init>(Ljava/lang/String;)V

    return-void
.end method


# virtual methods
.method protected onLooperPrepared()V
    .locals 1

    .line 135
    invoke-super {p0}, Landroid/os/HandlerThread;->onLooperPrepared()V

    .line 136
    iget-object p0, p0, Lcom/sonymobile/album/cinema/common/idd/IddManager$1;->this$0:Lcom/sonymobile/album/cinema/common/idd/IddManager;

    invoke-static {p0}, Lcom/sonymobile/album/cinema/common/idd/IddManager;->-$$Nest$misIddSupported(Lcom/sonymobile/album/cinema/common/idd/IddManager;)Z

    move-result v0

    invoke-static {p0, v0}, Lcom/sonymobile/album/cinema/common/idd/IddManager;->-$$Nest$fputmIsSupported(Lcom/sonymobile/album/cinema/common/idd/IddManager;Z)V

    return-void
.end method
