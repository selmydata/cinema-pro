.class Lcom/sonymobile/cinemapro/CinemaProApplication$CreateCameraDeviceThread$1;
.super Ljava/lang/Object;
.source "CinemaProApplication.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/sonymobile/cinemapro/CinemaProApplication$CreateCameraDeviceThread;->call()Ljava/lang/String;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$1:Lcom/sonymobile/cinemapro/CinemaProApplication$CreateCameraDeviceThread;


# direct methods
.method constructor <init>(Lcom/sonymobile/cinemapro/CinemaProApplication$CreateCameraDeviceThread;)V
    .locals 0

    .line 332
    iput-object p1, p0, Lcom/sonymobile/cinemapro/CinemaProApplication$CreateCameraDeviceThread$1;->this$1:Lcom/sonymobile/cinemapro/CinemaProApplication$CreateCameraDeviceThread;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .locals 0

    .line 335
    iget-object p0, p0, Lcom/sonymobile/cinemapro/CinemaProApplication$CreateCameraDeviceThread$1;->this$1:Lcom/sonymobile/cinemapro/CinemaProApplication$CreateCameraDeviceThread;

    invoke-static {p0}, Lcom/sonymobile/cinemapro/CinemaProApplication$CreateCameraDeviceThread;->-$$Nest$fgetmService(Lcom/sonymobile/cinemapro/CinemaProApplication$CreateCameraDeviceThread;)Ljava/util/concurrent/ExecutorService;

    move-result-object p0

    invoke-interface {p0}, Ljava/util/concurrent/ExecutorService;->shutdown()V

    return-void
.end method
