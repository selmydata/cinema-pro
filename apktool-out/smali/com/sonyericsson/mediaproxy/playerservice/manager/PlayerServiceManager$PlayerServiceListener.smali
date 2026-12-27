.class public interface abstract Lcom/sonyericsson/mediaproxy/playerservice/manager/PlayerServiceManager$PlayerServiceListener;
.super Ljava/lang/Object;
.source "PlayerServiceManager.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/sonyericsson/mediaproxy/playerservice/manager/PlayerServiceManager;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x609
    name = "PlayerServiceListener"
.end annotation


# virtual methods
.method public abstract onPlayerCreated(ILcom/sonyericsson/mediaproxy/playerservice/IPlayerService;)V
.end method

.method public abstract onPlayerDisconnected(ILcom/sonyericsson/mediaproxy/playerservice/IPlayerService;)V
.end method
