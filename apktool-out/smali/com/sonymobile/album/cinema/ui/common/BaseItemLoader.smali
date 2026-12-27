.class public abstract Lcom/sonymobile/album/cinema/ui/common/BaseItemLoader;
.super Landroidx/loader/content/AsyncTaskLoader;
.source "BaseItemLoader.java"


# annotations
.annotation system Ldalvik/annotation/Signature;
    value = {
        "<D:",
        "Ljava/lang/Object;",
        ">",
        "Landroidx/loader/content/AsyncTaskLoader<",
        "TD;>;"
    }
.end annotation


# instance fields
.field private mCancellationSignal:Landroidx/core/os/CancellationSignal;

.field private mCursor:Lcom/sonymobile/cinemapro/common/util/database/OptCursor;

.field private final mCursorLock:Ljava/lang/Object;

.field private final mForceLoadContentObserver:Landroid/database/ContentObserver;

.field private mIsLoading:Z

.field private mIsSkipped:Z

.field private mNotificationUri:Landroid/net/Uri;

.field private mResult:Ljava/lang/Object;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "TD;"
        }
    .end annotation
.end field

.field private mStorageType:Lcom/sonymobile/cinemapro/common/util/storage/StorageType;


# direct methods
.method public constructor <init>(Landroid/content/Context;Landroid/net/Uri;Lcom/sonymobile/cinemapro/common/util/storage/StorageType;)V
    .locals 0

    .line 49
    invoke-direct {p0, p1}, Landroidx/loader/content/AsyncTaskLoader;-><init>(Landroid/content/Context;)V

    .line 44
    new-instance p1, Landroidx/loader/content/Loader$ForceLoadContentObserver;

    invoke-direct {p1, p0}, Landroidx/loader/content/Loader$ForceLoadContentObserver;-><init>(Landroidx/loader/content/Loader;)V

    iput-object p1, p0, Lcom/sonymobile/album/cinema/ui/common/BaseItemLoader;->mForceLoadContentObserver:Landroid/database/ContentObserver;

    .line 46
    new-instance p1, Ljava/lang/Object;

    invoke-direct {p1}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lcom/sonymobile/album/cinema/ui/common/BaseItemLoader;->mCursorLock:Ljava/lang/Object;

    .line 50
    iput-object p2, p0, Lcom/sonymobile/album/cinema/ui/common/BaseItemLoader;->mNotificationUri:Landroid/net/Uri;

    .line 51
    iput-object p3, p0, Lcom/sonymobile/album/cinema/ui/common/BaseItemLoader;->mStorageType:Lcom/sonymobile/cinemapro/common/util/storage/StorageType;

    return-void
.end method


# virtual methods
.method public cancelLoadInBackground()V
    .locals 1

    .line 114
    invoke-super {p0}, Landroidx/loader/content/AsyncTaskLoader;->cancelLoadInBackground()V

    .line 115
    monitor-enter p0

    .line 116
    :try_start_0
    iget-object v0, p0, Lcom/sonymobile/album/cinema/ui/common/BaseItemLoader;->mCancellationSignal:Landroidx/core/os/CancellationSignal;

    if-eqz v0, :cond_0

    .line 117
    invoke-virtual {v0}, Landroidx/core/os/CancellationSignal;->cancel()V

    :cond_0
    const/4 v0, 0x0

    .line 119
    iput-boolean v0, p0, Lcom/sonymobile/album/cinema/ui/common/BaseItemLoader;->mIsSkipped:Z

    .line 120
    monitor-exit p0

    return-void

    :catchall_0
    move-exception v0

    monitor-exit p0
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    throw v0
.end method

.method public deliverResult(Ljava/lang/Object;)V
    .locals 2
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(TD;)V"
        }
    .end annotation

    const/4 v0, 0x0

    .line 126
    iput-boolean v0, p0, Lcom/sonymobile/album/cinema/ui/common/BaseItemLoader;->mIsLoading:Z

    .line 127
    invoke-virtual {p0}, Lcom/sonymobile/album/cinema/ui/common/BaseItemLoader;->isReset()Z

    move-result v1

    if-eqz v1, :cond_0

    return-void

    .line 130
    :cond_0
    iput-object p1, p0, Lcom/sonymobile/album/cinema/ui/common/BaseItemLoader;->mResult:Ljava/lang/Object;

    if-eqz p1, :cond_1

    .line 132
    invoke-virtual {p0}, Lcom/sonymobile/album/cinema/ui/common/BaseItemLoader;->getContext()Landroid/content/Context;

    move-result-object v1

    invoke-static {v1}, Lcom/sonymobile/cinemapro/common/util/PermissionUtils;->hasStoragePermission(Landroid/content/Context;)Z

    move-result v1

    if-eqz v1, :cond_1

    .line 133
    invoke-super {p0, p1}, Landroidx/loader/content/AsyncTaskLoader;->deliverResult(Ljava/lang/Object;)V

    .line 137
    :cond_1
    iget-boolean p1, p0, Lcom/sonymobile/album/cinema/ui/common/BaseItemLoader;->mIsSkipped:Z

    if-eqz p1, :cond_2

    .line 138
    iput-boolean v0, p0, Lcom/sonymobile/album/cinema/ui/common/BaseItemLoader;->mIsSkipped:Z

    .line 139
    invoke-virtual {p0}, Lcom/sonymobile/album/cinema/ui/common/BaseItemLoader;->forceLoad()V

    :cond_2
    return-void
.end method

.method public loadInBackground()Ljava/lang/Object;
    .locals 5
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()TD;"
        }
    .end annotation

    .line 78
    invoke-virtual {p0}, Lcom/sonymobile/album/cinema/ui/common/BaseItemLoader;->getContext()Landroid/content/Context;

    move-result-object v0

    invoke-static {v0}, Lcom/sonymobile/cinemapro/common/util/PermissionUtils;->hasStoragePermission(Landroid/content/Context;)Z

    move-result v0

    const/4 v1, 0x0

    if-nez v0, :cond_0

    return-object v1

    .line 82
    :cond_0
    iget-object v0, p0, Lcom/sonymobile/album/cinema/ui/common/BaseItemLoader;->mCursorLock:Ljava/lang/Object;

    monitor-enter v0

    .line 83
    :try_start_0
    iget-object v2, p0, Lcom/sonymobile/album/cinema/ui/common/BaseItemLoader;->mCursor:Lcom/sonymobile/cinemapro/common/util/database/OptCursor;

    if-nez v2, :cond_3

    .line 85
    monitor-enter p0
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_4

    .line 86
    :try_start_1
    invoke-virtual {p0}, Lcom/sonymobile/album/cinema/ui/common/BaseItemLoader;->isLoadInBackgroundCanceled()Z

    move-result v2

    if-nez v2, :cond_2

    .line 89
    new-instance v2, Landroidx/core/os/CancellationSignal;

    invoke-direct {v2}, Landroidx/core/os/CancellationSignal;-><init>()V

    .line 90
    iput-object v2, p0, Lcom/sonymobile/album/cinema/ui/common/BaseItemLoader;->mCancellationSignal:Landroidx/core/os/CancellationSignal;

    .line 91
    monitor-exit p0
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_3

    .line 92
    :try_start_2
    invoke-virtual {p0}, Lcom/sonymobile/album/cinema/ui/common/BaseItemLoader;->getContext()Landroid/content/Context;

    move-result-object v3

    iget-object v4, p0, Lcom/sonymobile/album/cinema/ui/common/BaseItemLoader;->mStorageType:Lcom/sonymobile/cinemapro/common/util/storage/StorageType;

    invoke-static {v3, v4}, Lcom/sonymobile/cinemapro/common/util/storage/StorageUtil;->isStorageMounted(Landroid/content/Context;Lcom/sonymobile/cinemapro/common/util/storage/StorageType;)Z

    move-result v3
    :try_end_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_4

    if-eqz v3, :cond_3

    .line 94
    :try_start_3
    new-instance v3, Lcom/sonymobile/cinemapro/common/util/database/OptCursor;

    invoke-virtual {p0}, Lcom/sonymobile/album/cinema/ui/common/BaseItemLoader;->getContext()Landroid/content/Context;

    move-result-object v4

    invoke-virtual {p0, v4, v2}, Lcom/sonymobile/album/cinema/ui/common/BaseItemLoader;->query(Landroid/content/Context;Landroidx/core/os/CancellationSignal;)Landroid/database/Cursor;

    move-result-object v2

    invoke-direct {v3, v2}, Lcom/sonymobile/cinemapro/common/util/database/OptCursor;-><init>(Landroid/database/Cursor;)V

    iput-object v3, p0, Lcom/sonymobile/album/cinema/ui/common/BaseItemLoader;->mCursor:Lcom/sonymobile/cinemapro/common/util/database/OptCursor;

    .line 95
    iget-object v2, p0, Lcom/sonymobile/album/cinema/ui/common/BaseItemLoader;->mNotificationUri:Landroid/net/Uri;

    if-eqz v2, :cond_1

    .line 96
    invoke-virtual {p0}, Lcom/sonymobile/album/cinema/ui/common/BaseItemLoader;->getContext()Landroid/content/Context;

    move-result-object v2

    invoke-virtual {v2}, Landroid/content/Context;->getContentResolver()Landroid/content/ContentResolver;

    move-result-object v2

    iget-object v4, p0, Lcom/sonymobile/album/cinema/ui/common/BaseItemLoader;->mNotificationUri:Landroid/net/Uri;

    invoke-virtual {v3, v2, v4}, Lcom/sonymobile/cinemapro/common/util/database/OptCursor;->setNotificationUri(Landroid/content/ContentResolver;Landroid/net/Uri;)V

    .line 99
    :cond_1
    iget-object v2, p0, Lcom/sonymobile/album/cinema/ui/common/BaseItemLoader;->mCursor:Lcom/sonymobile/cinemapro/common/util/database/OptCursor;

    iget-object v3, p0, Lcom/sonymobile/album/cinema/ui/common/BaseItemLoader;->mForceLoadContentObserver:Landroid/database/ContentObserver;

    invoke-virtual {v2, v3}, Lcom/sonymobile/cinemapro/common/util/database/OptCursor;->registerContentObserver(Landroid/database/ContentObserver;)V
    :try_end_3
    .catchall {:try_start_3 .. :try_end_3} :catchall_1

    .line 101
    :try_start_4
    monitor-enter p0
    :try_end_4
    .catchall {:try_start_4 .. :try_end_4} :catchall_4

    .line 102
    :try_start_5
    iput-object v1, p0, Lcom/sonymobile/album/cinema/ui/common/BaseItemLoader;->mCancellationSignal:Landroidx/core/os/CancellationSignal;

    .line 103
    monitor-exit p0

    goto :goto_0

    :catchall_0
    move-exception v1

    monitor-exit p0
    :try_end_5
    .catchall {:try_start_5 .. :try_end_5} :catchall_0

    :try_start_6
    throw v1

    :catchall_1
    move-exception v2

    .line 101
    monitor-enter p0
    :try_end_6
    .catchall {:try_start_6 .. :try_end_6} :catchall_4

    .line 102
    :try_start_7
    iput-object v1, p0, Lcom/sonymobile/album/cinema/ui/common/BaseItemLoader;->mCancellationSignal:Landroidx/core/os/CancellationSignal;

    .line 103
    monitor-exit p0
    :try_end_7
    .catchall {:try_start_7 .. :try_end_7} :catchall_2

    .line 104
    :try_start_8
    throw v2
    :try_end_8
    .catchall {:try_start_8 .. :try_end_8} :catchall_4

    :catchall_2
    move-exception v1

    .line 103
    :try_start_9
    monitor-exit p0
    :try_end_9
    .catchall {:try_start_9 .. :try_end_9} :catchall_2

    :try_start_a
    throw v1
    :try_end_a
    .catchall {:try_start_a .. :try_end_a} :catchall_4

    .line 87
    :cond_2
    :try_start_b
    new-instance v1, Landroidx/core/os/OperationCanceledException;

    invoke-direct {v1}, Landroidx/core/os/OperationCanceledException;-><init>()V

    throw v1

    :catchall_3
    move-exception v1

    .line 91
    monitor-exit p0
    :try_end_b
    .catchall {:try_start_b .. :try_end_b} :catchall_3

    :try_start_c
    throw v1

    .line 107
    :cond_3
    :goto_0
    monitor-exit v0
    :try_end_c
    .catchall {:try_start_c .. :try_end_c} :catchall_4

    .line 109
    iget-object v0, p0, Lcom/sonymobile/album/cinema/ui/common/BaseItemLoader;->mCursor:Lcom/sonymobile/cinemapro/common/util/database/OptCursor;

    invoke-virtual {p0, v0}, Lcom/sonymobile/album/cinema/ui/common/BaseItemLoader;->readCursor(Lcom/sonymobile/cinemapro/common/util/database/OptCursor;)Ljava/lang/Object;

    move-result-object p0

    return-object p0

    :catchall_4
    move-exception p0

    .line 107
    :try_start_d
    monitor-exit v0
    :try_end_d
    .catchall {:try_start_d .. :try_end_d} :catchall_4

    throw p0
.end method

.method protected onForceLoad()V
    .locals 3

    .line 56
    iget-boolean v0, p0, Lcom/sonymobile/album/cinema/ui/common/BaseItemLoader;->mIsLoading:Z

    const/4 v1, 0x1

    if-nez v0, :cond_1

    .line 57
    iput-boolean v1, p0, Lcom/sonymobile/album/cinema/ui/common/BaseItemLoader;->mIsLoading:Z

    .line 58
    iget-object v0, p0, Lcom/sonymobile/album/cinema/ui/common/BaseItemLoader;->mCursorLock:Ljava/lang/Object;

    monitor-enter v0

    .line 59
    :try_start_0
    iget-object v1, p0, Lcom/sonymobile/album/cinema/ui/common/BaseItemLoader;->mCursor:Lcom/sonymobile/cinemapro/common/util/database/OptCursor;

    if-eqz v1, :cond_0

    invoke-virtual {v1}, Lcom/sonymobile/cinemapro/common/util/database/OptCursor;->isClosed()Z

    move-result v1

    if-nez v1, :cond_0

    .line 60
    iget-object v1, p0, Lcom/sonymobile/album/cinema/ui/common/BaseItemLoader;->mCursor:Lcom/sonymobile/cinemapro/common/util/database/OptCursor;

    iget-object v2, p0, Lcom/sonymobile/album/cinema/ui/common/BaseItemLoader;->mForceLoadContentObserver:Landroid/database/ContentObserver;

    invoke-virtual {v1, v2}, Lcom/sonymobile/cinemapro/common/util/database/OptCursor;->unregisterContentObserver(Landroid/database/ContentObserver;)V

    .line 61
    iget-object v1, p0, Lcom/sonymobile/album/cinema/ui/common/BaseItemLoader;->mCursor:Lcom/sonymobile/cinemapro/common/util/database/OptCursor;

    invoke-virtual {v1}, Lcom/sonymobile/cinemapro/common/util/database/OptCursor;->close()V

    :cond_0
    const/4 v1, 0x0

    .line 63
    iput-object v1, p0, Lcom/sonymobile/album/cinema/ui/common/BaseItemLoader;->mCursor:Lcom/sonymobile/cinemapro/common/util/database/OptCursor;

    .line 64
    monitor-exit v0
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 65
    iput-object v1, p0, Lcom/sonymobile/album/cinema/ui/common/BaseItemLoader;->mResult:Ljava/lang/Object;

    .line 66
    invoke-super {p0}, Landroidx/loader/content/AsyncTaskLoader;->onForceLoad()V

    goto :goto_0

    :catchall_0
    move-exception p0

    .line 64
    :try_start_1
    monitor-exit v0
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    throw p0

    .line 70
    :cond_1
    iput-boolean v1, p0, Lcom/sonymobile/album/cinema/ui/common/BaseItemLoader;->mIsSkipped:Z

    :goto_0
    return-void
.end method

.method protected onReset()V
    .locals 3

    .line 160
    invoke-super {p0}, Landroidx/loader/content/AsyncTaskLoader;->onReset()V

    .line 162
    invoke-virtual {p0}, Lcom/sonymobile/album/cinema/ui/common/BaseItemLoader;->onStopLoading()V

    .line 163
    iget-object v0, p0, Lcom/sonymobile/album/cinema/ui/common/BaseItemLoader;->mCursorLock:Ljava/lang/Object;

    monitor-enter v0

    .line 164
    :try_start_0
    iget-object v1, p0, Lcom/sonymobile/album/cinema/ui/common/BaseItemLoader;->mCursor:Lcom/sonymobile/cinemapro/common/util/database/OptCursor;

    if-eqz v1, :cond_0

    invoke-virtual {v1}, Lcom/sonymobile/cinemapro/common/util/database/OptCursor;->isClosed()Z

    move-result v1

    if-nez v1, :cond_0

    .line 165
    iget-object v1, p0, Lcom/sonymobile/album/cinema/ui/common/BaseItemLoader;->mCursor:Lcom/sonymobile/cinemapro/common/util/database/OptCursor;

    iget-object v2, p0, Lcom/sonymobile/album/cinema/ui/common/BaseItemLoader;->mForceLoadContentObserver:Landroid/database/ContentObserver;

    invoke-virtual {v1, v2}, Lcom/sonymobile/cinemapro/common/util/database/OptCursor;->unregisterContentObserver(Landroid/database/ContentObserver;)V

    .line 166
    iget-object v1, p0, Lcom/sonymobile/album/cinema/ui/common/BaseItemLoader;->mCursor:Lcom/sonymobile/cinemapro/common/util/database/OptCursor;

    invoke-virtual {v1}, Lcom/sonymobile/cinemapro/common/util/database/OptCursor;->close()V

    :cond_0
    const/4 v1, 0x0

    .line 168
    iput-object v1, p0, Lcom/sonymobile/album/cinema/ui/common/BaseItemLoader;->mCursor:Lcom/sonymobile/cinemapro/common/util/database/OptCursor;

    .line 169
    monitor-exit v0
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 170
    iput-object v1, p0, Lcom/sonymobile/album/cinema/ui/common/BaseItemLoader;->mResult:Ljava/lang/Object;

    return-void

    :catchall_0
    move-exception p0

    .line 169
    :try_start_1
    monitor-exit v0
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    throw p0
.end method

.method protected onStartLoading()V
    .locals 1

    .line 145
    invoke-virtual {p0}, Lcom/sonymobile/album/cinema/ui/common/BaseItemLoader;->takeContentChanged()Z

    move-result v0

    if-nez v0, :cond_1

    iget-object v0, p0, Lcom/sonymobile/album/cinema/ui/common/BaseItemLoader;->mResult:Ljava/lang/Object;

    if-nez v0, :cond_0

    goto :goto_0

    .line 148
    :cond_0
    invoke-virtual {p0, v0}, Lcom/sonymobile/album/cinema/ui/common/BaseItemLoader;->deliverResult(Ljava/lang/Object;)V

    goto :goto_1

    .line 146
    :cond_1
    :goto_0
    invoke-virtual {p0}, Lcom/sonymobile/album/cinema/ui/common/BaseItemLoader;->forceLoad()V

    :goto_1
    return-void
.end method

.method protected onStopLoading()V
    .locals 0

    .line 155
    invoke-virtual {p0}, Lcom/sonymobile/album/cinema/ui/common/BaseItemLoader;->cancelLoad()Z

    return-void
.end method

.method protected abstract query(Landroid/content/Context;Landroidx/core/os/CancellationSignal;)Landroid/database/Cursor;
.end method

.method protected abstract readCursor(Lcom/sonymobile/cinemapro/common/util/database/OptCursor;)Ljava/lang/Object;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lcom/sonymobile/cinemapro/common/util/database/OptCursor;",
            ")TD;"
        }
    .end annotation
.end method
