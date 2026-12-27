.class Lcom/sonymobile/cinemapro/controller/StateMachine$StorageStateAdapter$StorageStateChangeTask;
.super Ljava/lang/Object;
.source "StateMachine.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/sonymobile/cinemapro/controller/StateMachine$StorageStateAdapter;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x2
    name = "StorageStateChangeTask"
.end annotation


# instance fields
.field private final mStorageState:Lcom/sonyericsson/cameracommon/storage/Storage$StorageState;

.field private final mStorageType:Lcom/sonymobile/cinemapro/common/util/storage/StorageType;

.field final synthetic this$1:Lcom/sonymobile/cinemapro/controller/StateMachine$StorageStateAdapter;


# direct methods
.method private constructor <init>(Lcom/sonymobile/cinemapro/controller/StateMachine$StorageStateAdapter;Lcom/sonymobile/cinemapro/common/util/storage/StorageType;Lcom/sonyericsson/cameracommon/storage/Storage$StorageState;)V
    .locals 0

    .line 265
    iput-object p1, p0, Lcom/sonymobile/cinemapro/controller/StateMachine$StorageStateAdapter$StorageStateChangeTask;->this$1:Lcom/sonymobile/cinemapro/controller/StateMachine$StorageStateAdapter;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 266
    iput-object p2, p0, Lcom/sonymobile/cinemapro/controller/StateMachine$StorageStateAdapter$StorageStateChangeTask;->mStorageType:Lcom/sonymobile/cinemapro/common/util/storage/StorageType;

    .line 267
    iput-object p3, p0, Lcom/sonymobile/cinemapro/controller/StateMachine$StorageStateAdapter$StorageStateChangeTask;->mStorageState:Lcom/sonyericsson/cameracommon/storage/Storage$StorageState;

    return-void
.end method

.method synthetic constructor <init>(Lcom/sonymobile/cinemapro/controller/StateMachine$StorageStateAdapter;Lcom/sonymobile/cinemapro/common/util/storage/StorageType;Lcom/sonyericsson/cameracommon/storage/Storage$StorageState;Lcom/sonymobile/cinemapro/controller/StateMachine$StorageStateAdapter$StorageStateChangeTask-IA;)V
    .locals 0

    invoke-direct {p0, p1, p2, p3}, Lcom/sonymobile/cinemapro/controller/StateMachine$StorageStateAdapter$StorageStateChangeTask;-><init>(Lcom/sonymobile/cinemapro/controller/StateMachine$StorageStateAdapter;Lcom/sonymobile/cinemapro/common/util/storage/StorageType;Lcom/sonyericsson/cameracommon/storage/Storage$StorageState;)V

    return-void
.end method


# virtual methods
.method public run()V
    .locals 9

    .line 272
    iget-object v0, p0, Lcom/sonymobile/cinemapro/controller/StateMachine$StorageStateAdapter$StorageStateChangeTask;->this$1:Lcom/sonymobile/cinemapro/controller/StateMachine$StorageStateAdapter;

    iget-object v0, v0, Lcom/sonymobile/cinemapro/controller/StateMachine$StorageStateAdapter;->this$0:Lcom/sonymobile/cinemapro/controller/StateMachine;

    invoke-static {v0}, Lcom/sonymobile/cinemapro/controller/StateMachine;->-$$Nest$mgetCurrentStorage(Lcom/sonymobile/cinemapro/controller/StateMachine;)Lcom/sonymobile/cinemapro/common/util/storage/StorageType;

    move-result-object v0

    .line 273
    iget-object v1, p0, Lcom/sonymobile/cinemapro/controller/StateMachine$StorageStateAdapter$StorageStateChangeTask;->this$1:Lcom/sonymobile/cinemapro/controller/StateMachine$StorageStateAdapter;

    iget-object v1, v1, Lcom/sonymobile/cinemapro/controller/StateMachine$StorageStateAdapter;->this$0:Lcom/sonymobile/cinemapro/controller/StateMachine;

    invoke-static {v1}, Lcom/sonymobile/cinemapro/controller/StateMachine;->-$$Nest$fgetmStorage(Lcom/sonymobile/cinemapro/controller/StateMachine;)Lcom/sonyericsson/cameracommon/storage/Storage;

    move-result-object v1

    invoke-interface {v1, v0}, Lcom/sonyericsson/cameracommon/storage/Storage;->getCurrentState(Lcom/sonymobile/cinemapro/common/util/storage/StorageType;)Lcom/sonyericsson/cameracommon/storage/Storage$StorageState;

    move-result-object v1

    .line 274
    iget-object v2, p0, Lcom/sonymobile/cinemapro/controller/StateMachine$StorageStateAdapter$StorageStateChangeTask;->this$1:Lcom/sonymobile/cinemapro/controller/StateMachine$StorageStateAdapter;

    invoke-static {v2}, Lcom/sonymobile/cinemapro/controller/StateMachine$StorageStateAdapter;->-$$Nest$fgetmOldStorageState(Lcom/sonymobile/cinemapro/controller/StateMachine$StorageStateAdapter;)Ljava/util/Map;

    move-result-object v2

    invoke-interface {v2, v0}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Lcom/sonyericsson/cameracommon/storage/Storage$StorageState;

    .line 275
    iget-object v3, p0, Lcom/sonymobile/cinemapro/controller/StateMachine$StorageStateAdapter$StorageStateChangeTask;->mStorageType:Lcom/sonymobile/cinemapro/common/util/storage/StorageType;

    if-eq v3, v0, :cond_0

    return-void

    .line 278
    :cond_0
    iget-object v3, p0, Lcom/sonymobile/cinemapro/controller/StateMachine$StorageStateAdapter$StorageStateChangeTask;->mStorageState:Lcom/sonyericsson/cameracommon/storage/Storage$StorageState;

    invoke-virtual {v3}, Lcom/sonyericsson/cameracommon/storage/Storage$StorageState;->isWritable()Z

    move-result v3

    const/4 v4, 0x0

    if-nez v3, :cond_3

    invoke-virtual {v1}, Lcom/sonyericsson/cameracommon/storage/Storage$StorageState;->isWritable()Z

    move-result v3

    if-eqz v3, :cond_1

    goto :goto_0

    .line 284
    :cond_1
    iget-object v3, p0, Lcom/sonymobile/cinemapro/controller/StateMachine$StorageStateAdapter$StorageStateChangeTask;->this$1:Lcom/sonymobile/cinemapro/controller/StateMachine$StorageStateAdapter;

    iget-object v3, v3, Lcom/sonymobile/cinemapro/controller/StateMachine$StorageStateAdapter;->this$0:Lcom/sonymobile/cinemapro/controller/StateMachine;

    sget-object v5, Lcom/sonymobile/cinemapro/controller/StateMachine$TransitterEvent;->EVENT_STORAGE_ERROR:Lcom/sonymobile/cinemapro/controller/StateMachine$TransitterEvent;

    iget-object v6, p0, Lcom/sonymobile/cinemapro/controller/StateMachine$StorageStateAdapter$StorageStateChangeTask;->mStorageType:Lcom/sonymobile/cinemapro/common/util/storage/StorageType;

    iget-object v7, p0, Lcom/sonymobile/cinemapro/controller/StateMachine$StorageStateAdapter$StorageStateChangeTask;->mStorageState:Lcom/sonyericsson/cameracommon/storage/Storage$StorageState;

    filled-new-array {v6, v7}, [Ljava/lang/Object;

    move-result-object v6

    invoke-virtual {v3, v5, v6}, Lcom/sonymobile/cinemapro/controller/StateMachine;->sendEvent(Lcom/sonymobile/cinemapro/controller/StateMachine$TransitterEvent;[Ljava/lang/Object;)V

    .line 285
    sget-object v3, Lcom/sonyericsson/cameracommon/storage/Storage$StorageState;->REMOVED:Lcom/sonyericsson/cameracommon/storage/Storage$StorageState;

    if-ne v2, v3, :cond_5

    sget-object v2, Lcom/sonyericsson/cameracommon/storage/Storage$StorageState;->UNGRANTED:Lcom/sonyericsson/cameracommon/storage/Storage$StorageState;

    if-eq v1, v2, :cond_2

    sget-object v2, Lcom/sonyericsson/cameracommon/storage/Storage$StorageState;->FULL:Lcom/sonyericsson/cameracommon/storage/Storage$StorageState;

    if-eq v1, v2, :cond_2

    sget-object v2, Lcom/sonyericsson/cameracommon/storage/Storage$StorageState;->READ_ONLY:Lcom/sonyericsson/cameracommon/storage/Storage$StorageState;

    if-ne v1, v2, :cond_5

    .line 290
    :cond_2
    iget-object v2, p0, Lcom/sonymobile/cinemapro/controller/StateMachine$StorageStateAdapter$StorageStateChangeTask;->this$1:Lcom/sonymobile/cinemapro/controller/StateMachine$StorageStateAdapter;

    iget-object v2, v2, Lcom/sonymobile/cinemapro/controller/StateMachine$StorageStateAdapter;->this$0:Lcom/sonymobile/cinemapro/controller/StateMachine;

    sget-object v3, Lcom/sonymobile/cinemapro/controller/StateMachine$TransitterEvent;->EVENT_STORAGE_MOUNTED:Lcom/sonymobile/cinemapro/controller/StateMachine$TransitterEvent;

    iget-object v5, p0, Lcom/sonymobile/cinemapro/controller/StateMachine$StorageStateAdapter$StorageStateChangeTask;->mStorageType:Lcom/sonymobile/cinemapro/common/util/storage/StorageType;

    invoke-static {v4}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object v4

    filled-new-array {v5, v4}, [Ljava/lang/Object;

    move-result-object v4

    invoke-virtual {v2, v3, v4}, Lcom/sonymobile/cinemapro/controller/StateMachine;->sendEvent(Lcom/sonymobile/cinemapro/controller/StateMachine$TransitterEvent;[Ljava/lang/Object;)V

    goto :goto_1

    .line 280
    :cond_3
    :goto_0
    iget-object v3, p0, Lcom/sonymobile/cinemapro/controller/StateMachine$StorageStateAdapter$StorageStateChangeTask;->this$1:Lcom/sonymobile/cinemapro/controller/StateMachine$StorageStateAdapter;

    iget-object v3, v3, Lcom/sonymobile/cinemapro/controller/StateMachine$StorageStateAdapter;->this$0:Lcom/sonymobile/cinemapro/controller/StateMachine;

    sget-object v5, Lcom/sonymobile/cinemapro/controller/StateMachine$TransitterEvent;->EVENT_STORAGE_MOUNTED:Lcom/sonymobile/cinemapro/controller/StateMachine$TransitterEvent;

    const/4 v6, 0x2

    new-array v6, v6, [Ljava/lang/Object;

    iget-object v7, p0, Lcom/sonymobile/cinemapro/controller/StateMachine$StorageStateAdapter$StorageStateChangeTask;->mStorageType:Lcom/sonymobile/cinemapro/common/util/storage/StorageType;

    aput-object v7, v6, v4

    sget-object v7, Lcom/sonyericsson/cameracommon/storage/Storage$StorageState;->FULL:Lcom/sonyericsson/cameracommon/storage/Storage$StorageState;

    const/4 v8, 0x1

    if-ne v2, v7, :cond_4

    move v4, v8

    .line 281
    :cond_4
    invoke-static {v4}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object v2

    aput-object v2, v6, v8

    .line 280
    invoke-virtual {v3, v5, v6}, Lcom/sonymobile/cinemapro/controller/StateMachine;->sendEvent(Lcom/sonymobile/cinemapro/controller/StateMachine$TransitterEvent;[Ljava/lang/Object;)V

    .line 293
    :cond_5
    :goto_1
    iget-object p0, p0, Lcom/sonymobile/cinemapro/controller/StateMachine$StorageStateAdapter$StorageStateChangeTask;->this$1:Lcom/sonymobile/cinemapro/controller/StateMachine$StorageStateAdapter;

    invoke-static {p0}, Lcom/sonymobile/cinemapro/controller/StateMachine$StorageStateAdapter;->-$$Nest$fgetmOldStorageState(Lcom/sonymobile/cinemapro/controller/StateMachine$StorageStateAdapter;)Ljava/util/Map;

    move-result-object p0

    invoke-interface {p0, v0, v1}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    return-void
.end method
