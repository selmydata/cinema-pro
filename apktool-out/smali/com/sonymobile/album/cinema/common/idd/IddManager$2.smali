.class Lcom/sonymobile/album/cinema/common/idd/IddManager$2;
.super Ljava/lang/Object;
.source "IddManager.java"

# interfaces
.implements Landroid/os/Handler$Callback;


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
.method constructor <init>(Lcom/sonymobile/album/cinema/common/idd/IddManager;)V
    .locals 0

    .line 147
    iput-object p1, p0, Lcom/sonymobile/album/cinema/common/idd/IddManager$2;->this$0:Lcom/sonymobile/album/cinema/common/idd/IddManager;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public handleMessage(Landroid/os/Message;)Z
    .locals 1

    .line 150
    iget-object v0, p0, Lcom/sonymobile/album/cinema/common/idd/IddManager$2;->this$0:Lcom/sonymobile/album/cinema/common/idd/IddManager;

    invoke-static {v0}, Lcom/sonymobile/album/cinema/common/idd/IddManager;->-$$Nest$fgetmIsSupported(Lcom/sonymobile/album/cinema/common/idd/IddManager;)Z

    move-result v0

    if-eqz v0, :cond_0

    iget-object v0, p1, Landroid/os/Message;->obj:Ljava/lang/Object;

    if-eqz v0, :cond_0

    .line 151
    iget-object p0, p0, Lcom/sonymobile/album/cinema/common/idd/IddManager$2;->this$0:Lcom/sonymobile/album/cinema/common/idd/IddManager;

    iget-object p1, p1, Landroid/os/Message;->obj:Ljava/lang/Object;

    check-cast p1, Lcom/sonymobile/album/cinema/common/idd/IddEvent;

    invoke-static {p0, p1}, Lcom/sonymobile/album/cinema/common/idd/IddManager;->-$$Nest$maddAppData(Lcom/sonymobile/album/cinema/common/idd/IddManager;Lcom/sonymobile/album/cinema/common/idd/IddEvent;)V

    :cond_0
    const/4 p0, 0x1

    return p0
.end method
