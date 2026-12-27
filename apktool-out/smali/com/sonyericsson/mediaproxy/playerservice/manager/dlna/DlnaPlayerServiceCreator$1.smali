.class Lcom/sonyericsson/mediaproxy/playerservice/manager/dlna/DlnaPlayerServiceCreator$1;
.super Ljava/lang/Object;
.source "DlnaPlayerServiceCreator.java"

# interfaces
.implements Landroid/content/ServiceConnection;


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/sonyericsson/mediaproxy/playerservice/manager/dlna/DlnaPlayerServiceCreator;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lcom/sonyericsson/mediaproxy/playerservice/manager/dlna/DlnaPlayerServiceCreator;


# direct methods
.method constructor <init>(Lcom/sonyericsson/mediaproxy/playerservice/manager/dlna/DlnaPlayerServiceCreator;)V
    .locals 0

    .line 49
    iput-object p1, p0, Lcom/sonyericsson/mediaproxy/playerservice/manager/dlna/DlnaPlayerServiceCreator$1;->this$0:Lcom/sonyericsson/mediaproxy/playerservice/manager/dlna/DlnaPlayerServiceCreator;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onServiceConnected(Landroid/content/ComponentName;Landroid/os/IBinder;)V
    .locals 0

    .line 56
    iget-object p1, p0, Lcom/sonyericsson/mediaproxy/playerservice/manager/dlna/DlnaPlayerServiceCreator$1;->this$0:Lcom/sonyericsson/mediaproxy/playerservice/manager/dlna/DlnaPlayerServiceCreator;

    invoke-static {p2}, Lcom/sonyericsson/mediaproxy/playerservice/IPlayerService$Stub;->asInterface(Landroid/os/IBinder;)Lcom/sonyericsson/mediaproxy/playerservice/IPlayerService;

    move-result-object p2

    invoke-static {p1, p2}, Lcom/sonyericsson/mediaproxy/playerservice/manager/dlna/DlnaPlayerServiceCreator;->access$002(Lcom/sonyericsson/mediaproxy/playerservice/manager/dlna/DlnaPlayerServiceCreator;Lcom/sonyericsson/mediaproxy/playerservice/IPlayerService;)Lcom/sonyericsson/mediaproxy/playerservice/IPlayerService;

    .line 59
    :try_start_0
    iget-object p1, p0, Lcom/sonyericsson/mediaproxy/playerservice/manager/dlna/DlnaPlayerServiceCreator$1;->this$0:Lcom/sonyericsson/mediaproxy/playerservice/manager/dlna/DlnaPlayerServiceCreator;

    invoke-static {p1}, Lcom/sonyericsson/mediaproxy/playerservice/manager/dlna/DlnaPlayerServiceCreator;->access$000(Lcom/sonyericsson/mediaproxy/playerservice/manager/dlna/DlnaPlayerServiceCreator;)Lcom/sonyericsson/mediaproxy/playerservice/IPlayerService;

    move-result-object p1

    invoke-interface {p1}, Lcom/sonyericsson/mediaproxy/playerservice/IPlayerService;->asBinder()Landroid/os/IBinder;

    move-result-object p1

    invoke-interface {p1}, Landroid/os/IBinder;->getInterfaceDescriptor()Ljava/lang/String;

    move-result-object p1

    .line 60
    const-class p2, Lcom/sonyericsson/mediaproxy/playerservice/IPlayerService;

    invoke-virtual {p2}, Ljava/lang/Class;->getName()Ljava/lang/String;

    move-result-object p2

    invoke-virtual {p2, p1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p1

    if-nez p1, :cond_0

    return-void

    .line 63
    :cond_0
    iget-object p1, p0, Lcom/sonyericsson/mediaproxy/playerservice/manager/dlna/DlnaPlayerServiceCreator$1;->this$0:Lcom/sonyericsson/mediaproxy/playerservice/manager/dlna/DlnaPlayerServiceCreator;

    invoke-static {p1}, Lcom/sonyericsson/mediaproxy/playerservice/manager/dlna/DlnaPlayerServiceCreator;->access$000(Lcom/sonyericsson/mediaproxy/playerservice/manager/dlna/DlnaPlayerServiceCreator;)Lcom/sonyericsson/mediaproxy/playerservice/IPlayerService;

    move-result-object p1

    iget-object p2, p0, Lcom/sonyericsson/mediaproxy/playerservice/manager/dlna/DlnaPlayerServiceCreator$1;->this$0:Lcom/sonyericsson/mediaproxy/playerservice/manager/dlna/DlnaPlayerServiceCreator;

    invoke-static {p2}, Lcom/sonyericsson/mediaproxy/playerservice/manager/dlna/DlnaPlayerServiceCreator;->access$100(Lcom/sonyericsson/mediaproxy/playerservice/manager/dlna/DlnaPlayerServiceCreator;)Ljava/lang/String;

    move-result-object p2

    invoke-interface {p1, p2}, Lcom/sonyericsson/mediaproxy/playerservice/IPlayerService;->setPlayerId(Ljava/lang/String;)V
    :try_end_0
    .catch Landroid/os/RemoteException; {:try_start_0 .. :try_end_0} :catch_0

    .line 68
    :catch_0
    iget-object p1, p0, Lcom/sonyericsson/mediaproxy/playerservice/manager/dlna/DlnaPlayerServiceCreator$1;->this$0:Lcom/sonyericsson/mediaproxy/playerservice/manager/dlna/DlnaPlayerServiceCreator;

    invoke-static {p1}, Lcom/sonyericsson/mediaproxy/playerservice/manager/dlna/DlnaPlayerServiceCreator;->access$200(Lcom/sonyericsson/mediaproxy/playerservice/manager/dlna/DlnaPlayerServiceCreator;)Lcom/sonyericsson/mediaproxy/playerservice/manager/PlayerServiceManager$PlayerServiceListener;

    move-result-object p1

    if-eqz p1, :cond_1

    .line 70
    iget-object p2, p0, Lcom/sonyericsson/mediaproxy/playerservice/manager/dlna/DlnaPlayerServiceCreator$1;->this$0:Lcom/sonyericsson/mediaproxy/playerservice/manager/dlna/DlnaPlayerServiceCreator;

    invoke-virtual {p2}, Lcom/sonyericsson/mediaproxy/playerservice/manager/dlna/DlnaPlayerServiceCreator;->getRequestId()I

    move-result p2

    iget-object p0, p0, Lcom/sonyericsson/mediaproxy/playerservice/manager/dlna/DlnaPlayerServiceCreator$1;->this$0:Lcom/sonyericsson/mediaproxy/playerservice/manager/dlna/DlnaPlayerServiceCreator;

    invoke-static {p0}, Lcom/sonyericsson/mediaproxy/playerservice/manager/dlna/DlnaPlayerServiceCreator;->access$000(Lcom/sonyericsson/mediaproxy/playerservice/manager/dlna/DlnaPlayerServiceCreator;)Lcom/sonyericsson/mediaproxy/playerservice/IPlayerService;

    move-result-object p0

    invoke-interface {p1, p2, p0}, Lcom/sonyericsson/mediaproxy/playerservice/manager/PlayerServiceManager$PlayerServiceListener;->onPlayerCreated(ILcom/sonyericsson/mediaproxy/playerservice/IPlayerService;)V

    :cond_1
    return-void
.end method

.method public onServiceDisconnected(Landroid/content/ComponentName;)V
    .locals 1

    .line 80
    iget-object p1, p0, Lcom/sonyericsson/mediaproxy/playerservice/manager/dlna/DlnaPlayerServiceCreator$1;->this$0:Lcom/sonyericsson/mediaproxy/playerservice/manager/dlna/DlnaPlayerServiceCreator;

    invoke-static {p1}, Lcom/sonyericsson/mediaproxy/playerservice/manager/dlna/DlnaPlayerServiceCreator;->access$300(Lcom/sonyericsson/mediaproxy/playerservice/manager/dlna/DlnaPlayerServiceCreator;)Lcom/sonyericsson/mediaproxy/playerservice/manager/PlayerServiceManager$PlayerServiceListener;

    move-result-object p1

    if-eqz p1, :cond_0

    .line 82
    iget-object v0, p0, Lcom/sonyericsson/mediaproxy/playerservice/manager/dlna/DlnaPlayerServiceCreator$1;->this$0:Lcom/sonyericsson/mediaproxy/playerservice/manager/dlna/DlnaPlayerServiceCreator;

    invoke-virtual {v0}, Lcom/sonyericsson/mediaproxy/playerservice/manager/dlna/DlnaPlayerServiceCreator;->getRequestId()I

    move-result v0

    iget-object p0, p0, Lcom/sonyericsson/mediaproxy/playerservice/manager/dlna/DlnaPlayerServiceCreator$1;->this$0:Lcom/sonyericsson/mediaproxy/playerservice/manager/dlna/DlnaPlayerServiceCreator;

    invoke-static {p0}, Lcom/sonyericsson/mediaproxy/playerservice/manager/dlna/DlnaPlayerServiceCreator;->access$000(Lcom/sonyericsson/mediaproxy/playerservice/manager/dlna/DlnaPlayerServiceCreator;)Lcom/sonyericsson/mediaproxy/playerservice/IPlayerService;

    move-result-object p0

    invoke-interface {p1, v0, p0}, Lcom/sonyericsson/mediaproxy/playerservice/manager/PlayerServiceManager$PlayerServiceListener;->onPlayerDisconnected(ILcom/sonyericsson/mediaproxy/playerservice/IPlayerService;)V

    :cond_0
    return-void
.end method
