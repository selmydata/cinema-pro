.class public abstract Lcom/sonymobile/cinemapro/common/util/database/DatabaseOpenHelper;
.super Ljava/lang/Object;
.source "DatabaseOpenHelper.java"

# interfaces
.implements Ljava/lang/AutoCloseable;
.implements Ljava/io/Closeable;


# instance fields
.field protected mDatabase:Landroid/database/sqlite/SQLiteDatabase;

.field private final mDatabasePath:Ljava/lang/String;

.field private final mOpenParams:Landroid/database/sqlite/SQLiteDatabase$OpenParams$Builder;

.field private final mVersion:I


# direct methods
.method public constructor <init>(Ljava/lang/String;I)V
    .locals 1

    .line 32
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 27
    new-instance v0, Landroid/database/sqlite/SQLiteDatabase$OpenParams$Builder;

    invoke-direct {v0}, Landroid/database/sqlite/SQLiteDatabase$OpenParams$Builder;-><init>()V

    iput-object v0, p0, Lcom/sonymobile/cinemapro/common/util/database/DatabaseOpenHelper;->mOpenParams:Landroid/database/sqlite/SQLiteDatabase$OpenParams$Builder;

    .line 33
    iput-object p1, p0, Lcom/sonymobile/cinemapro/common/util/database/DatabaseOpenHelper;->mDatabasePath:Ljava/lang/String;

    .line 34
    iput p2, p0, Lcom/sonymobile/cinemapro/common/util/database/DatabaseOpenHelper;->mVersion:I

    const/high16 p0, 0x10000000

    .line 35
    invoke-virtual {v0, p0}, Landroid/database/sqlite/SQLiteDatabase$OpenParams$Builder;->addOpenFlags(I)Landroid/database/sqlite/SQLiteDatabase$OpenParams$Builder;

    const/4 p0, 0x0

    .line 36
    invoke-virtual {v0, p0}, Landroid/database/sqlite/SQLiteDatabase$OpenParams$Builder;->addOpenFlags(I)Landroid/database/sqlite/SQLiteDatabase$OpenParams$Builder;

    return-void
.end method

.method private initializeDatabaseIfNeeded(Landroid/database/sqlite/SQLiteDatabase;I)V
    .locals 1

    .line 104
    invoke-virtual {p1}, Landroid/database/sqlite/SQLiteDatabase;->getVersion()I

    move-result v0

    if-eq v0, p2, :cond_2

    .line 106
    invoke-virtual {p1}, Landroid/database/sqlite/SQLiteDatabase;->beginTransaction()V

    if-nez v0, :cond_0

    .line 109
    :try_start_0
    invoke-virtual {p0, p1}, Lcom/sonymobile/cinemapro/common/util/database/DatabaseOpenHelper;->onCreate(Landroid/database/sqlite/SQLiteDatabase;)V

    goto :goto_0

    :catchall_0
    move-exception p0

    goto :goto_1

    :cond_0
    if-ge v0, p2, :cond_1

    .line 111
    invoke-virtual {p0, p1, v0, p2}, Lcom/sonymobile/cinemapro/common/util/database/DatabaseOpenHelper;->onUpgrade(Landroid/database/sqlite/SQLiteDatabase;II)V

    goto :goto_0

    .line 113
    :cond_1
    invoke-virtual {p0, p1, v0, p2}, Lcom/sonymobile/cinemapro/common/util/database/DatabaseOpenHelper;->onDowngrade(Landroid/database/sqlite/SQLiteDatabase;II)V

    .line 115
    :goto_0
    invoke-virtual {p1, p2}, Landroid/database/sqlite/SQLiteDatabase;->setVersion(I)V

    .line 116
    invoke-virtual {p1}, Landroid/database/sqlite/SQLiteDatabase;->setTransactionSuccessful()V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 118
    invoke-virtual {p1}, Landroid/database/sqlite/SQLiteDatabase;->endTransaction()V

    goto :goto_2

    :goto_1
    invoke-virtual {p1}, Landroid/database/sqlite/SQLiteDatabase;->endTransaction()V

    .line 119
    throw p0

    :cond_2
    :goto_2
    return-void
.end method


# virtual methods
.method public declared-synchronized close()V
    .locals 1

    monitor-enter p0

    .line 92
    :try_start_0
    iget-object v0, p0, Lcom/sonymobile/cinemapro/common/util/database/DatabaseOpenHelper;->mDatabase:Landroid/database/sqlite/SQLiteDatabase;

    if-eqz v0, :cond_1

    .line 93
    invoke-virtual {v0}, Landroid/database/sqlite/SQLiteDatabase;->isOpen()Z

    move-result v0

    if-eqz v0, :cond_0

    .line 95
    iget-object v0, p0, Lcom/sonymobile/cinemapro/common/util/database/DatabaseOpenHelper;->mDatabase:Landroid/database/sqlite/SQLiteDatabase;

    invoke-virtual {v0}, Landroid/database/sqlite/SQLiteDatabase;->releaseReference()V

    .line 97
    :cond_0
    iget-object v0, p0, Lcom/sonymobile/cinemapro/common/util/database/DatabaseOpenHelper;->mDatabase:Landroid/database/sqlite/SQLiteDatabase;

    invoke-virtual {v0}, Landroid/database/sqlite/SQLiteDatabase;->isOpen()Z

    move-result v0

    if-nez v0, :cond_1

    const/4 v0, 0x0

    .line 98
    iput-object v0, p0, Lcom/sonymobile/cinemapro/common/util/database/DatabaseOpenHelper;->mDatabase:Landroid/database/sqlite/SQLiteDatabase;
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 101
    :cond_1
    monitor-exit p0

    return-void

    :catchall_0
    move-exception v0

    monitor-exit p0

    throw v0
.end method

.method public declared-synchronized getDatabasePath()Ljava/lang/String;
    .locals 1

    monitor-enter p0

    .line 87
    :try_start_0
    iget-object v0, p0, Lcom/sonymobile/cinemapro/common/util/database/DatabaseOpenHelper;->mDatabasePath:Ljava/lang/String;
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    monitor-exit p0

    return-object v0

    :catchall_0
    move-exception v0

    monitor-exit p0

    throw v0
.end method

.method public getOpenParams()Landroid/database/sqlite/SQLiteDatabase$OpenParams$Builder;
    .locals 0

    .line 46
    iget-object p0, p0, Lcom/sonymobile/cinemapro/common/util/database/DatabaseOpenHelper;->mOpenParams:Landroid/database/sqlite/SQLiteDatabase$OpenParams$Builder;

    return-object p0
.end method

.method protected onConfigure(Landroid/database/sqlite/SQLiteDatabase;)V
    .locals 0

    return-void
.end method

.method protected onCreate(Landroid/database/sqlite/SQLiteDatabase;)V
    .locals 0

    return-void
.end method

.method protected onDowngrade(Landroid/database/sqlite/SQLiteDatabase;II)V
    .locals 0

    return-void
.end method

.method protected onOpen(Landroid/database/sqlite/SQLiteDatabase;)V
    .locals 0

    return-void
.end method

.method protected onUpgrade(Landroid/database/sqlite/SQLiteDatabase;II)V
    .locals 0

    return-void
.end method

.method public declared-synchronized open()Landroid/database/sqlite/SQLiteDatabase;
    .locals 2
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Landroid/database/sqlite/SQLiteException;
        }
    .end annotation

    monitor-enter p0

    .line 57
    :try_start_0
    new-instance v0, Ljava/io/File;

    iget-object v1, p0, Lcom/sonymobile/cinemapro/common/util/database/DatabaseOpenHelper;->mDatabasePath:Ljava/lang/String;

    invoke-direct {v0, v1}, Ljava/io/File;-><init>(Ljava/lang/String;)V

    .line 58
    invoke-virtual {v0}, Ljava/io/File;->getParentFile()Ljava/io/File;

    move-result-object v1

    invoke-virtual {v1}, Ljava/io/File;->exists()Z

    move-result v1

    if-eqz v1, :cond_4

    invoke-virtual {v0}, Ljava/io/File;->exists()Z

    move-result v1

    if-eqz v1, :cond_0

    invoke-virtual {v0}, Ljava/io/File;->isFile()Z

    move-result v1

    if-eqz v1, :cond_4

    .line 62
    :cond_0
    iget-object v1, p0, Lcom/sonymobile/cinemapro/common/util/database/DatabaseOpenHelper;->mDatabase:Landroid/database/sqlite/SQLiteDatabase;

    if-eqz v1, :cond_1

    invoke-virtual {v1}, Landroid/database/sqlite/SQLiteDatabase;->isOpen()Z

    move-result v1

    if-eqz v1, :cond_1

    .line 64
    iget-object v0, p0, Lcom/sonymobile/cinemapro/common/util/database/DatabaseOpenHelper;->mDatabase:Landroid/database/sqlite/SQLiteDatabase;

    invoke-virtual {v0}, Landroid/database/sqlite/SQLiteDatabase;->acquireReference()V

    .line 65
    iget-object v0, p0, Lcom/sonymobile/cinemapro/common/util/database/DatabaseOpenHelper;->mDatabase:Landroid/database/sqlite/SQLiteDatabase;
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_1

    monitor-exit p0

    return-object v0

    .line 68
    :cond_1
    :try_start_1
    iget-object v1, p0, Lcom/sonymobile/cinemapro/common/util/database/DatabaseOpenHelper;->mOpenParams:Landroid/database/sqlite/SQLiteDatabase$OpenParams$Builder;

    invoke-virtual {v1}, Landroid/database/sqlite/SQLiteDatabase$OpenParams$Builder;->build()Landroid/database/sqlite/SQLiteDatabase$OpenParams;

    move-result-object v1

    invoke-static {v0, v1}, Landroid/database/sqlite/SQLiteDatabase;->openDatabase(Ljava/io/File;Landroid/database/sqlite/SQLiteDatabase$OpenParams;)Landroid/database/sqlite/SQLiteDatabase;

    move-result-object v0

    iput-object v0, p0, Lcom/sonymobile/cinemapro/common/util/database/DatabaseOpenHelper;->mDatabase:Landroid/database/sqlite/SQLiteDatabase;
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_1

    .line 70
    :try_start_2
    invoke-virtual {v0}, Landroid/database/sqlite/SQLiteDatabase;->isReadOnly()Z

    move-result v0

    if-nez v0, :cond_2

    .line 73
    iget-object v0, p0, Lcom/sonymobile/cinemapro/common/util/database/DatabaseOpenHelper;->mDatabase:Landroid/database/sqlite/SQLiteDatabase;

    invoke-virtual {p0, v0}, Lcom/sonymobile/cinemapro/common/util/database/DatabaseOpenHelper;->onConfigure(Landroid/database/sqlite/SQLiteDatabase;)V

    .line 74
    iget-object v0, p0, Lcom/sonymobile/cinemapro/common/util/database/DatabaseOpenHelper;->mDatabase:Landroid/database/sqlite/SQLiteDatabase;

    iget v1, p0, Lcom/sonymobile/cinemapro/common/util/database/DatabaseOpenHelper;->mVersion:I

    invoke-direct {p0, v0, v1}, Lcom/sonymobile/cinemapro/common/util/database/DatabaseOpenHelper;->initializeDatabaseIfNeeded(Landroid/database/sqlite/SQLiteDatabase;I)V

    .line 75
    iget-object v0, p0, Lcom/sonymobile/cinemapro/common/util/database/DatabaseOpenHelper;->mDatabase:Landroid/database/sqlite/SQLiteDatabase;

    invoke-virtual {p0, v0}, Lcom/sonymobile/cinemapro/common/util/database/DatabaseOpenHelper;->onOpen(Landroid/database/sqlite/SQLiteDatabase;)V

    .line 76
    iget-object v0, p0, Lcom/sonymobile/cinemapro/common/util/database/DatabaseOpenHelper;->mDatabase:Landroid/database/sqlite/SQLiteDatabase;
    :try_end_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_0

    monitor-exit p0

    return-object v0

    .line 71
    :cond_2
    :try_start_3
    new-instance v0, Landroid/database/sqlite/SQLiteException;

    const-string v1, "read-only database."

    invoke-direct {v0, v1}, Landroid/database/sqlite/SQLiteException;-><init>(Ljava/lang/String;)V

    throw v0
    :try_end_3
    .catchall {:try_start_3 .. :try_end_3} :catchall_0

    :catchall_0
    move-exception v0

    .line 78
    :try_start_4
    iget-object v1, p0, Lcom/sonymobile/cinemapro/common/util/database/DatabaseOpenHelper;->mDatabase:Landroid/database/sqlite/SQLiteDatabase;

    invoke-virtual {v1}, Landroid/database/sqlite/SQLiteDatabase;->isOpen()Z

    move-result v1

    if-eqz v1, :cond_3

    .line 79
    iget-object v1, p0, Lcom/sonymobile/cinemapro/common/util/database/DatabaseOpenHelper;->mDatabase:Landroid/database/sqlite/SQLiteDatabase;

    invoke-virtual {v1}, Landroid/database/sqlite/SQLiteDatabase;->close()V

    :cond_3
    const/4 v1, 0x0

    .line 81
    iput-object v1, p0, Lcom/sonymobile/cinemapro/common/util/database/DatabaseOpenHelper;->mDatabase:Landroid/database/sqlite/SQLiteDatabase;

    .line 82
    throw v0

    .line 59
    :cond_4
    new-instance v0, Landroid/database/sqlite/SQLiteException;

    const-string v1, "Database path is incorrect."

    invoke-direct {v0, v1}, Landroid/database/sqlite/SQLiteException;-><init>(Ljava/lang/String;)V

    throw v0
    :try_end_4
    .catchall {:try_start_4 .. :try_end_4} :catchall_1

    :catchall_1
    move-exception v0

    monitor-exit p0

    throw v0
.end method
