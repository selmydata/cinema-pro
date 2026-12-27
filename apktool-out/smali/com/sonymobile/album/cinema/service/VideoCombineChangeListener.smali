.class public interface abstract Lcom/sonymobile/album/cinema/service/VideoCombineChangeListener;
.super Ljava/lang/Object;
.source "VideoCombineChangeListener.java"

# interfaces
.implements Landroid/os/IInterface;


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/sonymobile/album/cinema/service/VideoCombineChangeListener$_Parcel;,
        Lcom/sonymobile/album/cinema/service/VideoCombineChangeListener$Stub;,
        Lcom/sonymobile/album/cinema/service/VideoCombineChangeListener$Default;
    }
.end annotation


# static fields
.field public static final DESCRIPTOR:Ljava/lang/String; = "com.sonymobile.album.cinema.service.VideoCombineChangeListener"


# virtual methods
.method public abstract onCompleted(Ljava/lang/String;Landroid/net/Uri;)V
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Landroid/os/RemoteException;
        }
    .end annotation
.end method

.method public abstract onError(Ljava/lang/String;I)V
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Landroid/os/RemoteException;
        }
    .end annotation
.end method

.method public abstract onProgress(Ljava/lang/String;II)V
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Landroid/os/RemoteException;
        }
    .end annotation
.end method
