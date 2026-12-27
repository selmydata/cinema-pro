.class Lcom/sonyericsson/mediaproxy/playerservice/manager/playanywhere/PlayAnywherePlayerServiceCreator$1;
.super Ljava/lang/Object;
.source "PlayAnywherePlayerServiceCreator.java"

# interfaces
.implements Landroid/content/ServiceConnection;


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/sonyericsson/mediaproxy/playerservice/manager/playanywhere/PlayAnywherePlayerServiceCreator;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lcom/sonyericsson/mediaproxy/playerservice/manager/playanywhere/PlayAnywherePlayerServiceCreator;


# direct methods
.method constructor <init>(Lcom/sonyericsson/mediaproxy/playerservice/manager/playanywhere/PlayAnywherePlayerServiceCreator;)V
    .locals 0

    .line 38
    iput-object p1, p0, Lcom/sonyericsson/mediaproxy/playerservice/manager/playanywhere/PlayAnywherePlayerServiceCreator$1;->this$0:Lcom/sonyericsson/mediaproxy/playerservice/manager/playanywhere/PlayAnywherePlayerServiceCreator;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onServiceConnected(Landroid/content/ComponentName;Landroid/os/IBinder;)V
    .locals 0

    .line 47
    iget-object p1, p0, Lcom/sonyericsson/mediaproxy/playerservice/manager/playanywhere/PlayAnywherePlayerServiceCreator$1;->this$0:Lcom/sonyericsson/mediaproxy/playerservice/manager/playanywhere/PlayAnywherePlayerServiceCreator;

    invoke-static {p2}, Lcom/sonyericsson/mediaproxy/playerservice/IPlayerService$Stub;->asInterface(Landroid/os/IBinder;)Lcom/sonyericsson/mediaproxy/playerservice/IPlayerService;

    move-result-object p2

    invoke-static {p1, p2}, Lcom/sonyericsson/mediaproxy/playerservice/manager/playanywhere/PlayAnywherePlayerServiceCreator;->access$002(Lcom/sonyericsson/mediaproxy/playerservice/manager/playanywhere/PlayAnywherePlayerServiceCreator;Lcom/sonyericsson/mediaproxy/playerservice/IPlayerService;)Lcom/sonyericsson/mediaproxy/playerservice/IPlayerService;

    .line 50
    :try_start_0
    iget-object p1, p0, Lcom/sonyericsson/mediaproxy/playerservice/manager/playanywhere/PlayAnywherePlayerServiceCreator$1;->this$0:Lcom/sonyericsson/mediaproxy/playerservice/manager/playanywhere/PlayAnywherePlayerServiceCreator;

    invoke-static {p1}, Lcom/sonyericsson/mediaproxy/playerservice/manager/playanywhere/PlayAnywherePlayerServiceCreator;->access$000(Lcom/sonyericsson/mediaproxy/playerservice/manager/playanywhere/PlayAnywherePlayerServiceCreator;)Lcom/sonyericsson/mediaproxy/playerservice/IPlayerService;

    move-result-object p1

    iget-object p2, p0, Lcom/sonyericsson/mediaproxy/playerservice/manager/playanywhere/PlayAnywherePlayerServiceCreator$1;->this$0:Lcom/sonyericsson/mediaproxy/playerservice/manager/playanywhere/PlayAnywherePlayerServiceCreator;

    invoke-static {p2}, Lcom/sonyericsson/mediaproxy/playerservice/manager/playanywhere/PlayAnywherePlayerServiceCreator;->access$100(Lcom/sonyericsson/mediaproxy/playerservice/manager/playanywhere/PlayAnywherePlayerServiceCreator;)Ljava/lang/String;

    move-result-object p2

    invoke-interface {p1, p2}, Lcom/sonyericsson/mediaproxy/playerservice/IPlayerService;->setPlayerId(Ljava/lang/String;)V
    :try_end_0
    .catch Landroid/os/RemoteException; {:try_start_0 .. :try_end_0} :catch_0

    .line 56
    iget-object p1, p0, Lcom/sonyericsson/mediaproxy/playerservice/manager/playanywhere/PlayAnywherePlayerServiceCreator$1;->this$0:Lcom/sonyericsson/mediaproxy/playerservice/manager/playanywhere/PlayAnywherePlayerServiceCreator;

    invoke-static {p1}, Lcom/sonyericsson/mediaproxy/playerservice/manager/playanywhere/PlayAnywherePlayerServiceCreator;->access$200(Lcom/sonyericsson/mediaproxy/playerservice/manager/playanywhere/PlayAnywherePlayerServiceCreator;)Lcom/sonyericsson/mediaproxy/playerservice/manager/PlayerServiceManager$PlayerServiceListener;

    move-result-object p1

    if-eqz p1, :cond_0

    .line 58
    iget-object p2, p0, Lcom/sonyericsson/mediaproxy/playerservice/manager/playanywhere/PlayAnywherePlayerServiceCreator$1;->this$0:Lcom/sonyericsson/mediaproxy/playerservice/manager/playanywhere/PlayAnywherePlayerServiceCreator;

    invoke-virtual {p2}, Lcom/sonyericsson/mediaproxy/playerservice/manager/playanywhere/PlayAnywherePlayerServiceCreator;->getRequestId()I

    move-result p2

    iget-object p0, p0, Lcom/sonyericsson/mediaproxy/playerservice/manager/playanywhere/PlayAnywherePlayerServiceCreator$1;->this$0:Lcom/sonyericsson/mediaproxy/playerservice/manager/playanywhere/PlayAnywherePlayerServiceCreator;

    invoke-static {p0}, Lcom/sonyericsson/mediaproxy/playerservice/manager/playanywhere/PlayAnywherePlayerServiceCreator;->access$000(Lcom/sonyericsson/mediaproxy/playerservice/manager/playanywhere/PlayAnywherePlayerServiceCreator;)Lcom/sonyericsson/mediaproxy/playerservice/IPlayerService;

    move-result-object p0

    invoke-interface {p1, p2, p0}, Lcom/sonyericsson/mediaproxy/playerservice/manager/PlayerServiceManager$PlayerServiceListener;->onPlayerCreated(ILcom/sonyericsson/mediaproxy/playerservice/IPlayerService;)V

    :cond_0
    return-void

    .line 52
    :catch_0
    const-string p0, "MediaProxyPlayerService"

    const-string p1, "Failed to setup PlayAnywhere Player!"

    invoke-static {p0, p1}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    return-void
.end method

.method public onServiceDisconnected(Landroid/content/ComponentName;)V
    .locals 1

    .line 69
    iget-object p1, p0, Lcom/sonyericsson/mediaproxy/playerservice/manager/playanywhere/PlayAnywherePlayerServiceCreator$1;->this$0:Lcom/sonyericsson/mediaproxy/playerservice/manager/playanywhere/PlayAnywherePlayerServiceCreator;

    invoke-static {p1}, Lcom/sonyericsson/mediaproxy/playerservice/manager/playanywhere/PlayAnywherePlayerServiceCreator;->access$300(Lcom/sonyericsson/mediaproxy/playerservice/manager/playanywhere/PlayAnywherePlayerServiceCreator;)Lcom/sonyericsson/mediaproxy/playerservice/manager/PlayerServiceManager$PlayerServiceListener;

    move-result-object p1

    if-eqz p1, :cond_0

    .line 71
    iget-object v0, p0, Lcom/sonyericsson/mediaproxy/playerservice/manager/playanywhere/PlayAnywherePlayerServiceCreator$1;->this$0:Lcom/sonyericsson/mediaproxy/playerservice/manager/playanywhere/PlayAnywherePlayerServiceCreator;

    invoke-virtual {v0}, Lcom/sonyericsson/mediaproxy/playerservice/manager/playanywhere/PlayAnywherePlayerServiceCreator;->getRequestId()I

    move-result v0

    iget-object p0, p0, Lcom/sonyericsson/mediaproxy/playerservice/manager/playanywhere/PlayAnywherePlayerServiceCreator$1;->this$0:Lcom/sonyericsson/mediaproxy/playerservice/manager/playanywhere/PlayAnywherePlayerServiceCreator;

    invoke-static {p0}, Lcom/sonyericsson/mediaproxy/playerservice/manager/playanywhere/PlayAnywherePlayerServiceCreator;->access$000(Lcom/sonyericsson/mediaproxy/playerservice/manager/playanywhere/PlayAnywherePlayerServiceCreator;)Lcom/sonyericsson/mediaproxy/playerservice/IPlayerService;

    move-result-object p0

    invoke-interface {p1, v0, p0}, Lcom/sonyericsson/mediaproxy/playerservice/manager/PlayerServiceManager$PlayerServiceListener;->onPlayerDisconnected(ILcom/sonyericsson/mediaproxy/playerservice/IPlayerService;)V

    :cond_0
    return-void
.end method
