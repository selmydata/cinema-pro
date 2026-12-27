.class Lcom/sonyericsson/mediaproxy/playerservice/manager/walkman/WalkmanDefaultPlayerServiceCreator$1;
.super Ljava/lang/Object;
.source "WalkmanDefaultPlayerServiceCreator.java"

# interfaces
.implements Lcom/sony/walkman/media/proxy/creator/WmMediaServiceCreator$Listener;


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/sonyericsson/mediaproxy/playerservice/manager/walkman/WalkmanDefaultPlayerServiceCreator;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lcom/sonyericsson/mediaproxy/playerservice/manager/walkman/WalkmanDefaultPlayerServiceCreator;


# direct methods
.method constructor <init>(Lcom/sonyericsson/mediaproxy/playerservice/manager/walkman/WalkmanDefaultPlayerServiceCreator;)V
    .locals 0

    .line 31
    iput-object p1, p0, Lcom/sonyericsson/mediaproxy/playerservice/manager/walkman/WalkmanDefaultPlayerServiceCreator$1;->this$0:Lcom/sonyericsson/mediaproxy/playerservice/manager/walkman/WalkmanDefaultPlayerServiceCreator;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onServiceConnected(Lcom/sony/walkman/media/proxy/creator/WmMediaServiceCreator;)V
    .locals 2

    .line 38
    iget-object v0, p0, Lcom/sonyericsson/mediaproxy/playerservice/manager/walkman/WalkmanDefaultPlayerServiceCreator$1;->this$0:Lcom/sonyericsson/mediaproxy/playerservice/manager/walkman/WalkmanDefaultPlayerServiceCreator;

    invoke-static {v0, p1}, Lcom/sonyericsson/mediaproxy/playerservice/manager/walkman/WalkmanDefaultPlayerServiceCreator;->access$002(Lcom/sonyericsson/mediaproxy/playerservice/manager/walkman/WalkmanDefaultPlayerServiceCreator;Lcom/sony/walkman/media/proxy/creator/WmMediaServiceCreator;)Lcom/sony/walkman/media/proxy/creator/WmMediaServiceCreator;

    .line 39
    iget-object p1, p0, Lcom/sonyericsson/mediaproxy/playerservice/manager/walkman/WalkmanDefaultPlayerServiceCreator$1;->this$0:Lcom/sonyericsson/mediaproxy/playerservice/manager/walkman/WalkmanDefaultPlayerServiceCreator;

    invoke-static {p1}, Lcom/sonyericsson/mediaproxy/playerservice/manager/walkman/WalkmanDefaultPlayerServiceCreator;->access$000(Lcom/sonyericsson/mediaproxy/playerservice/manager/walkman/WalkmanDefaultPlayerServiceCreator;)Lcom/sony/walkman/media/proxy/creator/WmMediaServiceCreator;

    move-result-object v0

    iget-object v1, p0, Lcom/sonyericsson/mediaproxy/playerservice/manager/walkman/WalkmanDefaultPlayerServiceCreator$1;->this$0:Lcom/sonyericsson/mediaproxy/playerservice/manager/walkman/WalkmanDefaultPlayerServiceCreator;

    invoke-static {v1}, Lcom/sonyericsson/mediaproxy/playerservice/manager/walkman/WalkmanDefaultPlayerServiceCreator;->access$200(Lcom/sonyericsson/mediaproxy/playerservice/manager/walkman/WalkmanDefaultPlayerServiceCreator;)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Lcom/sony/walkman/media/proxy/creator/WmMediaServiceCreator;->createServiceImpl(Ljava/lang/String;)Lcom/sonyericsson/mediaproxy/playerservice/IPlayerService;

    move-result-object v0

    invoke-static {p1, v0}, Lcom/sonyericsson/mediaproxy/playerservice/manager/walkman/WalkmanDefaultPlayerServiceCreator;->access$102(Lcom/sonyericsson/mediaproxy/playerservice/manager/walkman/WalkmanDefaultPlayerServiceCreator;Lcom/sonyericsson/mediaproxy/playerservice/IPlayerService;)Lcom/sonyericsson/mediaproxy/playerservice/IPlayerService;

    .line 41
    iget-object p1, p0, Lcom/sonyericsson/mediaproxy/playerservice/manager/walkman/WalkmanDefaultPlayerServiceCreator$1;->this$0:Lcom/sonyericsson/mediaproxy/playerservice/manager/walkman/WalkmanDefaultPlayerServiceCreator;

    invoke-static {p1}, Lcom/sonyericsson/mediaproxy/playerservice/manager/walkman/WalkmanDefaultPlayerServiceCreator;->access$300(Lcom/sonyericsson/mediaproxy/playerservice/manager/walkman/WalkmanDefaultPlayerServiceCreator;)Lcom/sonyericsson/mediaproxy/playerservice/manager/PlayerServiceManager$PlayerServiceListener;

    move-result-object p1

    if-eqz p1, :cond_0

    .line 43
    iget-object v0, p0, Lcom/sonyericsson/mediaproxy/playerservice/manager/walkman/WalkmanDefaultPlayerServiceCreator$1;->this$0:Lcom/sonyericsson/mediaproxy/playerservice/manager/walkman/WalkmanDefaultPlayerServiceCreator;

    invoke-virtual {v0}, Lcom/sonyericsson/mediaproxy/playerservice/manager/walkman/WalkmanDefaultPlayerServiceCreator;->getRequestId()I

    move-result v0

    iget-object p0, p0, Lcom/sonyericsson/mediaproxy/playerservice/manager/walkman/WalkmanDefaultPlayerServiceCreator$1;->this$0:Lcom/sonyericsson/mediaproxy/playerservice/manager/walkman/WalkmanDefaultPlayerServiceCreator;

    invoke-static {p0}, Lcom/sonyericsson/mediaproxy/playerservice/manager/walkman/WalkmanDefaultPlayerServiceCreator;->access$100(Lcom/sonyericsson/mediaproxy/playerservice/manager/walkman/WalkmanDefaultPlayerServiceCreator;)Lcom/sonyericsson/mediaproxy/playerservice/IPlayerService;

    move-result-object p0

    invoke-interface {p1, v0, p0}, Lcom/sonyericsson/mediaproxy/playerservice/manager/PlayerServiceManager$PlayerServiceListener;->onPlayerCreated(ILcom/sonyericsson/mediaproxy/playerservice/IPlayerService;)V

    :cond_0
    return-void
.end method

.method public onServiceDisconnected()V
    .locals 3

    .line 54
    iget-object v0, p0, Lcom/sonyericsson/mediaproxy/playerservice/manager/walkman/WalkmanDefaultPlayerServiceCreator$1;->this$0:Lcom/sonyericsson/mediaproxy/playerservice/manager/walkman/WalkmanDefaultPlayerServiceCreator;

    invoke-static {v0}, Lcom/sonyericsson/mediaproxy/playerservice/manager/walkman/WalkmanDefaultPlayerServiceCreator;->access$000(Lcom/sonyericsson/mediaproxy/playerservice/manager/walkman/WalkmanDefaultPlayerServiceCreator;)Lcom/sony/walkman/media/proxy/creator/WmMediaServiceCreator;

    move-result-object v0

    if-eqz v0, :cond_0

    .line 55
    iget-object v0, p0, Lcom/sonyericsson/mediaproxy/playerservice/manager/walkman/WalkmanDefaultPlayerServiceCreator$1;->this$0:Lcom/sonyericsson/mediaproxy/playerservice/manager/walkman/WalkmanDefaultPlayerServiceCreator;

    invoke-static {v0}, Lcom/sonyericsson/mediaproxy/playerservice/manager/walkman/WalkmanDefaultPlayerServiceCreator;->access$000(Lcom/sonyericsson/mediaproxy/playerservice/manager/walkman/WalkmanDefaultPlayerServiceCreator;)Lcom/sony/walkman/media/proxy/creator/WmMediaServiceCreator;

    move-result-object v0

    invoke-virtual {v0}, Lcom/sony/walkman/media/proxy/creator/WmMediaServiceCreator;->notifyServerDied()V

    .line 58
    :cond_0
    iget-object v0, p0, Lcom/sonyericsson/mediaproxy/playerservice/manager/walkman/WalkmanDefaultPlayerServiceCreator$1;->this$0:Lcom/sonyericsson/mediaproxy/playerservice/manager/walkman/WalkmanDefaultPlayerServiceCreator;

    invoke-static {v0}, Lcom/sonyericsson/mediaproxy/playerservice/manager/walkman/WalkmanDefaultPlayerServiceCreator;->access$400(Lcom/sonyericsson/mediaproxy/playerservice/manager/walkman/WalkmanDefaultPlayerServiceCreator;)Lcom/sonyericsson/mediaproxy/playerservice/manager/PlayerServiceManager$PlayerServiceListener;

    move-result-object v0

    if-eqz v0, :cond_1

    .line 60
    iget-object v1, p0, Lcom/sonyericsson/mediaproxy/playerservice/manager/walkman/WalkmanDefaultPlayerServiceCreator$1;->this$0:Lcom/sonyericsson/mediaproxy/playerservice/manager/walkman/WalkmanDefaultPlayerServiceCreator;

    invoke-virtual {v1}, Lcom/sonyericsson/mediaproxy/playerservice/manager/walkman/WalkmanDefaultPlayerServiceCreator;->getRequestId()I

    move-result v1

    iget-object v2, p0, Lcom/sonyericsson/mediaproxy/playerservice/manager/walkman/WalkmanDefaultPlayerServiceCreator$1;->this$0:Lcom/sonyericsson/mediaproxy/playerservice/manager/walkman/WalkmanDefaultPlayerServiceCreator;

    invoke-static {v2}, Lcom/sonyericsson/mediaproxy/playerservice/manager/walkman/WalkmanDefaultPlayerServiceCreator;->access$100(Lcom/sonyericsson/mediaproxy/playerservice/manager/walkman/WalkmanDefaultPlayerServiceCreator;)Lcom/sonyericsson/mediaproxy/playerservice/IPlayerService;

    move-result-object v2

    invoke-interface {v0, v1, v2}, Lcom/sonyericsson/mediaproxy/playerservice/manager/PlayerServiceManager$PlayerServiceListener;->onPlayerDisconnected(ILcom/sonyericsson/mediaproxy/playerservice/IPlayerService;)V

    .line 63
    :cond_1
    iget-object v0, p0, Lcom/sonyericsson/mediaproxy/playerservice/manager/walkman/WalkmanDefaultPlayerServiceCreator$1;->this$0:Lcom/sonyericsson/mediaproxy/playerservice/manager/walkman/WalkmanDefaultPlayerServiceCreator;

    const/4 v1, 0x0

    invoke-static {v0, v1}, Lcom/sonyericsson/mediaproxy/playerservice/manager/walkman/WalkmanDefaultPlayerServiceCreator;->access$002(Lcom/sonyericsson/mediaproxy/playerservice/manager/walkman/WalkmanDefaultPlayerServiceCreator;Lcom/sony/walkman/media/proxy/creator/WmMediaServiceCreator;)Lcom/sony/walkman/media/proxy/creator/WmMediaServiceCreator;

    .line 64
    iget-object p0, p0, Lcom/sonyericsson/mediaproxy/playerservice/manager/walkman/WalkmanDefaultPlayerServiceCreator$1;->this$0:Lcom/sonyericsson/mediaproxy/playerservice/manager/walkman/WalkmanDefaultPlayerServiceCreator;

    invoke-static {p0, v1}, Lcom/sonyericsson/mediaproxy/playerservice/manager/walkman/WalkmanDefaultPlayerServiceCreator;->access$102(Lcom/sonyericsson/mediaproxy/playerservice/manager/walkman/WalkmanDefaultPlayerServiceCreator;Lcom/sonyericsson/mediaproxy/playerservice/IPlayerService;)Lcom/sonyericsson/mediaproxy/playerservice/IPlayerService;

    return-void
.end method
