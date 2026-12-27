.class public interface abstract Lcom/sonyericsson/cameracommon/storage/Storage;
.super Ljava/lang/Object;
.source "Storage.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/sonyericsson/cameracommon/storage/Storage$StorageWriteNotifier;,
        Lcom/sonyericsson/cameracommon/storage/Storage$StorageReadyStateListener;,
        Lcom/sonyericsson/cameracommon/storage/Storage$StorageStateListener;,
        Lcom/sonyericsson/cameracommon/storage/Storage$OnStoreCompletedListener;,
        Lcom/sonyericsson/cameracommon/storage/Storage$StorageReadyState;,
        Lcom/sonyericsson/cameracommon/storage/Storage$StorageState;
    }
.end annotation


# virtual methods
.method public abstract addStorageReadyStateListener(Lcom/sonyericsson/cameracommon/storage/Storage$StorageReadyStateListener;)V
.end method

.method public abstract addStorageStateListener(Lcom/sonyericsson/cameracommon/storage/Storage$StorageStateListener;)V
.end method

.method public abstract canPushStoreRequest(Lcom/sonymobile/cinemapro/common/util/storage/StorageType;)Z
.end method

.method public abstract createNotifier(Lcom/sonymobile/cinemapro/common/util/storage/StorageType;I)Lcom/sonyericsson/cameracommon/storage/Storage$StorageWriteNotifier;
.end method

.method public abstract getAvailableStorage()Ljava/util/List;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Ljava/util/List<",
            "Lcom/sonymobile/cinemapro/common/util/storage/StorageType;",
            ">;"
        }
    .end annotation
.end method

.method public abstract getCurrentState(Lcom/sonymobile/cinemapro/common/util/storage/StorageType;)Lcom/sonyericsson/cameracommon/storage/Storage$StorageState;
.end method

.method public abstract getRemainStorage(Lcom/sonymobile/cinemapro/common/util/storage/StorageType;)J
.end method

.method public abstract isStorageActivated()Z
.end method

.method public abstract isStorageReadable()Z
.end method

.method public abstract isStorageReadable(Lcom/sonymobile/cinemapro/common/util/storage/StorageType;)Z
.end method

.method public abstract registerStoreCompletedListener(Lcom/sonyericsson/cameracommon/storage/Storage$OnStoreCompletedListener;)V
.end method

.method public abstract removeStorageReadyStateListener(Lcom/sonyericsson/cameracommon/storage/Storage$StorageReadyStateListener;)V
.end method

.method public abstract removeStorageStateListener(Lcom/sonyericsson/cameracommon/storage/Storage$StorageStateListener;)V
.end method

.method public abstract requestStore(Lcom/sonyericsson/cameracommon/storage/SavingRequest;Lcom/sonymobile/cinemapro/common/util/storage/StorageType;Lcom/sonyericsson/cameracommon/storage/Storage$OnStoreCompletedListener;)Z
.end method

.method public abstract unregisterStoreCompletedListener(Lcom/sonyericsson/cameracommon/storage/Storage$OnStoreCompletedListener;)V
.end method
