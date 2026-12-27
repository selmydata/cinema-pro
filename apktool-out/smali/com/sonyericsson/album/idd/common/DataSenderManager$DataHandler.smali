.class Lcom/sonyericsson/album/idd/common/DataSenderManager$DataHandler;
.super Landroid/os/Handler;
.source "DataSenderManager.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/sonyericsson/album/idd/common/DataSenderManager;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x2
    name = "DataHandler"
.end annotation


# static fields
.field private static final IDD_CLASS_NAME:Ljava/lang/String; = "com.sonyericsson.idd.api.Idd"

.field private static final IDD_METHOD_NAME:Ljava/lang/String; = "addEvent"

.field private static final INIT_MESSAGE:I = 0x64

.field private static final SEND_DATA_MESSAGE:I = 0xc8


# instance fields
.field private final mEventQueue:Ljava/util/LinkedList;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/LinkedList<",
            "Lcom/sonyericsson/album/idd/common/IddEvent;",
            ">;"
        }
    .end annotation
.end field

.field private sIddSupport:Ljava/lang/Boolean;

.field final synthetic this$0:Lcom/sonyericsson/album/idd/common/DataSenderManager;


# direct methods
.method public constructor <init>(Lcom/sonyericsson/album/idd/common/DataSenderManager;Landroid/os/Looper;)V
    .locals 0

    .line 50
    iput-object p1, p0, Lcom/sonyericsson/album/idd/common/DataSenderManager$DataHandler;->this$0:Lcom/sonyericsson/album/idd/common/DataSenderManager;

    .line 51
    invoke-direct {p0, p2}, Landroid/os/Handler;-><init>(Landroid/os/Looper;)V

    .line 47
    new-instance p1, Ljava/util/LinkedList;

    invoke-direct {p1}, Ljava/util/LinkedList;-><init>()V

    iput-object p1, p0, Lcom/sonyericsson/album/idd/common/DataSenderManager$DataHandler;->mEventQueue:Ljava/util/LinkedList;

    const/4 p1, 0x0

    .line 48
    iput-object p1, p0, Lcom/sonyericsson/album/idd/common/DataSenderManager$DataHandler;->sIddSupport:Ljava/lang/Boolean;

    return-void
.end method

.method private checkIddSupportedPlatform()Z
    .locals 7

    .line 109
    const-string p0, "Not supported"

    const-string v0, "DataSenderManager"

    const/4 v1, 0x0

    .line 111
    :try_start_0
    const-string v2, "com.sonyericsson.idd.api.Idd"

    invoke-static {v2}, Ljava/lang/Class;->forName(Ljava/lang/String;)Ljava/lang/Class;

    move-result-object v2

    const-string v3, "addEvent"

    const/4 v4, 0x1

    new-array v5, v4, [Ljava/lang/Class;

    const-class v6, Ljava/lang/Object;

    aput-object v6, v5, v1

    invoke-virtual {v2, v3, v5}, Ljava/lang/Class;->getMethod(Ljava/lang/String;[Ljava/lang/Class;)Ljava/lang/reflect/Method;
    :try_end_0
    .catch Ljava/lang/ClassNotFoundException; {:try_start_0 .. :try_end_0} :catch_0
    .catch Ljava/lang/ExceptionInInitializerError; {:try_start_0 .. :try_end_0} :catch_0
    .catch Ljava/lang/LinkageError; {:try_start_0 .. :try_end_0} :catch_0
    .catch Ljava/lang/NoSuchMethodException; {:try_start_0 .. :try_end_0} :catch_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    move v1, v4

    goto :goto_0

    :catchall_0
    move-exception v1

    .line 123
    invoke-static {v0, p0}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 125
    throw v1

    .line 123
    :catch_0
    invoke-static {v0, p0}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    :goto_0
    return v1
.end method

.method private initInternal(Landroid/content/Context;)Ljava/lang/Boolean;
    .locals 3

    .line 95
    new-instance p1, Ljava/lang/Boolean;

    invoke-direct {p0}, Lcom/sonyericsson/album/idd/common/DataSenderManager$DataHandler;->checkIddSupportedPlatform()Z

    move-result v0

    invoke-direct {p1, v0}, Ljava/lang/Boolean;-><init>(Z)V

    .line 96
    invoke-virtual {p1}, Ljava/lang/Boolean;->booleanValue()Z

    move-result v0

    if-nez v0, :cond_0

    .line 97
    invoke-static {}, Lcom/sonyericsson/album/idd/common/DataSenderManager;->-$$Nest$sfgetsLock()Ljava/lang/Object;

    move-result-object v0

    monitor-enter v0

    .line 98
    :try_start_0
    iget-object v1, p0, Lcom/sonyericsson/album/idd/common/DataSenderManager$DataHandler;->this$0:Lcom/sonyericsson/album/idd/common/DataSenderManager;

    invoke-static {v1}, Lcom/sonyericsson/album/idd/common/DataSenderManager;->-$$Nest$fgetmHandler(Lcom/sonyericsson/album/idd/common/DataSenderManager;)Lcom/sonyericsson/album/idd/common/DataSenderManager$DataHandler;

    move-result-object v1

    const/4 v2, 0x0

    invoke-virtual {v1, v2}, Lcom/sonyericsson/album/idd/common/DataSenderManager$DataHandler;->removeCallbacksAndMessages(Ljava/lang/Object;)V

    .line 99
    iget-object v1, p0, Lcom/sonyericsson/album/idd/common/DataSenderManager$DataHandler;->this$0:Lcom/sonyericsson/album/idd/common/DataSenderManager;

    invoke-static {v1}, Lcom/sonyericsson/album/idd/common/DataSenderManager;->-$$Nest$fgetmHandlerThread(Lcom/sonyericsson/album/idd/common/DataSenderManager;)Landroid/os/HandlerThread;

    move-result-object v1

    invoke-virtual {v1}, Landroid/os/HandlerThread;->quit()Z

    .line 100
    iget-object v1, p0, Lcom/sonyericsson/album/idd/common/DataSenderManager$DataHandler;->this$0:Lcom/sonyericsson/album/idd/common/DataSenderManager;

    invoke-static {v1, v2}, Lcom/sonyericsson/album/idd/common/DataSenderManager;->-$$Nest$fputmHandlerThread(Lcom/sonyericsson/album/idd/common/DataSenderManager;Landroid/os/HandlerThread;)V

    .line 101
    iget-object v1, p0, Lcom/sonyericsson/album/idd/common/DataSenderManager$DataHandler;->this$0:Lcom/sonyericsson/album/idd/common/DataSenderManager;

    invoke-static {v1, v2}, Lcom/sonyericsson/album/idd/common/DataSenderManager;->-$$Nest$fputmHandler(Lcom/sonyericsson/album/idd/common/DataSenderManager;Lcom/sonyericsson/album/idd/common/DataSenderManager$DataHandler;)V

    .line 102
    monitor-exit v0
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 103
    iget-object p0, p0, Lcom/sonyericsson/album/idd/common/DataSenderManager$DataHandler;->mEventQueue:Ljava/util/LinkedList;

    invoke-virtual {p0}, Ljava/util/LinkedList;->clear()V

    goto :goto_0

    :catchall_0
    move-exception p0

    .line 102
    :try_start_1
    monitor-exit v0
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    throw p0

    :cond_0
    :goto_0
    return-object p1
.end method


# virtual methods
.method public handleMessage(Landroid/os/Message;)V
    .locals 4

    .line 56
    const-string v0, "DataSenderManager"

    iget v1, p1, Landroid/os/Message;->what:I

    const/16 v2, 0x64

    const/16 v3, 0xc8

    if-eq v1, v2, :cond_3

    if-eq v1, v3, :cond_0

    .line 89
    invoke-super {p0, p1}, Landroid/os/Handler;->handleMessage(Landroid/os/Message;)V

    goto :goto_1

    .line 72
    :cond_0
    iget-object v1, p1, Landroid/os/Message;->obj:Ljava/lang/Object;

    if-nez v1, :cond_1

    return-void

    .line 76
    :cond_1
    iget-object p1, p1, Landroid/os/Message;->obj:Ljava/lang/Object;

    check-cast p1, Lcom/sonyericsson/album/idd/common/IddEvent;

    .line 77
    iget-object v1, p0, Lcom/sonyericsson/album/idd/common/DataSenderManager$DataHandler;->sIddSupport:Ljava/lang/Boolean;

    if-nez v1, :cond_2

    .line 78
    iget-object p0, p0, Lcom/sonyericsson/album/idd/common/DataSenderManager$DataHandler;->mEventQueue:Ljava/util/LinkedList;

    invoke-virtual {p0, p1}, Ljava/util/LinkedList;->offer(Ljava/lang/Object;)Z

    goto :goto_1

    .line 79
    :cond_2
    invoke-virtual {v1}, Ljava/lang/Boolean;->booleanValue()Z

    move-result p0

    if-eqz p0, :cond_4

    .line 81
    :try_start_0
    invoke-virtual {p1}, Lcom/sonyericsson/album/idd/common/IddEvent;->getProbeDump()Ljava/lang/String;

    move-result-object p0

    invoke-static {v0, p0}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 82
    invoke-virtual {p1}, Lcom/sonyericsson/album/idd/common/IddEvent;->getProbeEvent()Lcom/google/protobuf/GeneratedMessageLite;

    move-result-object p0

    invoke-static {p0}, Lcom/sonyericsson/idd/api/Idd;->addEvent(Ljava/lang/Object;)V
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    goto :goto_1

    :catch_0
    move-exception p0

    .line 84
    new-instance p1, Ljava/lang/StringBuilder;

    const-string v1, "IDDException: "

    invoke-direct {p1, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {p1, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    invoke-static {v0, p0}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    goto :goto_1

    .line 58
    :cond_3
    iget-object v0, p0, Lcom/sonyericsson/album/idd/common/DataSenderManager$DataHandler;->sIddSupport:Ljava/lang/Boolean;

    if-nez v0, :cond_4

    iget-object v0, p1, Landroid/os/Message;->obj:Ljava/lang/Object;

    if-eqz v0, :cond_4

    .line 59
    iget-object p1, p1, Landroid/os/Message;->obj:Ljava/lang/Object;

    check-cast p1, Landroid/content/Context;

    .line 60
    invoke-direct {p0, p1}, Lcom/sonyericsson/album/idd/common/DataSenderManager$DataHandler;->initInternal(Landroid/content/Context;)Ljava/lang/Boolean;

    move-result-object p1

    iput-object p1, p0, Lcom/sonyericsson/album/idd/common/DataSenderManager$DataHandler;->sIddSupport:Ljava/lang/Boolean;

    .line 62
    invoke-virtual {p1}, Ljava/lang/Boolean;->booleanValue()Z

    move-result p1

    if-eqz p1, :cond_4

    .line 64
    :goto_0
    iget-object p1, p0, Lcom/sonyericsson/album/idd/common/DataSenderManager$DataHandler;->mEventQueue:Ljava/util/LinkedList;

    invoke-virtual {p1}, Ljava/util/LinkedList;->pollLast()Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Lcom/sonyericsson/album/idd/common/IddEvent;

    if-eqz p1, :cond_4

    .line 66
    invoke-virtual {p0, v3, p1}, Lcom/sonyericsson/album/idd/common/DataSenderManager$DataHandler;->obtainMessage(ILjava/lang/Object;)Landroid/os/Message;

    move-result-object p1

    .line 65
    invoke-virtual {p0, p1}, Lcom/sonyericsson/album/idd/common/DataSenderManager$DataHandler;->sendMessageAtFrontOfQueue(Landroid/os/Message;)Z

    goto :goto_0

    :cond_4
    :goto_1
    return-void
.end method
