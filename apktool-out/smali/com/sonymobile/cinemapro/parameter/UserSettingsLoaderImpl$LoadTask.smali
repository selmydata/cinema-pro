.class Lcom/sonymobile/cinemapro/parameter/UserSettingsLoaderImpl$LoadTask;
.super Ljava/lang/Object;
.source "UserSettingsLoaderImpl.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/sonymobile/cinemapro/parameter/UserSettingsLoaderImpl;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x2
    name = "LoadTask"
.end annotation


# instance fields
.field final synthetic this$0:Lcom/sonymobile/cinemapro/parameter/UserSettingsLoaderImpl;


# direct methods
.method private constructor <init>(Lcom/sonymobile/cinemapro/parameter/UserSettingsLoaderImpl;)V
    .locals 0

    .line 56
    iput-object p1, p0, Lcom/sonymobile/cinemapro/parameter/UserSettingsLoaderImpl$LoadTask;->this$0:Lcom/sonymobile/cinemapro/parameter/UserSettingsLoaderImpl;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method synthetic constructor <init>(Lcom/sonymobile/cinemapro/parameter/UserSettingsLoaderImpl;Lcom/sonymobile/cinemapro/parameter/UserSettingsLoaderImpl$LoadTask-IA;)V
    .locals 0

    invoke-direct {p0, p1}, Lcom/sonymobile/cinemapro/parameter/UserSettingsLoaderImpl$LoadTask;-><init>(Lcom/sonymobile/cinemapro/parameter/UserSettingsLoaderImpl;)V

    return-void
.end method


# virtual methods
.method public run()V
    .locals 4

    .line 59
    iget-object v0, p0, Lcom/sonymobile/cinemapro/parameter/UserSettingsLoaderImpl$LoadTask;->this$0:Lcom/sonymobile/cinemapro/parameter/UserSettingsLoaderImpl;

    monitor-enter v0

    .line 60
    :try_start_0
    iget-object v1, p0, Lcom/sonymobile/cinemapro/parameter/UserSettingsLoaderImpl$LoadTask;->this$0:Lcom/sonymobile/cinemapro/parameter/UserSettingsLoaderImpl;

    invoke-static {v1}, Lcom/sonymobile/cinemapro/parameter/UserSettingsLoaderImpl;->-$$Nest$fgetmIsCompleted(Lcom/sonymobile/cinemapro/parameter/UserSettingsLoaderImpl;)Z

    move-result v1

    if-eqz v1, :cond_0

    .line 61
    monitor-exit v0

    return-void

    .line 63
    :cond_0
    monitor-exit v0
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_1

    .line 64
    sget-object v0, Lcom/sonymobile/cinemapro/common/util/PerfLog;->LOAD_USER_SETTING_ALL:Lcom/sonymobile/cinemapro/common/util/PerfLog;

    invoke-virtual {v0}, Lcom/sonymobile/cinemapro/common/util/PerfLog;->begin()V

    .line 65
    const-string v0, "start LoadTask"

    filled-new-array {v0}, [Ljava/lang/String;

    move-result-object v0

    invoke-static {v0}, Lcom/sonymobile/cinemapro/common/util/CamLog;->d([Ljava/lang/String;)V

    .line 70
    sget-object v0, Landroid/os/Build;->FINGERPRINT:Ljava/lang/String;

    .line 71
    iget-object v1, p0, Lcom/sonymobile/cinemapro/parameter/UserSettingsLoaderImpl$LoadTask;->this$0:Lcom/sonymobile/cinemapro/parameter/UserSettingsLoaderImpl;

    invoke-virtual {v1}, Lcom/sonymobile/cinemapro/parameter/UserSettingsLoaderImpl;->getSharedPreferencesAccessor()Lcom/sonymobile/cinemapro/setting/SharedPreferencesAccessor;

    move-result-object v1

    const-string v2, "android.os.Build.FINGERPRINT"

    const-string v3, ""

    .line 72
    invoke-virtual {v1, v2, v3}, Lcom/sonymobile/cinemapro/setting/SharedPreferencesAccessor;->readString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    .line 74
    const-string v2, ""

    invoke-virtual {v2, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v2

    const/4 v3, 0x1

    if-eqz v2, :cond_1

    .line 75
    const-string v0, "Initialize UserSettings data by default values due to no fingerprint."

    filled-new-array {v0}, [Ljava/lang/String;

    move-result-object v0

    invoke-static {v0}, Lcom/sonymobile/cinemapro/common/util/CamLog;->d([Ljava/lang/String;)V

    .line 76
    iget-object v0, p0, Lcom/sonymobile/cinemapro/parameter/UserSettingsLoaderImpl$LoadTask;->this$0:Lcom/sonymobile/cinemapro/parameter/UserSettingsLoaderImpl;

    invoke-static {v0}, Lcom/sonymobile/cinemapro/parameter/UserSettingsLoaderImpl;->-$$Nest$fgetmContext(Lcom/sonymobile/cinemapro/parameter/UserSettingsLoaderImpl;)Landroid/content/Context;

    move-result-object v1

    invoke-static {v0, v1}, Lcom/sonymobile/cinemapro/parameter/UserSettingsLoaderImpl;->-$$Nest$mapplyDefaultParameters(Lcom/sonymobile/cinemapro/parameter/UserSettingsLoaderImpl;Landroid/content/Context;)V

    goto :goto_0

    .line 77
    :cond_1
    invoke-virtual {v0, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-nez v1, :cond_2

    .line 79
    iget-object v1, p0, Lcom/sonymobile/cinemapro/parameter/UserSettingsLoaderImpl$LoadTask;->this$0:Lcom/sonymobile/cinemapro/parameter/UserSettingsLoaderImpl;

    invoke-virtual {v1}, Lcom/sonymobile/cinemapro/parameter/UserSettingsLoaderImpl;->getSharedPreferencesAccessor()Lcom/sonymobile/cinemapro/setting/SharedPreferencesAccessor;

    move-result-object v1

    const-string v2, "android.os.Build.FINGERPRINT"

    .line 80
    invoke-virtual {v1, v2, v0, v3}, Lcom/sonymobile/cinemapro/setting/SharedPreferencesAccessor;->writeString(Ljava/lang/String;Ljava/lang/String;Z)V

    .line 83
    :cond_2
    :goto_0
    iget-object v0, p0, Lcom/sonymobile/cinemapro/parameter/UserSettingsLoaderImpl$LoadTask;->this$0:Lcom/sonymobile/cinemapro/parameter/UserSettingsLoaderImpl;

    invoke-static {v0}, Lcom/sonymobile/cinemapro/parameter/UserSettingsLoaderImpl;->-$$Nest$fgetmParametersEntries(Lcom/sonymobile/cinemapro/parameter/UserSettingsLoaderImpl;)Ljava/util/Map;

    move-result-object v1

    invoke-static {v0, v1}, Lcom/sonymobile/cinemapro/parameter/UserSettingsLoaderImpl;->-$$Nest$mloadInternal(Lcom/sonymobile/cinemapro/parameter/UserSettingsLoaderImpl;Ljava/util/Map;)V

    .line 84
    sget-object v0, Lcom/sonymobile/cinemapro/common/util/PerfLog;->LOAD_USER_SETTING_ALL:Lcom/sonymobile/cinemapro/common/util/PerfLog;

    invoke-virtual {v0}, Lcom/sonymobile/cinemapro/common/util/PerfLog;->end()V

    .line 88
    iget-object v1, p0, Lcom/sonymobile/cinemapro/parameter/UserSettingsLoaderImpl$LoadTask;->this$0:Lcom/sonymobile/cinemapro/parameter/UserSettingsLoaderImpl;

    monitor-enter v1

    .line 89
    :try_start_1
    iget-object v0, p0, Lcom/sonymobile/cinemapro/parameter/UserSettingsLoaderImpl$LoadTask;->this$0:Lcom/sonymobile/cinemapro/parameter/UserSettingsLoaderImpl;

    invoke-static {v0, v3}, Lcom/sonymobile/cinemapro/parameter/UserSettingsLoaderImpl;->-$$Nest$fputmIsCompleted(Lcom/sonymobile/cinemapro/parameter/UserSettingsLoaderImpl;Z)V

    .line 90
    iget-object p0, p0, Lcom/sonymobile/cinemapro/parameter/UserSettingsLoaderImpl$LoadTask;->this$0:Lcom/sonymobile/cinemapro/parameter/UserSettingsLoaderImpl;

    invoke-static {p0}, Lcom/sonymobile/cinemapro/parameter/UserSettingsLoaderImpl;->-$$Nest$fgetmListeners(Lcom/sonymobile/cinemapro/parameter/UserSettingsLoaderImpl;)Ljava/util/LinkedList;

    move-result-object p0

    .line 91
    monitor-exit v1
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    .line 92
    invoke-virtual {p0}, Ljava/util/LinkedList;->iterator()Ljava/util/Iterator;

    move-result-object p0

    :goto_1
    invoke-interface {p0}, Ljava/util/Iterator;->hasNext()Z

    move-result v0

    if-eqz v0, :cond_3

    invoke-interface {p0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/sonymobile/cinemapro/setting/UserSettingsLoader$OnLoadCompletedListener;

    .line 93
    invoke-interface {v0}, Lcom/sonymobile/cinemapro/setting/UserSettingsLoader$OnLoadCompletedListener;->onLoadCompleted()V

    goto :goto_1

    .line 95
    :cond_3
    const-string p0, "end LoadTask"

    filled-new-array {p0}, [Ljava/lang/String;

    move-result-object p0

    invoke-static {p0}, Lcom/sonymobile/cinemapro/common/util/CamLog;->d([Ljava/lang/String;)V

    return-void

    :catchall_0
    move-exception p0

    .line 91
    :try_start_2
    monitor-exit v1
    :try_end_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_0

    throw p0

    :catchall_1
    move-exception p0

    .line 63
    :try_start_3
    monitor-exit v0
    :try_end_3
    .catchall {:try_start_3 .. :try_end_3} :catchall_1

    throw p0
.end method
