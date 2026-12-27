.class Lcom/sonymobile/cinemapro/CinemaProApplication$CreateStorageThread$1;
.super Ljava/lang/Object;
.source "CinemaProApplication.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/sonymobile/cinemapro/CinemaProApplication$CreateStorageThread;->call()Ljava/lang/String;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$1:Lcom/sonymobile/cinemapro/CinemaProApplication$CreateStorageThread;


# direct methods
.method constructor <init>(Lcom/sonymobile/cinemapro/CinemaProApplication$CreateStorageThread;)V
    .locals 0

    .line 289
    iput-object p1, p0, Lcom/sonymobile/cinemapro/CinemaProApplication$CreateStorageThread$1;->this$1:Lcom/sonymobile/cinemapro/CinemaProApplication$CreateStorageThread;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .locals 0

    .line 292
    iget-object p0, p0, Lcom/sonymobile/cinemapro/CinemaProApplication$CreateStorageThread$1;->this$1:Lcom/sonymobile/cinemapro/CinemaProApplication$CreateStorageThread;

    invoke-static {p0}, Lcom/sonymobile/cinemapro/CinemaProApplication$CreateStorageThread;->-$$Nest$fgetmService(Lcom/sonymobile/cinemapro/CinemaProApplication$CreateStorageThread;)Ljava/util/concurrent/ExecutorService;

    move-result-object p0

    invoke-interface {p0}, Ljava/util/concurrent/ExecutorService;->shutdown()V

    return-void
.end method
