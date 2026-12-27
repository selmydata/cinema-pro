.class public abstract Lcom/sonymobile/album/cinema/service/IVideoCombineService$Stub;
.super Landroid/os/Binder;
.source "IVideoCombineService.java"

# interfaces
.implements Lcom/sonymobile/album/cinema/service/IVideoCombineService;


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/sonymobile/album/cinema/service/IVideoCombineService;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x409
    name = "Stub"
.end annotation

.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/sonymobile/album/cinema/service/IVideoCombineService$Stub$Proxy;
    }
.end annotation


# static fields
.field static final TRANSACTION_addListener:I = 0x1

.field static final TRANSACTION_cancel:I = 0x3

.field static final TRANSACTION_isCombining:I = 0x4

.field static final TRANSACTION_removeListener:I = 0x2


# direct methods
.method public constructor <init>()V
    .locals 1

    .line 36
    invoke-direct {p0}, Landroid/os/Binder;-><init>()V

    .line 37
    const-string v0, "com.sonymobile.album.cinema.service.IVideoCombineService"

    invoke-virtual {p0, p0, v0}, Lcom/sonymobile/album/cinema/service/IVideoCombineService$Stub;->attachInterface(Landroid/os/IInterface;Ljava/lang/String;)V

    return-void
.end method

.method public static asInterface(Landroid/os/IBinder;)Lcom/sonymobile/album/cinema/service/IVideoCombineService;
    .locals 2

    if-nez p0, :cond_0

    const/4 p0, 0x0

    return-object p0

    .line 48
    :cond_0
    const-string v0, "com.sonymobile.album.cinema.service.IVideoCombineService"

    invoke-interface {p0, v0}, Landroid/os/IBinder;->queryLocalInterface(Ljava/lang/String;)Landroid/os/IInterface;

    move-result-object v0

    if-eqz v0, :cond_1

    .line 49
    instance-of v1, v0, Lcom/sonymobile/album/cinema/service/IVideoCombineService;

    if-eqz v1, :cond_1

    .line 50
    check-cast v0, Lcom/sonymobile/album/cinema/service/IVideoCombineService;

    return-object v0

    .line 52
    :cond_1
    new-instance v0, Lcom/sonymobile/album/cinema/service/IVideoCombineService$Stub$Proxy;

    invoke-direct {v0, p0}, Lcom/sonymobile/album/cinema/service/IVideoCombineService$Stub$Proxy;-><init>(Landroid/os/IBinder;)V

    return-object v0
.end method


# virtual methods
.method public asBinder()Landroid/os/IBinder;
    .locals 0

    return-object p0
.end method

.method public onTransact(ILandroid/os/Parcel;Landroid/os/Parcel;I)Z
    .locals 3
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Landroid/os/RemoteException;
        }
    .end annotation

    .line 61
    const-string v0, "com.sonymobile.album.cinema.service.IVideoCombineService"

    const/4 v1, 0x1

    if-lt p1, v1, :cond_0

    const v2, 0xffffff

    if-gt p1, v2, :cond_0

    .line 62
    invoke-virtual {p2, v0}, Landroid/os/Parcel;->enforceInterface(Ljava/lang/String;)V

    :cond_0
    const v2, 0x5f4e5446

    if-ne p1, v2, :cond_1

    .line 65
    invoke-virtual {p3, v0}, Landroid/os/Parcel;->writeString(Ljava/lang/String;)V

    return v1

    :cond_1
    if-eq p1, v1, :cond_5

    const/4 v0, 0x2

    if-eq p1, v0, :cond_4

    const/4 v0, 0x3

    if-eq p1, v0, :cond_3

    const/4 v0, 0x4

    if-eq p1, v0, :cond_2

    .line 101
    invoke-super {p0, p1, p2, p3, p4}, Landroid/os/Binder;->onTransact(ILandroid/os/Parcel;Landroid/os/Parcel;I)Z

    move-result p0

    return p0

    .line 94
    :cond_2
    invoke-virtual {p0}, Lcom/sonymobile/album/cinema/service/IVideoCombineService$Stub;->isCombining()Z

    move-result p0

    .line 95
    invoke-virtual {p3}, Landroid/os/Parcel;->writeNoException()V

    .line 96
    invoke-virtual {p3, p0}, Landroid/os/Parcel;->writeInt(I)V

    goto :goto_0

    .line 88
    :cond_3
    invoke-virtual {p0}, Lcom/sonymobile/album/cinema/service/IVideoCombineService$Stub;->cancel()V

    .line 89
    invoke-virtual {p3}, Landroid/os/Parcel;->writeNoException()V

    goto :goto_0

    .line 81
    :cond_4
    invoke-virtual {p2}, Landroid/os/Parcel;->readStrongBinder()Landroid/os/IBinder;

    move-result-object p1

    invoke-static {p1}, Lcom/sonymobile/album/cinema/service/VideoCombineChangeListener$Stub;->asInterface(Landroid/os/IBinder;)Lcom/sonymobile/album/cinema/service/VideoCombineChangeListener;

    move-result-object p1

    .line 82
    invoke-virtual {p0, p1}, Lcom/sonymobile/album/cinema/service/IVideoCombineService$Stub;->removeListener(Lcom/sonymobile/album/cinema/service/VideoCombineChangeListener;)V

    .line 83
    invoke-virtual {p3}, Landroid/os/Parcel;->writeNoException()V

    goto :goto_0

    .line 73
    :cond_5
    invoke-virtual {p2}, Landroid/os/Parcel;->readStrongBinder()Landroid/os/IBinder;

    move-result-object p1

    invoke-static {p1}, Lcom/sonymobile/album/cinema/service/VideoCombineChangeListener$Stub;->asInterface(Landroid/os/IBinder;)Lcom/sonymobile/album/cinema/service/VideoCombineChangeListener;

    move-result-object p1

    .line 74
    invoke-virtual {p0, p1}, Lcom/sonymobile/album/cinema/service/IVideoCombineService$Stub;->addListener(Lcom/sonymobile/album/cinema/service/VideoCombineChangeListener;)V

    .line 75
    invoke-virtual {p3}, Landroid/os/Parcel;->writeNoException()V

    :goto_0
    return v1
.end method
