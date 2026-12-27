.class public Lcom/sonymobile/cinemapro/setting/CinemaSettingsMigrator;
.super Ljava/lang/Object;
.source "CinemaSettingsMigrator.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/sonymobile/cinemapro/setting/CinemaSettingsMigrator$MigrateTask;
    }
.end annotation


# static fields
.field private static final DEBUG_CREATE_REPORT:Z = false

.field private static final DEBUG_ENABLED:Z

.field private static final MIGRATE_THREAD_NAME:Ljava/lang/String; = "MigrateTask"

.field private static final MIGRATE_TIMEOUT_MILLIS:J = 0x3e8L

.field private static final PAST_KEY_FRAME_LINE:Ljava/lang/String; = "visible_frame_lines"

.field private static final PAST_KEY_GRID_LINES:Ljava/lang/String; = "visible_grid_lines"

.field private static final PAST_KEY_LAST_PROJECT:Ljava/lang/String; = "last_project"

.field private static final TAG:Ljava/lang/String; = "cinemamigrator"

.field private static sIsCompleted:Z

.field private static sLatch:Ljava/util/concurrent/CountDownLatch;

.field private static final sLockObject:Ljava/lang/Object;

.field private static final sMigrateExecService:Ljava/util/concurrent/ExecutorService;


# direct methods
.method static bridge synthetic -$$Nest$smmigrateInternal()V
    .locals 0

    invoke-static {}, Lcom/sonymobile/cinemapro/setting/CinemaSettingsMigrator;->migrateInternal()V

    return-void
.end method

.method static constructor <clinit>()V
    .locals 2

    .line 34
    const-string v0, "cinemamigrator"

    const/4 v1, 0x3

    invoke-static {v0, v1}, Landroid/util/Log;->isLoggable(Ljava/lang/String;I)Z

    move-result v0

    sput-boolean v0, Lcom/sonymobile/cinemapro/setting/CinemaSettingsMigrator;->DEBUG_ENABLED:Z

    .line 47
    invoke-static {}, Lcom/sonymobile/cinemapro/CinemaProApplication;->getContext()Landroid/content/Context;

    move-result-object v0

    const-string v1, "MigrateTask"

    invoke-static {v0, v1}, Lcom/sonymobile/cinemapro/common/util/ThreadUtil;->buildExecutor(Landroid/content/Context;Ljava/lang/String;)Ljava/util/concurrent/ExecutorService;

    move-result-object v0

    sput-object v0, Lcom/sonymobile/cinemapro/setting/CinemaSettingsMigrator;->sMigrateExecService:Ljava/util/concurrent/ExecutorService;

    .line 51
    new-instance v0, Ljava/lang/Object;

    invoke-direct {v0}, Ljava/lang/Object;-><init>()V

    sput-object v0, Lcom/sonymobile/cinemapro/setting/CinemaSettingsMigrator;->sLockObject:Ljava/lang/Object;

    const/4 v0, 0x0

    .line 55
    sput-boolean v0, Lcom/sonymobile/cinemapro/setting/CinemaSettingsMigrator;->sIsCompleted:Z

    return-void
.end method

.method public constructor <init>()V
    .locals 0

    .line 30
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method public static await()Z
    .locals 7

    .line 79
    sget-object v0, Lcom/sonymobile/cinemapro/setting/CinemaSettingsMigrator;->sLockObject:Ljava/lang/Object;

    monitor-enter v0

    .line 80
    :try_start_0
    sget-object v1, Lcom/sonymobile/cinemapro/setting/CinemaSettingsMigrator;->sLatch:Ljava/util/concurrent/CountDownLatch;

    .line 81
    monitor-exit v0
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    if-eqz v1, :cond_6

    .line 86
    invoke-virtual {v1}, Ljava/util/concurrent/CountDownLatch;->getCount()J

    move-result-wide v2

    const-wide/16 v4, 0x0

    cmp-long v0, v2, v4

    const/4 v2, 0x1

    if-nez v0, :cond_1

    .line 87
    sget-boolean v0, Lcom/sonymobile/cinemapro/setting/CinemaSettingsMigrator;->DEBUG_ENABLED:Z

    if-eqz v0, :cond_0

    const-string v0, "cinemamigrator"

    const-string v1, "Migration is already completed."

    invoke-static {v0, v1}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    :cond_0
    return v2

    .line 90
    :cond_1
    sget-boolean v0, Lcom/sonymobile/cinemapro/setting/CinemaSettingsMigrator;->DEBUG_ENABLED:Z

    if-eqz v0, :cond_2

    const-string v3, "cinemamigrator"

    const-string v4, "Migrating now."

    invoke-static {v3, v4}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    :cond_2
    const/4 v3, 0x0

    .line 92
    :try_start_1
    sget-object v4, Ljava/util/concurrent/TimeUnit;->MILLISECONDS:Ljava/util/concurrent/TimeUnit;

    const-wide/16 v5, 0x3e8

    invoke-virtual {v1, v5, v6, v4}, Ljava/util/concurrent/CountDownLatch;->await(JLjava/util/concurrent/TimeUnit;)Z

    move-result v1

    if-nez v1, :cond_4

    if-eqz v0, :cond_3

    .line 93
    const-string v0, "cinemamigrator"

    const-string v1, "Migration of cinema settings is timed-out."

    invoke-static {v0, v1}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I
    :try_end_1
    .catch Ljava/lang/InterruptedException; {:try_start_1 .. :try_end_1} :catch_0

    :cond_3
    return v3

    :cond_4
    return v2

    .line 97
    :catch_0
    sget-boolean v0, Lcom/sonymobile/cinemapro/setting/CinemaSettingsMigrator;->DEBUG_ENABLED:Z

    if-eqz v0, :cond_5

    const-string v0, "cinemamigrator"

    const-string v1, "Migration of cinema settings is interrupted."

    invoke-static {v0, v1}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    :cond_5
    return v3

    .line 84
    :cond_6
    new-instance v0, Ljava/lang/IllegalStateException;

    const-string v1, "Invoked before starting migration process."

    invoke-direct {v0, v1}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw v0

    :catchall_0
    move-exception v1

    .line 81
    :try_start_2
    monitor-exit v0
    :try_end_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_0

    throw v1
.end method

.method private static createMigrationReport(ILjava/util/Map;Lcom/sonymobile/cinemapro/preference/CinemaProPreferences;)V
    .locals 12
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(I",
            "Ljava/util/Map<",
            "Ljava/lang/String;",
            "*>;",
            "Lcom/sonymobile/cinemapro/preference/CinemaProPreferences;",
            ")V"
        }
    .end annotation

    .line 214
    new-instance v0, Ljava/io/File;

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    invoke-static {}, Lcom/sonymobile/cinemapro/CinemaProApplication;->getContext()Landroid/content/Context;

    move-result-object v2

    const/4 v3, 0x0

    invoke-virtual {v2, v3}, Landroid/content/Context;->getExternalFilesDir(Ljava/lang/String;)Ljava/io/File;

    move-result-object v2

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object v1

    sget-object v2, Ljava/io/File;->separator:Ljava/lang/String;

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    const-string v2, "cinema_settings_migration_report_"

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1, p0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object p0

    const-string v1, ".xls"

    invoke-virtual {p0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    invoke-direct {v0, p0}, Ljava/io/File;-><init>(Ljava/lang/String;)V

    .line 218
    :try_start_0
    new-instance p0, Ljava/io/BufferedWriter;

    new-instance v1, Ljava/io/FileWriter;

    invoke-direct {v1, v0}, Ljava/io/FileWriter;-><init>(Ljava/io/File;)V

    invoke-direct {p0, v1}, Ljava/io/BufferedWriter;-><init>(Ljava/io/Writer;)V
    :try_end_0
    .catch Ljava/io/IOException; {:try_start_0 .. :try_end_0} :catch_0

    .line 219
    :try_start_1
    const-string v0, "KEY\tPREVIOUS_VALUE\tDEFAULT_VALUE\tFINAL_VALUE"

    invoke-virtual {p0, v0}, Ljava/io/BufferedWriter;->write(Ljava/lang/String;)V

    .line 220
    invoke-virtual {p0}, Ljava/io/BufferedWriter;->newLine()V

    .line 221
    invoke-virtual {p2}, Lcom/sonymobile/cinemapro/preference/CinemaProPreferences;->getAll()Ljava/util/Map;

    move-result-object p2

    .line 222
    invoke-interface {p1}, Ljava/util/Map;->entrySet()Ljava/util/Set;

    move-result-object v0

    invoke-interface {v0}, Ljava/util/Set;->iterator()Ljava/util/Iterator;

    move-result-object v0

    :goto_0
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v1
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    const-string v2, "NO_VALUE"

    const/4 v3, 0x3

    const/4 v4, 0x2

    const/4 v5, 0x1

    const/4 v6, 0x0

    const/4 v7, 0x4

    const-string v8, "%s\t%s\t%s\t%s"

    if-eqz v1, :cond_2

    :try_start_2
    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Ljava/util/Map$Entry;

    .line 223
    invoke-interface {v1}, Ljava/util/Map$Entry;->getKey()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Ljava/lang/String;

    .line 224
    invoke-static {v1}, Lcom/sonymobile/cinemapro/setting/CinemaSettingsMigrator;->getKey(Ljava/lang/String;)Lcom/sonymobile/cinemapro/setting/CinemaSettingKeys$Key;

    move-result-object v9

    if-nez v9, :cond_1

    .line 227
    invoke-interface {p1, v1}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v9

    invoke-static {v9}, Ljava/lang/String;->valueOf(Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v9

    .line 228
    const-string v10, "last_project"

    invoke-static {v1, v10}, Landroid/text/TextUtils;->equals(Ljava/lang/CharSequence;Ljava/lang/CharSequence;)Z

    move-result v10
    :try_end_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_0

    const-string v11, ""

    if-eqz v10, :cond_0

    .line 229
    :try_start_3
    const-string v10, "\""

    invoke-virtual {v9, v10, v11}, Ljava/lang/String;->replaceAll(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v9

    .line 231
    :cond_0
    new-array v7, v7, [Ljava/lang/Object;

    aput-object v1, v7, v6

    aput-object v9, v7, v5

    aput-object v11, v7, v4

    aput-object v2, v7, v3

    invoke-static {v8, v7}, Ljava/lang/String;->format(Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v1

    goto :goto_1

    .line 233
    :cond_1
    new-array v2, v7, [Ljava/lang/Object;

    aput-object v1, v2, v6

    invoke-interface {p1, v1}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v1

    aput-object v1, v2, v5

    invoke-virtual {v9}, Lcom/sonymobile/cinemapro/setting/CinemaSettingKeys$Key;->getDefault()Ljava/lang/Object;

    move-result-object v1

    aput-object v1, v2, v4

    .line 234
    invoke-virtual {v9}, Lcom/sonymobile/cinemapro/setting/CinemaSettingKeys$Key;->getName()Ljava/lang/String;

    move-result-object v1

    invoke-interface {p2, v1}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v1

    aput-object v1, v2, v3

    .line 233
    invoke-static {v8, v2}, Ljava/lang/String;->format(Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v1

    .line 236
    :goto_1
    invoke-virtual {p0, v1}, Ljava/io/BufferedWriter;->write(Ljava/lang/String;)V

    .line 237
    invoke-virtual {p0}, Ljava/io/BufferedWriter;->newLine()V

    goto :goto_0

    .line 239
    :cond_2
    invoke-interface {p2}, Ljava/util/Map;->entrySet()Ljava/util/Set;

    move-result-object v0

    invoke-interface {v0}, Ljava/util/Set;->iterator()Ljava/util/Iterator;

    move-result-object v0

    :goto_2
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-eqz v1, :cond_5

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Ljava/util/Map$Entry;

    .line 240
    invoke-interface {v1}, Ljava/util/Map$Entry;->getKey()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Ljava/lang/String;

    .line 241
    invoke-interface {p1}, Ljava/util/Map;->keySet()Ljava/util/Set;

    move-result-object v9

    invoke-interface {v9, v1}, Ljava/util/Set;->contains(Ljava/lang/Object;)Z

    move-result v9

    if-eqz v9, :cond_3

    goto :goto_2

    .line 244
    :cond_3
    invoke-static {v1}, Lcom/sonymobile/cinemapro/setting/CinemaSettingsMigrator;->getKey(Ljava/lang/String;)Lcom/sonymobile/cinemapro/setting/CinemaSettingKeys$Key;

    move-result-object v9

    if-nez v9, :cond_4

    goto :goto_2

    .line 248
    :cond_4
    new-array v10, v7, [Ljava/lang/Object;

    aput-object v1, v10, v6

    aput-object v2, v10, v5

    invoke-virtual {v9}, Lcom/sonymobile/cinemapro/setting/CinemaSettingKeys$Key;->getDefault()Ljava/lang/Object;

    move-result-object v9

    aput-object v9, v10, v4

    .line 249
    invoke-interface {p2, v1}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v1

    aput-object v1, v10, v3

    .line 248
    invoke-static {v8, v10}, Ljava/lang/String;->format(Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v1

    .line 250
    invoke-virtual {p0, v1}, Ljava/io/BufferedWriter;->write(Ljava/lang/String;)V

    .line 251
    invoke-virtual {p0}, Ljava/io/BufferedWriter;->newLine()V

    goto :goto_2

    .line 253
    :cond_5
    invoke-virtual {p0}, Ljava/io/BufferedWriter;->flush()V
    :try_end_3
    .catchall {:try_start_3 .. :try_end_3} :catchall_0

    .line 254
    :try_start_4
    invoke-virtual {p0}, Ljava/io/BufferedWriter;->close()V
    :try_end_4
    .catch Ljava/io/IOException; {:try_start_4 .. :try_end_4} :catch_0

    goto :goto_4

    :catchall_0
    move-exception p1

    .line 218
    :try_start_5
    invoke-virtual {p0}, Ljava/io/BufferedWriter;->close()V
    :try_end_5
    .catchall {:try_start_5 .. :try_end_5} :catchall_1

    goto :goto_3

    :catchall_1
    move-exception p0

    :try_start_6
    invoke-virtual {p1, p0}, Ljava/lang/Throwable;->addSuppressed(Ljava/lang/Throwable;)V

    :goto_3
    throw p1
    :try_end_6
    .catch Ljava/io/IOException; {:try_start_6 .. :try_end_6} :catch_0

    :catch_0
    move-exception p0

    .line 255
    sget-boolean p1, Lcom/sonymobile/cinemapro/setting/CinemaSettingsMigrator;->DEBUG_ENABLED:Z

    if-eqz p1, :cond_6

    new-instance p1, Ljava/lang/StringBuilder;

    const-string p2, "Create cinema settings migration report failed: "

    invoke-direct {p1, p2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {p1, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    const-string p1, "cinemamigrator"

    invoke-static {p1, p0}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    :cond_6
    :goto_4
    return-void
.end method

.method private static getCorrespondFrameLine(Ljava/lang/Object;)Lcom/sonymobile/cinemapro/setting/parameters/FrameLine;
    .locals 1

    .line 162
    instance-of v0, p0, Ljava/lang/Boolean;

    if-eqz v0, :cond_1

    .line 163
    check-cast p0, Ljava/lang/Boolean;

    invoke-virtual {p0}, Ljava/lang/Boolean;->booleanValue()Z

    move-result p0

    if-eqz p0, :cond_0

    sget-object p0, Lcom/sonymobile/cinemapro/setting/parameters/FrameLine;->_16_9:Lcom/sonymobile/cinemapro/setting/parameters/FrameLine;

    goto :goto_0

    :cond_0
    sget-object p0, Lcom/sonymobile/cinemapro/setting/parameters/FrameLine;->OFF:Lcom/sonymobile/cinemapro/setting/parameters/FrameLine;

    :goto_0
    return-object p0

    .line 165
    :cond_1
    sget-object p0, Lcom/sonymobile/cinemapro/setting/CinemaSettingKeys;->KEY_FRAME_LINE:Lcom/sonymobile/cinemapro/setting/CinemaSettingKeys$Key;

    invoke-virtual {p0}, Lcom/sonymobile/cinemapro/setting/CinemaSettingKeys$Key;->getDefault()Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Lcom/sonymobile/cinemapro/setting/parameters/FrameLine;

    return-object p0
.end method

.method private static getCorrespondGridLine(Ljava/lang/Object;)Lcom/sonymobile/cinemapro/setting/parameters/GridLine;
    .locals 1

    .line 169
    instance-of v0, p0, Ljava/lang/Boolean;

    if-eqz v0, :cond_1

    .line 170
    check-cast p0, Ljava/lang/Boolean;

    invoke-virtual {p0}, Ljava/lang/Boolean;->booleanValue()Z

    move-result p0

    if-eqz p0, :cond_0

    sget-object p0, Lcom/sonymobile/cinemapro/setting/parameters/GridLine;->ON:Lcom/sonymobile/cinemapro/setting/parameters/GridLine;

    goto :goto_0

    :cond_0
    sget-object p0, Lcom/sonymobile/cinemapro/setting/parameters/GridLine;->OFF:Lcom/sonymobile/cinemapro/setting/parameters/GridLine;

    :goto_0
    return-object p0

    .line 172
    :cond_1
    sget-object p0, Lcom/sonymobile/cinemapro/setting/CinemaSettingKeys;->KEY_GRID_LINE:Lcom/sonymobile/cinemapro/setting/CinemaSettingKeys$Key;

    invoke-virtual {p0}, Lcom/sonymobile/cinemapro/setting/CinemaSettingKeys$Key;->getDefault()Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Lcom/sonymobile/cinemapro/setting/parameters/GridLine;

    return-object p0
.end method

.method private static getKey(Ljava/lang/String;)Lcom/sonymobile/cinemapro/setting/CinemaSettingKeys$Key;
    .locals 3

    .line 194
    sget-object v0, Lcom/sonymobile/cinemapro/setting/CinemaSettingKeys;->ALL_KEYS:Ljava/util/List;

    invoke-interface {v0}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v0

    :cond_0
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-eqz v1, :cond_1

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lcom/sonymobile/cinemapro/setting/CinemaSettingKeys$Key;

    .line 195
    invoke-virtual {v1}, Lcom/sonymobile/cinemapro/setting/CinemaSettingKeys$Key;->getName()Ljava/lang/String;

    move-result-object v2

    invoke-static {p0, v2}, Landroid/text/TextUtils;->equals(Ljava/lang/CharSequence;Ljava/lang/CharSequence;)Z

    move-result v2

    if-eqz v2, :cond_0

    return-object v1

    :cond_1
    const/4 p0, 0x0

    return-object p0
.end method

.method private static getLastCapturingMode(Ljava/lang/Object;)Lcom/sonymobile/cinemapro/configuration/parameters/CapturingMode;
    .locals 2

    .line 187
    instance-of v0, p0, Ljava/lang/Integer;

    if-eqz v0, :cond_0

    invoke-static {}, Lcom/sonymobile/cinemapro/configuration/parameters/CapturingMode;->values()[Lcom/sonymobile/cinemapro/configuration/parameters/CapturingMode;

    move-result-object v0

    array-length v0, v0

    check-cast p0, Ljava/lang/Integer;

    invoke-virtual {p0}, Ljava/lang/Integer;->intValue()I

    move-result v1

    if-lt v0, v1, :cond_0

    .line 188
    invoke-static {}, Lcom/sonymobile/cinemapro/configuration/parameters/CapturingMode;->values()[Lcom/sonymobile/cinemapro/configuration/parameters/CapturingMode;

    move-result-object v0

    invoke-virtual {p0}, Ljava/lang/Integer;->intValue()I

    move-result p0

    aget-object p0, v0, p0

    return-object p0

    .line 190
    :cond_0
    sget-object p0, Lcom/sonymobile/cinemapro/setting/CinemaSettingKeys;->KEY_LAST_CAPTURING_MODE:Lcom/sonymobile/cinemapro/setting/CinemaSettingKeys$Key;

    invoke-virtual {p0}, Lcom/sonymobile/cinemapro/setting/CinemaSettingKeys$Key;->getDefault()Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Lcom/sonymobile/cinemapro/configuration/parameters/CapturingMode;

    return-object p0
.end method

.method private static getLastProjectName(Ljava/lang/Object;)Ljava/lang/String;
    .locals 1

    .line 177
    instance-of v0, p0, Ljava/lang/String;

    if-eqz v0, :cond_0

    .line 178
    check-cast p0, Ljava/lang/String;

    invoke-static {p0}, Lcom/sonymobile/cinemapro/common/util/project/ProjectInfo;->deserialize(Ljava/lang/String;)Lcom/sonymobile/cinemapro/common/util/project/ProjectInfo;

    move-result-object p0

    if-eqz p0, :cond_0

    .line 180
    invoke-virtual {p0}, Lcom/sonymobile/cinemapro/common/util/project/ProjectInfo;->getProjectName()Ljava/lang/String;

    move-result-object p0

    goto :goto_0

    :cond_0
    const/4 p0, 0x0

    :goto_0
    return-object p0
.end method

.method static isCompleted()Z
    .locals 2

    .line 105
    sget-object v0, Lcom/sonymobile/cinemapro/setting/CinemaSettingsMigrator;->sLockObject:Ljava/lang/Object;

    monitor-enter v0

    .line 106
    :try_start_0
    sget-boolean v1, Lcom/sonymobile/cinemapro/setting/CinemaSettingsMigrator;->sIsCompleted:Z

    monitor-exit v0

    return v1

    :catchall_0
    move-exception v1

    .line 107
    monitor-exit v0
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    throw v1
.end method

.method public static migrate()V
    .locals 4

    .line 62
    sget-object v0, Lcom/sonymobile/cinemapro/setting/CinemaSettingsMigrator;->sLockObject:Ljava/lang/Object;

    monitor-enter v0

    .line 63
    :try_start_0
    sget-object v1, Lcom/sonymobile/cinemapro/setting/CinemaSettingsMigrator;->sLatch:Ljava/util/concurrent/CountDownLatch;

    if-eqz v1, :cond_1

    .line 64
    sget-boolean v1, Lcom/sonymobile/cinemapro/setting/CinemaSettingsMigrator;->DEBUG_ENABLED:Z

    if-eqz v1, :cond_0

    const-string v1, "cinemamigrator"

    const-string v2, "Migrate task already executed."

    invoke-static {v1, v2}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 65
    :cond_0
    monitor-exit v0

    return-void

    .line 67
    :cond_1
    new-instance v1, Ljava/util/concurrent/CountDownLatch;

    const/4 v2, 0x1

    invoke-direct {v1, v2}, Ljava/util/concurrent/CountDownLatch;-><init>(I)V

    sput-object v1, Lcom/sonymobile/cinemapro/setting/CinemaSettingsMigrator;->sLatch:Ljava/util/concurrent/CountDownLatch;

    .line 68
    sget-object v1, Lcom/sonymobile/cinemapro/setting/CinemaSettingsMigrator;->sMigrateExecService:Ljava/util/concurrent/ExecutorService;

    new-instance v2, Lcom/sonymobile/cinemapro/setting/CinemaSettingsMigrator$MigrateTask;

    const/4 v3, 0x0

    invoke-direct {v2, v3}, Lcom/sonymobile/cinemapro/setting/CinemaSettingsMigrator$MigrateTask;-><init>(Lcom/sonymobile/cinemapro/setting/CinemaSettingsMigrator$MigrateTask-IA;)V

    invoke-interface {v1, v2}, Ljava/util/concurrent/ExecutorService;->execute(Ljava/lang/Runnable;)V

    .line 69
    monitor-exit v0

    return-void

    :catchall_0
    move-exception v1

    monitor-exit v0
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    throw v1
.end method

.method private static migrateEachVersion(ILcom/sonymobile/cinemapro/preference/CinemaProPreferences;)V
    .locals 5

    .line 121
    invoke-virtual {p1}, Lcom/sonymobile/cinemapro/preference/CinemaProPreferences;->getAll()Ljava/util/Map;

    move-result-object v0

    .line 122
    invoke-interface {v0}, Ljava/util/Map;->entrySet()Ljava/util/Set;

    move-result-object v0

    invoke-interface {v0}, Ljava/util/Set;->iterator()Ljava/util/Iterator;

    move-result-object v0

    :cond_0
    :goto_0
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-eqz v1, :cond_6

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Ljava/util/Map$Entry;

    .line 123
    invoke-interface {v1}, Ljava/util/Map$Entry;->getKey()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Ljava/lang/String;

    if-eqz p0, :cond_1

    goto :goto_1

    .line 126
    :cond_1
    const-string v3, "visible_frame_lines"

    invoke-static {v2, v3}, Landroid/text/TextUtils;->equals(Ljava/lang/CharSequence;Ljava/lang/CharSequence;)Z

    move-result v3

    if-eqz v3, :cond_2

    .line 127
    sget-object v3, Lcom/sonymobile/cinemapro/setting/CinemaSettingKeys;->KEY_FRAME_LINE:Lcom/sonymobile/cinemapro/setting/CinemaSettingKeys$Key;

    invoke-virtual {v3}, Lcom/sonymobile/cinemapro/setting/CinemaSettingKeys$Key;->getName()Ljava/lang/String;

    move-result-object v3

    .line 128
    invoke-interface {v1}, Ljava/util/Map$Entry;->getValue()Ljava/lang/Object;

    move-result-object v4

    invoke-static {v4}, Lcom/sonymobile/cinemapro/setting/CinemaSettingsMigrator;->getCorrespondFrameLine(Ljava/lang/Object;)Lcom/sonymobile/cinemapro/setting/parameters/FrameLine;

    move-result-object v4

    invoke-virtual {v4}, Lcom/sonymobile/cinemapro/setting/parameters/FrameLine;->name()Ljava/lang/String;

    move-result-object v4

    .line 127
    invoke-virtual {p1, v3, v4}, Lcom/sonymobile/cinemapro/preference/CinemaProPreferences;->setString(Ljava/lang/String;Ljava/lang/String;)V

    .line 130
    :cond_2
    const-string v3, "visible_grid_lines"

    invoke-static {v2, v3}, Landroid/text/TextUtils;->equals(Ljava/lang/CharSequence;Ljava/lang/CharSequence;)Z

    move-result v3

    if-eqz v3, :cond_3

    .line 131
    sget-object v3, Lcom/sonymobile/cinemapro/setting/CinemaSettingKeys;->KEY_GRID_LINE:Lcom/sonymobile/cinemapro/setting/CinemaSettingKeys$Key;

    invoke-virtual {v3}, Lcom/sonymobile/cinemapro/setting/CinemaSettingKeys$Key;->getName()Ljava/lang/String;

    move-result-object v3

    .line 132
    invoke-interface {v1}, Ljava/util/Map$Entry;->getValue()Ljava/lang/Object;

    move-result-object v4

    invoke-static {v4}, Lcom/sonymobile/cinemapro/setting/CinemaSettingsMigrator;->getCorrespondGridLine(Ljava/lang/Object;)Lcom/sonymobile/cinemapro/setting/parameters/GridLine;

    move-result-object v4

    invoke-virtual {v4}, Lcom/sonymobile/cinemapro/setting/parameters/GridLine;->name()Ljava/lang/String;

    move-result-object v4

    .line 131
    invoke-virtual {p1, v3, v4}, Lcom/sonymobile/cinemapro/preference/CinemaProPreferences;->setString(Ljava/lang/String;Ljava/lang/String;)V

    .line 134
    :cond_3
    const-string v3, "last_project"

    invoke-static {v2, v3}, Landroid/text/TextUtils;->equals(Ljava/lang/CharSequence;Ljava/lang/CharSequence;)Z

    move-result v3

    if-eqz v3, :cond_4

    .line 135
    sget-object v3, Lcom/sonymobile/cinemapro/setting/CinemaSettingKeys;->KEY_LAST_PROJECT_NAME:Lcom/sonymobile/cinemapro/setting/CinemaSettingKeys$Key;

    invoke-virtual {v3}, Lcom/sonymobile/cinemapro/setting/CinemaSettingKeys$Key;->getName()Ljava/lang/String;

    move-result-object v3

    .line 136
    invoke-interface {v1}, Ljava/util/Map$Entry;->getValue()Ljava/lang/Object;

    move-result-object v4

    invoke-static {v4}, Lcom/sonymobile/cinemapro/setting/CinemaSettingsMigrator;->getLastProjectName(Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v4

    .line 135
    invoke-virtual {p1, v3, v4}, Lcom/sonymobile/cinemapro/preference/CinemaProPreferences;->setString(Ljava/lang/String;Ljava/lang/String;)V

    .line 138
    :cond_4
    sget-object v3, Lcom/sonymobile/cinemapro/setting/CinemaSettingKeys;->KEY_LAST_CAPTURING_MODE:Lcom/sonymobile/cinemapro/setting/CinemaSettingKeys$Key;

    .line 139
    invoke-virtual {v3}, Lcom/sonymobile/cinemapro/setting/CinemaSettingKeys$Key;->getName()Ljava/lang/String;

    move-result-object v3

    .line 138
    invoke-static {v2, v3}, Landroid/text/TextUtils;->equals(Ljava/lang/CharSequence;Ljava/lang/CharSequence;)Z

    move-result v3

    if-eqz v3, :cond_5

    .line 140
    sget-object v3, Lcom/sonymobile/cinemapro/setting/CinemaSettingKeys;->KEY_LAST_CAPTURING_MODE:Lcom/sonymobile/cinemapro/setting/CinemaSettingKeys$Key;

    invoke-virtual {v3}, Lcom/sonymobile/cinemapro/setting/CinemaSettingKeys$Key;->getName()Ljava/lang/String;

    move-result-object v3

    .line 141
    invoke-interface {v1}, Ljava/util/Map$Entry;->getValue()Ljava/lang/Object;

    move-result-object v1

    invoke-static {v1}, Lcom/sonymobile/cinemapro/setting/CinemaSettingsMigrator;->getLastCapturingMode(Ljava/lang/Object;)Lcom/sonymobile/cinemapro/configuration/parameters/CapturingMode;

    move-result-object v1

    invoke-virtual {v1}, Lcom/sonymobile/cinemapro/configuration/parameters/CapturingMode;->name()Ljava/lang/String;

    move-result-object v1

    .line 140
    invoke-virtual {p1, v3, v1}, Lcom/sonymobile/cinemapro/preference/CinemaProPreferences;->setString(Ljava/lang/String;Ljava/lang/String;)V

    .line 148
    :cond_5
    :goto_1
    invoke-static {v2}, Lcom/sonymobile/cinemapro/setting/CinemaSettingsMigrator;->getKey(Ljava/lang/String;)Lcom/sonymobile/cinemapro/setting/CinemaSettingKeys$Key;

    move-result-object v1

    if-nez v1, :cond_0

    .line 150
    invoke-virtual {p1, v2}, Lcom/sonymobile/cinemapro/preference/CinemaProPreferences;->remove(Ljava/lang/String;)V

    goto/16 :goto_0

    .line 153
    :cond_6
    sget-object v0, Lcom/sonymobile/cinemapro/setting/CinemaSettingKeys;->KEY_VERSION:Lcom/sonymobile/cinemapro/setting/CinemaSettingKeys$Key;

    invoke-virtual {v0}, Lcom/sonymobile/cinemapro/setting/CinemaSettingKeys$Key;->getName()Ljava/lang/String;

    move-result-object v0

    add-int/lit8 p0, p0, 0x1

    invoke-virtual {p1, v0, p0}, Lcom/sonymobile/cinemapro/preference/CinemaProPreferences;->setInt(Ljava/lang/String;I)V

    .line 154
    invoke-virtual {p1}, Lcom/sonymobile/cinemapro/preference/CinemaProPreferences;->apply()V

    return-void
.end method

.method private static migrateInternal()V
    .locals 3

    .line 111
    new-instance v0, Lcom/sonymobile/cinemapro/preference/CinemaProPreferences;

    .line 112
    invoke-static {}, Lcom/sonymobile/cinemapro/CinemaProApplication;->getContext()Landroid/content/Context;

    move-result-object v1

    invoke-direct {v0, v1}, Lcom/sonymobile/cinemapro/preference/CinemaProPreferences;-><init>(Landroid/content/Context;)V

    .line 113
    sget-object v1, Lcom/sonymobile/cinemapro/setting/CinemaSettingKeys;->KEY_VERSION:Lcom/sonymobile/cinemapro/setting/CinemaSettingKeys$Key;

    invoke-virtual {v1}, Lcom/sonymobile/cinemapro/setting/CinemaSettingKeys$Key;->getName()Ljava/lang/String;

    move-result-object v1

    const/4 v2, 0x0

    invoke-virtual {v0, v1, v2}, Lcom/sonymobile/cinemapro/preference/CinemaProPreferences;->getInt(Ljava/lang/String;I)I

    move-result v1

    :goto_0
    const/4 v2, 0x1

    if-ge v1, v2, :cond_0

    .line 115
    invoke-static {v1, v0}, Lcom/sonymobile/cinemapro/setting/CinemaSettingsMigrator;->migrateEachVersion(ILcom/sonymobile/cinemapro/preference/CinemaProPreferences;)V

    add-int/lit8 v1, v1, 0x1

    goto :goto_0

    .line 117
    :cond_0
    invoke-static {}, Lcom/sonymobile/cinemapro/setting/CinemaSettingsMigrator;->onMigrateCompleted()V

    return-void
.end method

.method private static onMigrateCompleted()V
    .locals 2

    .line 260
    sget-boolean v0, Lcom/sonymobile/cinemapro/setting/CinemaSettingsMigrator;->DEBUG_ENABLED:Z

    if-eqz v0, :cond_0

    const-string v0, "cinemamigrator"

    const-string v1, "Migrate completed."

    invoke-static {v0, v1}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 261
    :cond_0
    sget-object v0, Lcom/sonymobile/cinemapro/setting/CinemaSettingsMigrator;->sLockObject:Ljava/lang/Object;

    monitor-enter v0

    .line 262
    :try_start_0
    sget-object v1, Lcom/sonymobile/cinemapro/setting/CinemaSettingsMigrator;->sLatch:Ljava/util/concurrent/CountDownLatch;

    invoke-virtual {v1}, Ljava/util/concurrent/CountDownLatch;->countDown()V

    const/4 v1, 0x1

    .line 263
    sput-boolean v1, Lcom/sonymobile/cinemapro/setting/CinemaSettingsMigrator;->sIsCompleted:Z

    .line 264
    monitor-exit v0

    return-void

    :catchall_0
    move-exception v1

    monitor-exit v0
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    throw v1
.end method
