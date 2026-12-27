.class public interface abstract Lcom/sonymobile/album/cinema/service/IVideoCombineService;
.super Ljava/lang/Object;
.source "IVideoCombineService.java"

# interfaces
.implements Landroid/os/IInterface;


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/sonymobile/album/cinema/service/IVideoCombineService$Stub;,
        Lcom/sonymobile/album/cinema/service/IVideoCombineService$Default;
    }
.end annotation


# static fields
.field public static final DESCRIPTOR:Ljava/lang/String; = "com.sonymobile.album.cinema.service.IVideoCombineService"


# virtual methods
.method public abstract addListener(Lcom/sonymobile/album/cinema/service/VideoCombineChangeListener;)V
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Landroid/os/RemoteException;
        }
    .end annotation
.end method

.method public abstract cancel()V
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Landroid/os/RemoteException;
        }
    .end annotation
.end method

.method public abstract isCombining()Z
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Landroid/os/RemoteException;
        }
    .end annotation
.end method

.method public abstract removeListener(Lcom/sonymobile/album/cinema/service/VideoCombineChangeListener;)V
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Landroid/os/RemoteException;
        }
    .end annotation
.end method
