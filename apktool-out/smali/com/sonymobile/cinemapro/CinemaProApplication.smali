.class public Lcom/sonymobile/cinemapro/CinemaProApplication;
.super Landroid/app/Application;
.source "CinemaProApplication.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/sonymobile/cinemapro/CinemaProApplication$CreateStorageThread;,
        Lcom/sonymobile/cinemapro/CinemaProApplication$CreateUserSettingsLoaderThread;,
        Lcom/sonymobile/cinemapro/CinemaProApplication$CreateCameraDeviceThread;,
        Lcom/sonymobile/cinemapro/CinemaProApplication$ActivityLifeCycleCallbackImpl;,
        Lcom/sonymobile/cinemapro/CinemaProApplication$Pausable;
    }
.end annotation


# static fields
.field public static final TAG:Ljava/lang/String; = "CinemaProApplication"

.field private static final THREAD_NAME:Ljava/lang/String; = "SETUP_"

.field private static sContext:Landroid/content/Context;

.field private static final sUiThreadHandler:Landroid/os/Handler;


# instance fields
.field private mCameraDeviceHandler:Lcom/sonymobile/cinemapro/device/CameraDeviceHandler;

.field private mCreateCameraDeviceTask:Ljava/util/concurrent/Future;

.field private mCreateStorageTask:Ljava/util/concurrent/Future;

.field private mCreateUserSettingsLoaderTask:Ljava/util/concurrent/Future;

.field private mStorage:Lcom/sonyericsson/cameracommon/storage/StorageImpl;

.field private mUserSettingsLoader:Lcom/sonymobile/cinemapro/parameter/UserSettingsLoaderImpl;


# direct methods
.method static bridge synthetic -$$Nest$fgetmStorage(Lcom/sonymobile/cinemapro/CinemaProApplication;)Lcom/sonyericsson/cameracommon/storage/StorageImpl;
    .locals 0

    iget-object p0, p0, Lcom/sonymobile/cinemapro/CinemaProApplication;->mStorage:Lcom/sonyericsson/cameracommon/storage/StorageImpl;

    return-object p0
.end method

.method static bridge synthetic -$$Nest$fputmCameraDeviceHandler(Lcom/sonymobile/cinemapro/CinemaProApplication;Lcom/sonymobile/cinemapro/device/CameraDeviceHandler;)V
    .locals 0

    iput-object p1, p0, Lcom/sonymobile/cinemapro/CinemaProApplication;->mCameraDeviceHandler:Lcom/sonymobile/cinemapro/device/CameraDeviceHandler;

    return-void
.end method

.method static bridge synthetic -$$Nest$fputmCreateCameraDeviceTask(Lcom/sonymobile/cinemapro/CinemaProApplication;Ljava/util/concurrent/Future;)V
    .locals 0

    iput-object p1, p0, Lcom/sonymobile/cinemapro/CinemaProApplication;->mCreateCameraDeviceTask:Ljava/util/concurrent/Future;

    return-void
.end method

.method static bridge synthetic -$$Nest$fputmCreateStorageTask(Lcom/sonymobile/cinemapro/CinemaProApplication;Ljava/util/concurrent/Future;)V
    .locals 0

    iput-object p1, p0, Lcom/sonymobile/cinemapro/CinemaProApplication;->mCreateStorageTask:Ljava/util/concurrent/Future;

    return-void
.end method

.method static bridge synthetic -$$Nest$fputmCreateUserSettingsLoaderTask(Lcom/sonymobile/cinemapro/CinemaProApplication;Ljava/util/concurrent/Future;)V
    .locals 0

    iput-object p1, p0, Lcom/sonymobile/cinemapro/CinemaProApplication;->mCreateUserSettingsLoaderTask:Ljava/util/concurrent/Future;

    return-void
.end method

.method static bridge synthetic -$$Nest$fputmStorage(Lcom/sonymobile/cinemapro/CinemaProApplication;Lcom/sonyericsson/cameracommon/storage/StorageImpl;)V
    .locals 0

    iput-object p1, p0, Lcom/sonymobile/cinemapro/CinemaProApplication;->mStorage:Lcom/sonyericsson/cameracommon/storage/StorageImpl;

    return-void
.end method

.method static bridge synthetic -$$Nest$fputmUserSettingsLoader(Lcom/sonymobile/cinemapro/CinemaProApplication;Lcom/sonymobile/cinemapro/parameter/UserSettingsLoaderImpl;)V
    .locals 0

    iput-object p1, p0, Lcom/sonymobile/cinemapro/CinemaProApplication;->mUserSettingsLoader:Lcom/sonymobile/cinemapro/parameter/UserSettingsLoaderImpl;

    return-void
.end method

.method static bridge synthetic -$$Nest$sfgetsContext()Landroid/content/Context;
    .locals 1

    sget-object v0, Lcom/sonymobile/cinemapro/CinemaProApplication;->sContext:Landroid/content/Context;

    return-object v0
.end method

.method static constructor <clinit>()V
    .locals 2

    .line 44
    new-instance v0, Landroid/os/Handler;

    invoke-static {}, Landroid/os/Looper;->getMainLooper()Landroid/os/Looper;

    move-result-object v1

    invoke-direct {v0, v1}, Landroid/os/Handler;-><init>(Landroid/os/Looper;)V

    sput-object v0, Lcom/sonymobile/cinemapro/CinemaProApplication;->sUiThreadHandler:Landroid/os/Handler;

    return-void
.end method

.method public constructor <init>()V
    .locals 0

    .line 63
    invoke-direct {p0}, Landroid/app/Application;-><init>()V

    .line 64
    invoke-static {p0}, Lcom/sonymobile/cinemapro/CinemaProApplication;->setApplicationContext(Landroid/content/Context;)V

    return-void
.end method

.method public static getContext()Landroid/content/Context;
    .locals 1

    .line 131
    sget-object v0, Lcom/sonymobile/cinemapro/CinemaProApplication;->sContext:Landroid/content/Context;

    return-object v0
.end method

.method public static final getUiThreadHandler()Landroid/os/Handler;
    .locals 1

    .line 69
    sget-object v0, Lcom/sonymobile/cinemapro/CinemaProApplication;->sUiThreadHandler:Landroid/os/Handler;

    return-object v0
.end method

.method private static setApplicationContext(Landroid/content/Context;)V
    .locals 0

    .line 135
    sput-object p0, Lcom/sonymobile/cinemapro/CinemaProApplication;->sContext:Landroid/content/Context;

    return-void
.end method


# virtual methods
.method getCameraDevice()Lcom/sonymobile/cinemapro/device/CameraDeviceHandler;
    .locals 2

    .line 180
    iget-object v0, p0, Lcom/sonymobile/cinemapro/CinemaProApplication;->mCreateCameraDeviceTask:Ljava/util/concurrent/Future;

    if-eqz v0, :cond_0

    .line 182
    :try_start_0
    invoke-interface {v0}, Ljava/util/concurrent/Future;->get()Ljava/lang/Object;
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    goto :goto_0

    :catch_0
    move-exception v0

    .line 184
    const-string v1, "failed create camera device"

    invoke-static {v1, v0}, Lcom/sonymobile/cinemapro/common/util/CamLog;->e(Ljava/lang/String;Ljava/lang/Throwable;)V

    .line 187
    :cond_0
    :goto_0
    iget-object p0, p0, Lcom/sonymobile/cinemapro/CinemaProApplication;->mCameraDeviceHandler:Lcom/sonymobile/cinemapro/device/CameraDeviceHandler;

    return-object p0
.end method

.method getStorage()Lcom/sonyericsson/cameracommon/storage/Storage;
    .locals 2

    .line 162
    iget-object v0, p0, Lcom/sonymobile/cinemapro/CinemaProApplication;->mCreateStorageTask:Ljava/util/concurrent/Future;

    if-eqz v0, :cond_0

    .line 164
    :try_start_0
    invoke-interface {v0}, Ljava/util/concurrent/Future;->get()Ljava/lang/Object;
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    goto :goto_0

    :catch_0
    move-exception v0

    .line 166
    const-string v1, "failed create storage"

    invoke-static {v1, v0}, Lcom/sonymobile/cinemapro/common/util/CamLog;->e(Ljava/lang/String;Ljava/lang/Throwable;)V

    .line 169
    :cond_0
    :goto_0
    iget-object p0, p0, Lcom/sonymobile/cinemapro/CinemaProApplication;->mStorage:Lcom/sonyericsson/cameracommon/storage/StorageImpl;

    return-object p0
.end method

.method public getUserSettingsLoader()Lcom/sonymobile/cinemapro/setting/UserSettingsLoader;
    .locals 2

    .line 144
    iget-object v0, p0, Lcom/sonymobile/cinemapro/CinemaProApplication;->mCreateUserSettingsLoaderTask:Ljava/util/concurrent/Future;

    if-eqz v0, :cond_0

    .line 146
    :try_start_0
    invoke-interface {v0}, Ljava/util/concurrent/Future;->get()Ljava/lang/Object;
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    goto :goto_0

    :catch_0
    move-exception v0

    .line 148
    const-string v1, "failed create UserSettingLoader"

    invoke-static {v1, v0}, Lcom/sonymobile/cinemapro/common/util/CamLog;->e(Ljava/lang/String;Ljava/lang/Throwable;)V

    .line 151
    :cond_0
    :goto_0
    iget-object p0, p0, Lcom/sonymobile/cinemapro/CinemaProApplication;->mUserSettingsLoader:Lcom/sonymobile/cinemapro/parameter/UserSettingsLoaderImpl;

    return-object p0
.end method

.method public onCreate()V
    .locals 2

    .line 78
    sget-object v0, Lcom/sonymobile/cinemapro/common/util/PerfLog;->APPLICATION_ON_CREATE:Lcom/sonymobile/cinemapro/common/util/PerfLog;

    invoke-virtual {v0}, Lcom/sonymobile/cinemapro/common/util/PerfLog;->begin()V

    .line 79
    sget-boolean v0, Lcom/sonymobile/cinemapro/common/util/CamLog;->DEBUG:Z

    if-eqz v0, :cond_0

    const-string v0, "onCreate() : E"

    filled-new-array {v0}, [Ljava/lang/String;

    move-result-object v0

    invoke-static {v0}, Lcom/sonymobile/cinemapro/common/util/CamLog;->d([Ljava/lang/String;)V

    .line 81
    :cond_0
    invoke-static {}, Lcom/sonymobile/cinemapro/CinemaProApplication;->getContext()Landroid/content/Context;

    move-result-object v0

    const-string v1, "SETUP__STORAGE"

    invoke-static {v0, v1}, Lcom/sonymobile/cinemapro/common/util/ThreadUtil;->buildExecutor(Landroid/content/Context;Ljava/lang/String;)Ljava/util/concurrent/ExecutorService;

    move-result-object v0

    .line 82
    new-instance v1, Lcom/sonymobile/cinemapro/CinemaProApplication$CreateStorageThread;

    invoke-direct {v1, p0, v0}, Lcom/sonymobile/cinemapro/CinemaProApplication$CreateStorageThread;-><init>(Lcom/sonymobile/cinemapro/CinemaProApplication;Ljava/util/concurrent/ExecutorService;)V

    invoke-interface {v0, v1}, Ljava/util/concurrent/ExecutorService;->submit(Ljava/util/concurrent/Callable;)Ljava/util/concurrent/Future;

    move-result-object v0

    iput-object v0, p0, Lcom/sonymobile/cinemapro/CinemaProApplication;->mCreateStorageTask:Ljava/util/concurrent/Future;

    .line 84
    invoke-static {}, Lcom/sonymobile/cinemapro/CinemaProApplication;->getContext()Landroid/content/Context;

    move-result-object v0

    const-string v1, "SETUP__LOADER"

    invoke-static {v0, v1}, Lcom/sonymobile/cinemapro/common/util/ThreadUtil;->buildExecutor(Landroid/content/Context;Ljava/lang/String;)Ljava/util/concurrent/ExecutorService;

    move-result-object v0

    .line 85
    new-instance v1, Lcom/sonymobile/cinemapro/CinemaProApplication$CreateUserSettingsLoaderThread;

    invoke-direct {v1, p0, v0}, Lcom/sonymobile/cinemapro/CinemaProApplication$CreateUserSettingsLoaderThread;-><init>(Lcom/sonymobile/cinemapro/CinemaProApplication;Ljava/util/concurrent/ExecutorService;)V

    invoke-interface {v0, v1}, Ljava/util/concurrent/ExecutorService;->submit(Ljava/util/concurrent/Callable;)Ljava/util/concurrent/Future;

    move-result-object v0

    iput-object v0, p0, Lcom/sonymobile/cinemapro/CinemaProApplication;->mCreateUserSettingsLoaderTask:Ljava/util/concurrent/Future;

    .line 87
    invoke-static {}, Lcom/sonymobile/cinemapro/CinemaProApplication;->getContext()Landroid/content/Context;

    move-result-object v0

    const-string v1, "SETUP__DEVICE"

    invoke-static {v0, v1}, Lcom/sonymobile/cinemapro/common/util/ThreadUtil;->buildExecutor(Landroid/content/Context;Ljava/lang/String;)Ljava/util/concurrent/ExecutorService;

    move-result-object v0

    .line 88
    new-instance v1, Lcom/sonymobile/cinemapro/CinemaProApplication$CreateCameraDeviceThread;

    invoke-direct {v1, p0, v0}, Lcom/sonymobile/cinemapro/CinemaProApplication$CreateCameraDeviceThread;-><init>(Lcom/sonymobile/cinemapro/CinemaProApplication;Ljava/util/concurrent/ExecutorService;)V

    invoke-interface {v0, v1}, Ljava/util/concurrent/ExecutorService;->submit(Ljava/util/concurrent/Callable;)Ljava/util/concurrent/Future;

    move-result-object v0

    iput-object v0, p0, Lcom/sonymobile/cinemapro/CinemaProApplication;->mCreateCameraDeviceTask:Ljava/util/concurrent/Future;

    .line 90
    invoke-static {}, Lcom/sonymobile/cinemapro/setting/CinemaSettingsMigrator;->migrate()V

    .line 110
    invoke-super {p0}, Landroid/app/Application;->onCreate()V

    .line 113
    sget-boolean p0, Lcom/sonymobile/cinemapro/common/util/CamLog;->DEBUG:Z

    if-eqz p0, :cond_1

    const-string p0, "onCreate() : X"

    filled-new-array {p0}, [Ljava/lang/String;

    move-result-object p0

    invoke-static {p0}, Lcom/sonymobile/cinemapro/common/util/CamLog;->d([Ljava/lang/String;)V

    .line 114
    :cond_1
    sget-object p0, Lcom/sonymobile/cinemapro/common/util/PerfLog;->APPLICATION_ON_CREATE:Lcom/sonymobile/cinemapro/common/util/PerfLog;

    invoke-virtual {p0}, Lcom/sonymobile/cinemapro/common/util/PerfLog;->end()V

    return-void
.end method

.method public onTerminate()V
    .locals 1

    .line 119
    invoke-super {p0}, Landroid/app/Application;->onTerminate()V

    .line 120
    iget-object v0, p0, Lcom/sonymobile/cinemapro/CinemaProApplication;->mUserSettingsLoader:Lcom/sonymobile/cinemapro/parameter/UserSettingsLoaderImpl;

    invoke-virtual {v0}, Lcom/sonymobile/cinemapro/parameter/UserSettingsLoaderImpl;->release()V

    .line 121
    iget-object v0, p0, Lcom/sonymobile/cinemapro/CinemaProApplication;->mStorage:Lcom/sonyericsson/cameracommon/storage/StorageImpl;

    invoke-virtual {v0}, Lcom/sonyericsson/cameracommon/storage/StorageImpl;->close()V

    .line 122
    iget-object p0, p0, Lcom/sonymobile/cinemapro/CinemaProApplication;->mCameraDeviceHandler:Lcom/sonymobile/cinemapro/device/CameraDeviceHandler;

    invoke-virtual {p0}, Lcom/sonymobile/cinemapro/device/CameraDeviceHandler;->release()V

    return-void
.end method
