.class public Lcom/sonymobile/cinemapro/parameter/UserSettingsLoaderImpl;
.super Ljava/lang/Object;
.source "UserSettingsLoaderImpl.java"

# interfaces
.implements Lcom/sonymobile/cinemapro/setting/UserSettingsLoader;


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/sonymobile/cinemapro/parameter/UserSettingsLoaderImpl$LoadTask;
    }
.end annotation


# static fields
.field private static final FINGERPRINT_KEY:Ljava/lang/String; = "android.os.Build.FINGERPRINT"

.field private static final THREAD_NAME:Ljava/lang/String; = "SettingLoadTask"


# instance fields
.field private final mCommonParameters:Lcom/sonymobile/cinemapro/parameter/ModeIndependentParams;

.field private final mContext:Landroid/content/Context;

.field private final mEntryLock:Ljava/lang/Object;

.field private mIsCompleted:Z

.field private final mListeners:Ljava/util/LinkedList;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/LinkedList<",
            "Lcom/sonymobile/cinemapro/setting/UserSettingsLoader$OnLoadCompletedListener;",
            ">;"
        }
    .end annotation
.end field

.field private mLoadTaskFuture:Ljava/util/concurrent/Future;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/concurrent/Future<",
            "*>;"
        }
    .end annotation
.end field

.field private final mParametersEntries:Ljava/util/Map;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/Map<",
            "Lcom/sonymobile/cinemapro/configuration/parameters/CapturingMode;",
            "Lcom/sonymobile/cinemapro/parameter/Parameters;",
            ">;"
        }
    .end annotation
.end field

.field private final mSetupExecutor:Ljava/util/concurrent/ExecutorService;

.field private final mSharedPrefsAccessor:Lcom/sonymobile/cinemapro/setting/SharedPreferencesAccessor;


# direct methods
.method static bridge synthetic -$$Nest$fgetmContext(Lcom/sonymobile/cinemapro/parameter/UserSettingsLoaderImpl;)Landroid/content/Context;
    .locals 0

    iget-object p0, p0, Lcom/sonymobile/cinemapro/parameter/UserSettingsLoaderImpl;->mContext:Landroid/content/Context;

    return-object p0
.end method

.method static bridge synthetic -$$Nest$fgetmEntryLock(Lcom/sonymobile/cinemapro/parameter/UserSettingsLoaderImpl;)Ljava/lang/Object;
    .locals 0

    iget-object p0, p0, Lcom/sonymobile/cinemapro/parameter/UserSettingsLoaderImpl;->mEntryLock:Ljava/lang/Object;

    return-object p0
.end method

.method static bridge synthetic -$$Nest$fgetmIsCompleted(Lcom/sonymobile/cinemapro/parameter/UserSettingsLoaderImpl;)Z
    .locals 0

    iget-boolean p0, p0, Lcom/sonymobile/cinemapro/parameter/UserSettingsLoaderImpl;->mIsCompleted:Z

    return p0
.end method

.method static bridge synthetic -$$Nest$fgetmListeners(Lcom/sonymobile/cinemapro/parameter/UserSettingsLoaderImpl;)Ljava/util/LinkedList;
    .locals 0

    iget-object p0, p0, Lcom/sonymobile/cinemapro/parameter/UserSettingsLoaderImpl;->mListeners:Ljava/util/LinkedList;

    return-object p0
.end method

.method static bridge synthetic -$$Nest$fgetmParametersEntries(Lcom/sonymobile/cinemapro/parameter/UserSettingsLoaderImpl;)Ljava/util/Map;
    .locals 0

    iget-object p0, p0, Lcom/sonymobile/cinemapro/parameter/UserSettingsLoaderImpl;->mParametersEntries:Ljava/util/Map;

    return-object p0
.end method

.method static bridge synthetic -$$Nest$fputmIsCompleted(Lcom/sonymobile/cinemapro/parameter/UserSettingsLoaderImpl;Z)V
    .locals 0

    iput-boolean p1, p0, Lcom/sonymobile/cinemapro/parameter/UserSettingsLoaderImpl;->mIsCompleted:Z

    return-void
.end method

.method static bridge synthetic -$$Nest$mapplyDefaultParameters(Lcom/sonymobile/cinemapro/parameter/UserSettingsLoaderImpl;Landroid/content/Context;)V
    .locals 0

    invoke-direct {p0, p1}, Lcom/sonymobile/cinemapro/parameter/UserSettingsLoaderImpl;->applyDefaultParameters(Landroid/content/Context;)V

    return-void
.end method

.method static bridge synthetic -$$Nest$mloadInternal(Lcom/sonymobile/cinemapro/parameter/UserSettingsLoaderImpl;Ljava/util/Map;)V
    .locals 0

    invoke-direct {p0, p1}, Lcom/sonymobile/cinemapro/parameter/UserSettingsLoaderImpl;->loadInternal(Ljava/util/Map;)V

    return-void
.end method

.method public constructor <init>(Landroid/content/Context;)V
    .locals 2

    .line 99
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 46
    new-instance v0, Ljava/util/HashMap;

    invoke-direct {v0}, Ljava/util/HashMap;-><init>()V

    iput-object v0, p0, Lcom/sonymobile/cinemapro/parameter/UserSettingsLoaderImpl;->mParametersEntries:Ljava/util/Map;

    .line 48
    new-instance v0, Ljava/util/LinkedList;

    invoke-direct {v0}, Ljava/util/LinkedList;-><init>()V

    iput-object v0, p0, Lcom/sonymobile/cinemapro/parameter/UserSettingsLoaderImpl;->mListeners:Ljava/util/LinkedList;

    .line 51
    new-instance v0, Ljava/lang/Object;

    invoke-direct {v0}, Ljava/lang/Object;-><init>()V

    iput-object v0, p0, Lcom/sonymobile/cinemapro/parameter/UserSettingsLoaderImpl;->mEntryLock:Ljava/lang/Object;

    const/4 v0, 0x0

    .line 53
    iput-boolean v0, p0, Lcom/sonymobile/cinemapro/parameter/UserSettingsLoaderImpl;->mIsCompleted:Z

    const/4 v0, 0x0

    .line 54
    iput-object v0, p0, Lcom/sonymobile/cinemapro/parameter/UserSettingsLoaderImpl;->mLoadTaskFuture:Ljava/util/concurrent/Future;

    .line 100
    iput-object p1, p0, Lcom/sonymobile/cinemapro/parameter/UserSettingsLoaderImpl;->mContext:Landroid/content/Context;

    .line 101
    new-instance v0, Lcom/sonymobile/cinemapro/parameter/ModeIndependentParams;

    invoke-direct {v0}, Lcom/sonymobile/cinemapro/parameter/ModeIndependentParams;-><init>()V

    iput-object v0, p0, Lcom/sonymobile/cinemapro/parameter/UserSettingsLoaderImpl;->mCommonParameters:Lcom/sonymobile/cinemapro/parameter/ModeIndependentParams;

    .line 102
    invoke-virtual {v0}, Lcom/sonymobile/cinemapro/parameter/ModeIndependentParams;->clear()V

    .line 103
    new-instance v0, Lcom/sonymobile/cinemapro/setting/SharedPreferencesAccessor;

    const-string v1, "com.sonymobile.cinemapro.shared_preferences"

    invoke-direct {v0, p1, v1}, Lcom/sonymobile/cinemapro/setting/SharedPreferencesAccessor;-><init>(Landroid/content/Context;Ljava/lang/String;)V

    iput-object v0, p0, Lcom/sonymobile/cinemapro/parameter/UserSettingsLoaderImpl;->mSharedPrefsAccessor:Lcom/sonymobile/cinemapro/setting/SharedPreferencesAccessor;

    .line 106
    invoke-static {}, Lcom/sonymobile/cinemapro/CinemaProApplication;->getContext()Landroid/content/Context;

    move-result-object p1

    const-string v0, "SettingLoadTask"

    invoke-static {p1, v0}, Lcom/sonymobile/cinemapro/common/util/ThreadUtil;->buildExecutor(Landroid/content/Context;Ljava/lang/String;)Ljava/util/concurrent/ExecutorService;

    move-result-object p1

    iput-object p1, p0, Lcom/sonymobile/cinemapro/parameter/UserSettingsLoaderImpl;->mSetupExecutor:Ljava/util/concurrent/ExecutorService;

    return-void
.end method

.method private applyDefaultParameters(Landroid/content/Context;)V
    .locals 5

    .line 236
    new-instance v0, Lcom/sonymobile/cinemapro/setting/SharedPreferencesAccessor;

    const-string v1, "com.sonymobile.cinemapro.shared_preferences"

    invoke-direct {v0, p1, v1}, Lcom/sonymobile/cinemapro/setting/SharedPreferencesAccessor;-><init>(Landroid/content/Context;Ljava/lang/String;)V

    .line 240
    new-instance p1, Lcom/sonymobile/cinemapro/parameter/ModeIndependentParams;

    invoke-direct {p1}, Lcom/sonymobile/cinemapro/parameter/ModeIndependentParams;-><init>()V

    .line 241
    invoke-static {}, Lcom/sonymobile/cinemapro/configuration/parameters/CapturingMode;->getValidOptions()Ljava/util/List;

    move-result-object v1

    invoke-interface {v1}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v1

    :goto_0
    invoke-interface {v1}, Ljava/util/Iterator;->hasNext()Z

    move-result v2

    if-eqz v2, :cond_0

    invoke-interface {v1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Lcom/sonymobile/cinemapro/configuration/parameters/CapturingMode;

    .line 242
    new-instance v3, Ljava/lang/StringBuilder;

    const-string v4, "create default "

    invoke-direct {v3, v4}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v3, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object v3

    const-string v4, " Parameters"

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    filled-new-array {v3}, [Ljava/lang/String;

    move-result-object v3

    invoke-static {v3}, Lcom/sonymobile/cinemapro/common/util/CamLog;->d([Ljava/lang/String;)V

    .line 243
    iget-object v3, p0, Lcom/sonymobile/cinemapro/parameter/UserSettingsLoaderImpl;->mContext:Landroid/content/Context;

    invoke-static {v3, v2, p1}, Lcom/sonymobile/cinemapro/parameter/Parameters;->create(Landroid/content/Context;Lcom/sonymobile/cinemapro/configuration/parameters/CapturingMode;Lcom/sonymobile/cinemapro/parameter/ModeIndependentParams;)Lcom/sonymobile/cinemapro/parameter/Parameters;

    move-result-object v2

    .line 244
    const-string v3, "prepareHolder"

    filled-new-array {v3}, [Ljava/lang/String;

    move-result-object v3

    invoke-static {v3}, Lcom/sonymobile/cinemapro/common/util/CamLog;->d([Ljava/lang/String;)V

    .line 245
    invoke-virtual {v2, v0}, Lcom/sonymobile/cinemapro/parameter/Parameters;->prepareHolder(Lcom/sonymobile/cinemapro/setting/SharedPreferencesAccessor;)V

    .line 246
    const-string v3, "writeSharedPrefs"

    filled-new-array {v3}, [Ljava/lang/String;

    move-result-object v3

    invoke-static {v3}, Lcom/sonymobile/cinemapro/common/util/CamLog;->d([Ljava/lang/String;)V

    .line 247
    invoke-virtual {v2, v0}, Lcom/sonymobile/cinemapro/parameter/Parameters;->writeSharedPrefs(Lcom/sonymobile/cinemapro/setting/SharedPreferencesAccessor;)V

    goto :goto_0

    .line 251
    :cond_0
    sget-object p0, Landroid/os/Build;->FINGERPRINT:Ljava/lang/String;

    .line 252
    const-string p1, "android.os.Build.FINGERPRINT"

    const/4 v1, 0x0

    invoke-virtual {v0, p1, p0, v1}, Lcom/sonymobile/cinemapro/setting/SharedPreferencesAccessor;->writeString(Ljava/lang/String;Ljava/lang/String;Z)V

    .line 254
    const-string p0, "writeParameters"

    filled-new-array {p0}, [Ljava/lang/String;

    move-result-object p0

    invoke-static {p0}, Lcom/sonymobile/cinemapro/common/util/CamLog;->d([Ljava/lang/String;)V

    .line 255
    invoke-virtual {v0, v1}, Lcom/sonymobile/cinemapro/setting/SharedPreferencesAccessor;->writeParameters(Z)V

    .line 256
    const-string p0, "apply"

    filled-new-array {p0}, [Ljava/lang/String;

    move-result-object p0

    invoke-static {p0}, Lcom/sonymobile/cinemapro/common/util/CamLog;->d([Ljava/lang/String;)V

    .line 257
    invoke-virtual {v0}, Lcom/sonymobile/cinemapro/setting/SharedPreferencesAccessor;->apply()V

    return-void
.end method

.method private loadInternal(Ljava/util/Map;)V
    .locals 5
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/Map<",
            "Lcom/sonymobile/cinemapro/configuration/parameters/CapturingMode;",
            "Lcom/sonymobile/cinemapro/parameter/Parameters;",
            ">;)V"
        }
    .end annotation

    .line 181
    const-string v0, "loadInternal: E"

    filled-new-array {v0}, [Ljava/lang/String;

    move-result-object v0

    invoke-static {v0}, Lcom/sonymobile/cinemapro/common/util/CamLog;->d([Ljava/lang/String;)V

    .line 182
    new-instance v0, Ljava/util/HashMap;

    invoke-direct {v0}, Ljava/util/HashMap;-><init>()V

    .line 185
    invoke-static {}, Lcom/sonymobile/cinemapro/configuration/parameters/CapturingMode;->getValidOptions()Ljava/util/List;

    move-result-object v1

    invoke-interface {v1}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v1

    :goto_0
    invoke-interface {v1}, Ljava/util/Iterator;->hasNext()Z

    move-result v2

    if-eqz v2, :cond_0

    invoke-interface {v1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Lcom/sonymobile/cinemapro/configuration/parameters/CapturingMode;

    .line 186
    new-instance v3, Ljava/lang/StringBuilder;

    const-string v4, "load "

    invoke-direct {v3, v4}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v3, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object v3

    const-string v4, " Parameters"

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    filled-new-array {v3}, [Ljava/lang/String;

    move-result-object v3

    invoke-static {v3}, Lcom/sonymobile/cinemapro/common/util/CamLog;->d([Ljava/lang/String;)V

    .line 187
    iget-object v3, p0, Lcom/sonymobile/cinemapro/parameter/UserSettingsLoaderImpl;->mContext:Landroid/content/Context;

    iget-object v4, p0, Lcom/sonymobile/cinemapro/parameter/UserSettingsLoaderImpl;->mCommonParameters:Lcom/sonymobile/cinemapro/parameter/ModeIndependentParams;

    invoke-static {v3, v2, v4}, Lcom/sonymobile/cinemapro/parameter/Parameters;->create(Landroid/content/Context;Lcom/sonymobile/cinemapro/configuration/parameters/CapturingMode;Lcom/sonymobile/cinemapro/parameter/ModeIndependentParams;)Lcom/sonymobile/cinemapro/parameter/Parameters;

    move-result-object v3

    .line 188
    const-string v4, "prepareHolder"

    filled-new-array {v4}, [Ljava/lang/String;

    move-result-object v4

    invoke-static {v4}, Lcom/sonymobile/cinemapro/common/util/CamLog;->d([Ljava/lang/String;)V

    .line 189
    iget-object v4, p0, Lcom/sonymobile/cinemapro/parameter/UserSettingsLoaderImpl;->mSharedPrefsAccessor:Lcom/sonymobile/cinemapro/setting/SharedPreferencesAccessor;

    invoke-virtual {v3, v4}, Lcom/sonymobile/cinemapro/parameter/Parameters;->prepareHolder(Lcom/sonymobile/cinemapro/setting/SharedPreferencesAccessor;)V

    .line 190
    const-string v4, "put params."

    filled-new-array {v4}, [Ljava/lang/String;

    move-result-object v4

    invoke-static {v4}, Lcom/sonymobile/cinemapro/common/util/CamLog;->d([Ljava/lang/String;)V

    .line 191
    invoke-interface {v0, v2, v3}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    goto :goto_0

    .line 195
    :cond_0
    const-string v1, "Read params from shared prefs."

    filled-new-array {v1}, [Ljava/lang/String;

    move-result-object v1

    invoke-static {v1}, Lcom/sonymobile/cinemapro/common/util/CamLog;->d([Ljava/lang/String;)V

    .line 196
    new-instance v1, Ljava/util/ArrayList;

    invoke-direct {v1}, Ljava/util/ArrayList;-><init>()V

    .line 197
    invoke-static {}, Lcom/sonymobile/cinemapro/configuration/UserSettingKey;->values()[Lcom/sonymobile/cinemapro/configuration/UserSettingKey;

    move-result-object v2

    invoke-static {v2}, Ljava/util/Arrays;->asList([Ljava/lang/Object;)Ljava/util/List;

    move-result-object v2

    invoke-interface {v1, v2}, Ljava/util/List;->addAll(Ljava/util/Collection;)Z

    .line 198
    iget-object v2, p0, Lcom/sonymobile/cinemapro/parameter/UserSettingsLoaderImpl;->mSharedPrefsAccessor:Lcom/sonymobile/cinemapro/setting/SharedPreferencesAccessor;

    invoke-virtual {v2, v1}, Lcom/sonymobile/cinemapro/setting/SharedPreferencesAccessor;->readParameters(Ljava/util/List;)V

    .line 201
    const-string v1, "Read other params."

    filled-new-array {v1}, [Ljava/lang/String;

    move-result-object v1

    invoke-static {v1}, Lcom/sonymobile/cinemapro/common/util/CamLog;->d([Ljava/lang/String;)V

    .line 202
    invoke-interface {v0}, Ljava/util/Map;->values()Ljava/util/Collection;

    move-result-object v1

    invoke-interface {v1}, Ljava/util/Collection;->iterator()Ljava/util/Iterator;

    move-result-object v1

    :goto_1
    invoke-interface {v1}, Ljava/util/Iterator;->hasNext()Z

    move-result v2

    if-eqz v2, :cond_1

    invoke-interface {v1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Lcom/sonymobile/cinemapro/parameter/Parameters;

    .line 203
    iget-object v3, p0, Lcom/sonymobile/cinemapro/parameter/UserSettingsLoaderImpl;->mSharedPrefsAccessor:Lcom/sonymobile/cinemapro/setting/SharedPreferencesAccessor;

    invoke-virtual {v2, v3}, Lcom/sonymobile/cinemapro/parameter/Parameters;->readSharedPrefs(Lcom/sonymobile/cinemapro/setting/SharedPreferencesAccessor;)V

    .line 204
    invoke-virtual {v2}, Lcom/sonymobile/cinemapro/parameter/Parameters;->commit()V

    .line 205
    iget-object v3, v2, Lcom/sonymobile/cinemapro/parameter/Parameters;->capturingMode:Lcom/sonymobile/cinemapro/configuration/parameters/CapturingMode;

    invoke-interface {p1, v3, v2}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 206
    invoke-direct {p0}, Lcom/sonymobile/cinemapro/parameter/UserSettingsLoaderImpl;->notifyEntryReady()V

    goto :goto_1

    .line 209
    :cond_1
    invoke-interface {v0}, Ljava/util/Map;->clear()V

    .line 210
    const-string p0, "loadInternal: X"

    filled-new-array {p0}, [Ljava/lang/String;

    move-result-object p0

    invoke-static {p0}, Lcom/sonymobile/cinemapro/common/util/CamLog;->d([Ljava/lang/String;)V

    return-void
.end method

.method private notifyEntryReady()V
    .locals 2

    .line 261
    new-instance v0, Ljava/lang/Thread;

    new-instance v1, Lcom/sonymobile/cinemapro/parameter/UserSettingsLoaderImpl$1;

    invoke-direct {v1, p0}, Lcom/sonymobile/cinemapro/parameter/UserSettingsLoaderImpl$1;-><init>(Lcom/sonymobile/cinemapro/parameter/UserSettingsLoaderImpl;)V

    invoke-direct {v0, v1}, Ljava/lang/Thread;-><init>(Ljava/lang/Runnable;)V

    .line 268
    invoke-virtual {v0}, Ljava/lang/Thread;->start()V

    return-void
.end method

.method private saveInternal(Ljava/util/Map;Lcom/sonymobile/cinemapro/configuration/parameters/CapturingMode;Ljava/util/Map;)V
    .locals 3
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/Map<",
            "Lcom/sonymobile/cinemapro/configuration/parameters/CapturingMode;",
            "Lcom/sonymobile/cinemapro/parameter/Parameters;",
            ">;",
            "Lcom/sonymobile/cinemapro/configuration/parameters/CapturingMode;",
            "Ljava/util/Map<",
            "Lcom/sonymobile/cinemapro/configuration/parameters/CapturingMode;",
            "Lcom/sonymobile/cinemapro/parameter/Parameters;",
            ">;)V"
        }
    .end annotation

    .line 215
    invoke-interface {p1}, Ljava/util/Map;->entrySet()Ljava/util/Set;

    move-result-object p1

    invoke-interface {p1}, Ljava/util/Set;->iterator()Ljava/util/Iterator;

    move-result-object p1

    :cond_0
    :goto_0
    invoke-interface {p1}, Ljava/util/Iterator;->hasNext()Z

    move-result v0

    if-eqz v0, :cond_2

    invoke-interface {p1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/util/Map$Entry;

    .line 216
    invoke-interface {v0}, Ljava/util/Map$Entry;->getKey()Ljava/lang/Object;

    move-result-object v1

    invoke-interface {p3, v1}, Ljava/util/Map;->containsKey(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_1

    .line 217
    invoke-interface {v0}, Ljava/util/Map$Entry;->getKey()Ljava/lang/Object;

    move-result-object v1

    invoke-interface {p3, v1}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lcom/sonymobile/cinemapro/parameter/Parameters;

    .line 218
    invoke-interface {v0}, Ljava/util/Map$Entry;->getValue()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Lcom/sonymobile/cinemapro/parameter/Parameters;

    iget-object v2, v2, Lcom/sonymobile/cinemapro/parameter/Parameters;->mHolders:Ljava/util/Map;

    iget-object v1, v1, Lcom/sonymobile/cinemapro/parameter/Parameters;->mHolders:Ljava/util/Map;

    invoke-static {v2, v1}, Lcom/sonymobile/cinemapro/parameter/ParameterUtil;->copy(Ljava/util/Map;Ljava/util/Map;)V

    .line 220
    :cond_1
    invoke-interface {v0}, Ljava/util/Map$Entry;->getKey()Ljava/lang/Object;

    move-result-object v1

    if-ne v1, p2, :cond_0

    .line 221
    iget-object v1, p0, Lcom/sonymobile/cinemapro/parameter/UserSettingsLoaderImpl;->mCommonParameters:Lcom/sonymobile/cinemapro/parameter/ModeIndependentParams;

    invoke-interface {v0}, Ljava/util/Map$Entry;->getValue()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/sonymobile/cinemapro/parameter/Parameters;

    iget-object v0, v0, Lcom/sonymobile/cinemapro/parameter/Parameters;->mIndependentParams:Lcom/sonymobile/cinemapro/parameter/ModeIndependentParams;

    invoke-virtual {v1, v0}, Lcom/sonymobile/cinemapro/parameter/ModeIndependentParams;->setValues(Lcom/sonymobile/cinemapro/parameter/ModeIndependentParams;)V

    goto :goto_0

    .line 225
    :cond_2
    invoke-interface {p3}, Ljava/util/Map;->entrySet()Ljava/util/Set;

    move-result-object p1

    invoke-interface {p1}, Ljava/util/Set;->iterator()Ljava/util/Iterator;

    move-result-object p1

    :goto_1
    invoke-interface {p1}, Ljava/util/Iterator;->hasNext()Z

    move-result p2

    if-eqz p2, :cond_3

    invoke-interface {p1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object p2

    check-cast p2, Ljava/util/Map$Entry;

    .line 226
    invoke-interface {p2}, Ljava/util/Map$Entry;->getValue()Ljava/lang/Object;

    move-result-object p3

    check-cast p3, Lcom/sonymobile/cinemapro/parameter/Parameters;

    iget-object p3, p3, Lcom/sonymobile/cinemapro/parameter/Parameters;->mIndependentParams:Lcom/sonymobile/cinemapro/parameter/ModeIndependentParams;

    iget-object v0, p0, Lcom/sonymobile/cinemapro/parameter/UserSettingsLoaderImpl;->mCommonParameters:Lcom/sonymobile/cinemapro/parameter/ModeIndependentParams;

    invoke-virtual {p3, v0}, Lcom/sonymobile/cinemapro/parameter/ModeIndependentParams;->setValues(Lcom/sonymobile/cinemapro/parameter/ModeIndependentParams;)V

    .line 227
    invoke-interface {p2}, Ljava/util/Map$Entry;->getValue()Ljava/lang/Object;

    move-result-object p2

    check-cast p2, Lcom/sonymobile/cinemapro/parameter/Parameters;

    iget-object p3, p0, Lcom/sonymobile/cinemapro/parameter/UserSettingsLoaderImpl;->mSharedPrefsAccessor:Lcom/sonymobile/cinemapro/setting/SharedPreferencesAccessor;

    invoke-virtual {p2, p3}, Lcom/sonymobile/cinemapro/parameter/Parameters;->writeSharedPrefs(Lcom/sonymobile/cinemapro/setting/SharedPreferencesAccessor;)V

    goto :goto_1

    .line 230
    :cond_3
    iget-object p1, p0, Lcom/sonymobile/cinemapro/parameter/UserSettingsLoaderImpl;->mSharedPrefsAccessor:Lcom/sonymobile/cinemapro/setting/SharedPreferencesAccessor;

    const/4 p2, 0x0

    invoke-virtual {p1, p2}, Lcom/sonymobile/cinemapro/setting/SharedPreferencesAccessor;->writeParameters(Z)V

    .line 232
    iget-object p0, p0, Lcom/sonymobile/cinemapro/parameter/UserSettingsLoaderImpl;->mSharedPrefsAccessor:Lcom/sonymobile/cinemapro/setting/SharedPreferencesAccessor;

    invoke-virtual {p0}, Lcom/sonymobile/cinemapro/setting/SharedPreferencesAccessor;->apply()V

    return-void
.end method


# virtual methods
.method public clearMasterData()V
    .locals 1

    .line 134
    iget-object p0, p0, Lcom/sonymobile/cinemapro/parameter/UserSettingsLoaderImpl;->mSharedPrefsAccessor:Lcom/sonymobile/cinemapro/setting/SharedPreferencesAccessor;

    const/4 v0, 0x1

    invoke-virtual {p0, v0}, Lcom/sonymobile/cinemapro/setting/SharedPreferencesAccessor;->clear(Z)V

    return-void
.end method

.method public getSharedPreferencesAccessor()Lcom/sonymobile/cinemapro/setting/SharedPreferencesAccessor;
    .locals 0

    .line 162
    iget-object p0, p0, Lcom/sonymobile/cinemapro/parameter/UserSettingsLoaderImpl;->mSharedPrefsAccessor:Lcom/sonymobile/cinemapro/setting/SharedPreferencesAccessor;

    return-object p0
.end method

.method public getUserSettingParameters(Landroid/content/Context;Lcom/sonymobile/cinemapro/configuration/parameters/CapturingMode;Lcom/sonymobile/cinemapro/parameter/ModeIndependentParams;Z)Lcom/sonymobile/cinemapro/parameter/Parameters;
    .locals 6

    .line 140
    const-string v0, "invoked"

    filled-new-array {v0}, [Ljava/lang/String;

    move-result-object v0

    invoke-static {v0}, Lcom/sonymobile/cinemapro/common/util/CamLog;->d([Ljava/lang/String;)V

    .line 141
    invoke-static {}, Landroid/os/SystemClock;->uptimeMillis()J

    move-result-wide v0

    .line 142
    :goto_0
    iget-object v2, p0, Lcom/sonymobile/cinemapro/parameter/UserSettingsLoaderImpl;->mParametersEntries:Ljava/util/Map;

    invoke-interface {v2, p2}, Ljava/util/Map;->containsKey(Ljava/lang/Object;)Z

    move-result v2

    if-nez v2, :cond_0

    .line 143
    iget-object v2, p0, Lcom/sonymobile/cinemapro/parameter/UserSettingsLoaderImpl;->mEntryLock:Ljava/lang/Object;

    monitor-enter v2

    .line 145
    :try_start_0
    iget-object v3, p0, Lcom/sonymobile/cinemapro/parameter/UserSettingsLoaderImpl;->mEntryLock:Ljava/lang/Object;

    const-wide/16 v4, 0x5

    invoke-virtual {v3, v4, v5}, Ljava/lang/Object;->wait(J)V
    :try_end_0
    .catch Ljava/lang/InterruptedException; {:try_start_0 .. :try_end_0} :catch_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    goto :goto_1

    :catchall_0
    move-exception p0

    goto :goto_2

    :catch_0
    const/4 v3, 0x1

    .line 147
    :try_start_1
    new-array v3, v3, [Ljava/lang/String;

    const-string v4, "Interrupted to wait"

    const/4 v5, 0x0

    aput-object v4, v3, v5

    invoke-static {v3}, Lcom/sonymobile/cinemapro/common/util/CamLog;->d([Ljava/lang/String;)V

    .line 149
    :goto_1
    monitor-exit v2

    goto :goto_0

    :goto_2
    monitor-exit v2
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    throw p0

    .line 153
    :cond_0
    invoke-static {}, Landroid/os/SystemClock;->uptimeMillis()J

    move-result-wide v2

    sub-long/2addr v2, v0

    .line 154
    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "getUserSettingParameters(): wait loading for "

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0, v2, v3}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, "ms"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    filled-new-array {v0}, [Ljava/lang/String;

    move-result-object v0

    invoke-static {v0}, Lcom/sonymobile/cinemapro/common/util/CamLog;->d([Ljava/lang/String;)V

    .line 156
    iget-object p0, p0, Lcom/sonymobile/cinemapro/parameter/UserSettingsLoaderImpl;->mParametersEntries:Ljava/util/Map;

    invoke-interface {p0, p2}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Lcom/sonymobile/cinemapro/parameter/Parameters;

    invoke-virtual {p0, p1, p2, p3, p4}, Lcom/sonymobile/cinemapro/parameter/Parameters;->copy(Landroid/content/Context;Lcom/sonymobile/cinemapro/configuration/parameters/CapturingMode;Lcom/sonymobile/cinemapro/parameter/ModeIndependentParams;Z)Lcom/sonymobile/cinemapro/parameter/Parameters;

    move-result-object p0

    return-object p0
.end method

.method public declared-synchronized load()V
    .locals 3

    monitor-enter p0

    .line 111
    :try_start_0
    iget-object v0, p0, Lcom/sonymobile/cinemapro/parameter/UserSettingsLoaderImpl;->mLoadTaskFuture:Ljava/util/concurrent/Future;

    if-eqz v0, :cond_0

    invoke-interface {v0}, Ljava/util/concurrent/Future;->isDone()Z

    move-result v0

    if-nez v0, :cond_0

    const/4 v0, 0x1

    .line 112
    new-array v0, v0, [Ljava/lang/String;

    const-string v1, "duplicated load call"

    const/4 v2, 0x0

    aput-object v1, v0, v2

    invoke-static {v0}, Lcom/sonymobile/cinemapro/common/util/CamLog;->d([Ljava/lang/String;)V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 113
    monitor-exit p0

    return-void

    .line 115
    :cond_0
    :try_start_1
    iget-object v0, p0, Lcom/sonymobile/cinemapro/parameter/UserSettingsLoaderImpl;->mSetupExecutor:Ljava/util/concurrent/ExecutorService;

    new-instance v1, Lcom/sonymobile/cinemapro/parameter/UserSettingsLoaderImpl$LoadTask;

    const/4 v2, 0x0

    invoke-direct {v1, p0, v2}, Lcom/sonymobile/cinemapro/parameter/UserSettingsLoaderImpl$LoadTask;-><init>(Lcom/sonymobile/cinemapro/parameter/UserSettingsLoaderImpl;Lcom/sonymobile/cinemapro/parameter/UserSettingsLoaderImpl$LoadTask-IA;)V

    invoke-interface {v0, v1}, Ljava/util/concurrent/ExecutorService;->submit(Ljava/lang/Runnable;)Ljava/util/concurrent/Future;

    move-result-object v0

    iput-object v0, p0, Lcom/sonymobile/cinemapro/parameter/UserSettingsLoaderImpl;->mLoadTaskFuture:Ljava/util/concurrent/Future;
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    .line 116
    monitor-exit p0

    return-void

    :catchall_0
    move-exception v0

    monitor-exit p0

    throw v0
.end method

.method public declared-synchronized registerLoadCompletedListener(Lcom/sonymobile/cinemapro/setting/UserSettingsLoader$OnLoadCompletedListener;)V
    .locals 1

    monitor-enter p0

    if-eqz p1, :cond_0

    .line 168
    :try_start_0
    iget-object v0, p0, Lcom/sonymobile/cinemapro/parameter/UserSettingsLoaderImpl;->mListeners:Ljava/util/LinkedList;

    invoke-virtual {v0, p1}, Ljava/util/LinkedList;->add(Ljava/lang/Object;)Z

    .line 169
    iget-boolean v0, p0, Lcom/sonymobile/cinemapro/parameter/UserSettingsLoaderImpl;->mIsCompleted:Z

    if-eqz v0, :cond_0

    .line 170
    invoke-interface {p1}, Lcom/sonymobile/cinemapro/setting/UserSettingsLoader$OnLoadCompletedListener;->onLoadCompleted()V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    goto :goto_0

    :catchall_0
    move-exception p1

    monitor-exit p0

    throw p1

    .line 173
    :cond_0
    :goto_0
    monitor-exit p0

    return-void
.end method

.method public declared-synchronized release()V
    .locals 1

    monitor-enter p0

    .line 126
    :try_start_0
    iget-object v0, p0, Lcom/sonymobile/cinemapro/parameter/UserSettingsLoaderImpl;->mListeners:Ljava/util/LinkedList;

    invoke-virtual {v0}, Ljava/util/LinkedList;->clear()V

    .line 127
    iget-object v0, p0, Lcom/sonymobile/cinemapro/parameter/UserSettingsLoaderImpl;->mParametersEntries:Ljava/util/Map;

    invoke-interface {v0}, Ljava/util/Map;->clear()V

    .line 128
    iget-object v0, p0, Lcom/sonymobile/cinemapro/parameter/UserSettingsLoaderImpl;->mCommonParameters:Lcom/sonymobile/cinemapro/parameter/ModeIndependentParams;

    invoke-virtual {v0}, Lcom/sonymobile/cinemapro/parameter/ModeIndependentParams;->clear()V

    const/4 v0, 0x0

    .line 129
    iput-boolean v0, p0, Lcom/sonymobile/cinemapro/parameter/UserSettingsLoaderImpl;->mIsCompleted:Z
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 130
    monitor-exit p0

    return-void

    :catchall_0
    move-exception v0

    monitor-exit p0

    throw v0
.end method

.method public declared-synchronized save(Ljava/util/Map;Lcom/sonymobile/cinemapro/configuration/parameters/CapturingMode;)V
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/Map<",
            "Lcom/sonymobile/cinemapro/configuration/parameters/CapturingMode;",
            "Lcom/sonymobile/cinemapro/parameter/Parameters;",
            ">;",
            "Lcom/sonymobile/cinemapro/configuration/parameters/CapturingMode;",
            ")V"
        }
    .end annotation

    monitor-enter p0

    .line 121
    :try_start_0
    iget-object v0, p0, Lcom/sonymobile/cinemapro/parameter/UserSettingsLoaderImpl;->mParametersEntries:Ljava/util/Map;

    invoke-direct {p0, p1, p2, v0}, Lcom/sonymobile/cinemapro/parameter/UserSettingsLoaderImpl;->saveInternal(Ljava/util/Map;Lcom/sonymobile/cinemapro/configuration/parameters/CapturingMode;Ljava/util/Map;)V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 122
    monitor-exit p0

    return-void

    :catchall_0
    move-exception p1

    monitor-exit p0

    throw p1
.end method

.method public declared-synchronized unregisterLoadCompletedListener(Lcom/sonymobile/cinemapro/setting/UserSettingsLoader$OnLoadCompletedListener;)V
    .locals 1

    monitor-enter p0

    .line 177
    :try_start_0
    iget-object v0, p0, Lcom/sonymobile/cinemapro/parameter/UserSettingsLoaderImpl;->mListeners:Ljava/util/LinkedList;

    invoke-virtual {v0, p1}, Ljava/util/LinkedList;->remove(Ljava/lang/Object;)Z
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 178
    monitor-exit p0

    return-void

    :catchall_0
    move-exception p1

    monitor-exit p0

    throw p1
.end method
